import re,sys,os,json,struct
import mparse,objc

DYL=sys.argv[1]; OUT=sys.argv[2]; SRCDIR=sys.argv[3] if len(sys.argv)>3 else 'Assembly'
meta=json.load(open('Meta/clock_meta.json'))
PACI=0xD503237F
slices=mparse.slices(DYL)
target=None; best=-1
for i,sl in enumerate(slices):
    try:
        o=objc.ObjC(sl)
        if not any(c.startswith('LGClock') for c in o.classes): continue
        hit=0
        for cn in o.classes:
            if not cn.startswith('LGClock'): continue
            for mm in o.classes[cn]['methods']+o.classes[cn]['classmethods']:
                if not mm['imp']: continue
                off=sl.va2off(mm['imp']+8)
                if off is not None and struct.unpack('<I',sl.raw[off:off+4])[0]==PACI: hit+=1
        if hit>best: best=hit; target=(i,sl,o)
    except Exception: pass
IDX,SL,O=target
RAW=SL.raw
def rd32(va):
    off=SL.va2off(va)
    return struct.unpack('<i',RAW[off:off+4])[0] if off is not None else None
def rd64(va):
    off=SL.va2off(va)
    return struct.unpack('<Q',RAW[off:off+8])[0] if off is not None else None
def rdf(va):
    off=SL.va2off(va)
    return struct.unpack('<d',RAW[off:off+8])[0] if off is not None else None

ivmap={}
def build(cn,depth=0):
    if cn in ivmap: return ivmap[cn]
    if depth>10: return {}
    c=O.classes.get(cn); m={}
    if c:
        if c.get('superclass'): m.update(build(c['superclass'],depth+1))
        for iv in c['ivars']: m[iv['offset']]=iv['name']
    ivmap[cn]=m; return m
def ivname(cn,off):
    m=build(cn)
    if off in m: return m[off]
    bestf=None
    for o,n in m.items():
        if o<=off and (bestf is None or o>bestf[0]): bestf=(o,n)
    if bestf: return bestf[1]+('' if off==bestf[0] else '+%#x'%(off-bestf[0]))
    return 'off_%#x'%off
def resolve_ptr(va):
    v=rd64(va)
    if v is None: return ('unknown',hex(va))
    try: p=O._p(v)
    except Exception: p=None
    for _ in range(4):
        if isinstance(p,tuple): p=p[-1]
        else: break
    if isinstance(p,str): return ('cls',p) if p in O.classes else ('str',p)
    if isinstance(p,(int,float)): return ('num',p)
    return ('ptr',hex(v))

REG=re.compile(r'\s*(0x[0-9a-f]+):\s+(\S+)\s*(.*)')
def parse_ops(ops):
    out=[];cur='';depth=0
    for ch in ops:
        if ch=='[': depth+=1
        elif ch==']': depth-=1
        if ch==',' and depth==0: out.append(cur.strip()); cur=''
        else: cur+=ch
    if cur.strip(): out.append(cur.strip())
    return out
def imm(s):
    m=re.match(r'#?(-?0x[0-9a-f]+|-?\d+)',s)
    return int(m.group(1),0) if m else None
class Val:
    __slots__=('k','v')
    def __init__(self,k,v=None): self.k=k; self.v=v
PASS={'objc_retain','objc_release','objc_autorelease','objc_retainAutoreleasedReturnValue',
 'objc_retainAutorelease','objc_autoreleaseReturnValue','objc_enumerationMutation','objc_storeStrong',
 'objc_opt_self','swift_retain'}
def interleave(sel,args):
    if not args: return sel
    parts=sel.split(':')
    return ' '.join(((parts[i] if i<len(parts) else '')+':'+a) for i,a in enumerate(args))

def trans_method(cn,kind,mname,lines,out):
    r={}; ns=[0]
    def gensym():
        ns[0]+=1; return 'v%d'%ns[0]
    def canon(x):
        m=re.match(r'^([wx])(\d+)$',x)
        return 'x'+m.group(2) if m else x
    def setr(reg,v): r[canon(reg)]=v
    def val(reg):
        c=canon(reg)
        if c in r: return r[c]
        return Val('unk',reg)
    nargs=mname.count(':')
    anames=[]
    if nargs:
        parts=mname.split(':')
        for i in range(nargs):
            nm=parts[i].lstrip('_')
            anames.append(nm if re.match(r'^[A-Za-z_]\w*$',nm) else 'arg%d'%i)
    setr('x0',Val('cls',cn) if kind=='class' else Val('self',cn))
    for i,a in enumerate(anames): setr('x%d'%(i+2),Val('arg',a))
    for i in range(19,29): setr('x%d'%i,Val('unk','x%d'%i))
    def expr(v):
        k=v.k
        if k=='self': return 'self'
        if k=='cls': return v.v
        if k=='arg': return v.v
        if k=='str': return '@"%s"'%str(v.v).replace('"','\\"')
        if k=='ivar': return v.v
        if k=='int': return str(v.v)
        if k=='flt': return '%g'%v.v
        if k=='call': return v.v
        if k=='sel': return '@selector(%s)'%v.v
        if k=='ptr': return '<%s>'%v.v
        if k=='num':
            try: return str(int(v.v))
            except Exception: return '?'
        return '?'+str(v.v)
    pending_super=False
    for ln in lines:
        m=REG.match(ln)
        if not m: continue
        va,mn,ops=m.groups()
        cmt=ln.split(';',1)[1].strip() if ';' in ln else ''
        O_=parse_ops(ops) if ops.strip() else []
        if mn in ('pacibsp','autibsp','retab','brk','hint','nop','bti','paciza','autiza'): continue
        if mn=='ret': out.append('  return %s'%expr(val('x0'))); continue
        if mn=='adrp':
            if O_ and O_[0].startswith('x'): setr(O_[0],Val('page',imm(O_[1])))
            continue
        if mn=='stp':
            if O_ and O_[0]=='x0' and len(O_)>1 and O_[1].startswith('x') and 'sp' in O_[-1]:
                pending_super=True
            continue
        if mn=='ldp':
            for rr in O_[:2]: setr(rr,Val('unk',rr))
            continue
        if mn=='ldrsw':
            m3=re.match(r'\[(x\d+), #(0x[0-9a-f]+|\d+)\]',O_[1])
            if m3:
                b=r.get(canon(m3.group(1)))
                if b and b.k=='page': setr(O_[0],Val('ivaroff',rd32(b.v+int(m3.group(2),0))))
                else: setr(O_[0],Val('unk',O_[0]))
            continue
        if mn=='ldr':
            mr=re.match(r'\[(x\d+|sp), (x\d+)\]',O_[1])
            if mr:
                o2=val(mr.group(2))
                if o2.k=='ivaroff': setr(O_[0],Val('ivar',ivname(cn,o2.v or 0))); continue
                b=r.get(canon(mr.group(1)))
                if b and b.k=='page' and o2.k=='int':
                    p=resolve_ptr(b.v+o2.v); setr(O_[0],Val(p[0],p[1]))
                else: setr(O_[0],Val('unk',O_[0]))
                continue
            m3=re.match(r'\[(x\d+|sp), ?#?(0x[0-9a-f]+|\d+)?\]?',O_[1])
            if not m3: continue
            base=m3.group(1); off=int(m3.group(2),0) if m3.group(2) else 0
            src=r.get(canon(base))
            if O_[0].startswith('d') and src and src.k=='page':
                fv=rdf(src.v+off)
                setr(O_[0],Val('flt',fv) if fv is not None else Val('unk',O_[0]))
                continue
            if src and src.k=='page':
                if 'classref' in cmt: setr(O_[0],Val('cls',cmt.split('classref',1)[1].strip()))
                elif 'sel ' in cmt: setr(O_[0],Val('sel',cmt.split('sel',1)[1].strip().strip('"')))
                elif 'CFSTR' in cmt: setr(O_[0],Val('str',cmt.split('CFSTR',1)[1].strip().strip('"')))
                else:
                    p=resolve_ptr(src.v+off)
                    if p[0]=='str' and re.match(r'^[A-Za-z_][\w:]*$',str(p[1])): setr(O_[0],Val('sel',p[1]))
                    elif p[0]=='str': setr(O_[0],Val('str',p[1]))
                    else: setr(O_[0],Val(p[0],p[1]))
                continue
            if src and src.k=='ivaroff': setr(O_[0],Val('ivar',ivname(cn,src.v or 0))); continue
            if base=='sp': setr(O_[0],Val('stk',off)); continue
            setr(O_[0],Val('unk',O_[0])); continue
        if mn=='str':
            mr=re.match(r'\[(x\d+|sp), (x\d+)\]',O_[1])
            if mr:
                o2=val(mr.group(2))
                if o2.k=='ivaroff': out.append('  %s = %s'%(ivname(cn,o2.v or 0),expr(val(O_[0]))))
                continue
            m3=re.match(r'\[(x\d+|sp), ?#?(0x[0-9a-f]+|\d+)?\]?',O_[1])
            if not m3: continue
            base=m3.group(1); off=int(m3.group(2),0) if m3.group(2) else 0
            sv=val(O_[0]); tgt=r.get(canon(base))
            if tgt and tgt.k=='page': out.append('  GLOBAL[%#x] = %s'%(tgt.v+off,expr(sv)))
            elif tgt and tgt.k=='ivaroff': out.append('  %s = %s'%(ivname(cn,tgt.v or 0),expr(sv)))
            elif base=='sp': setr('stk%d'%off,sv)
            continue
        if mn in ('strb','strh','stur','sturb','sturh'):
            mr=re.match(r'\[(x\d+|sp), (x\d+)\]',O_[1])
            if mr:
                o2=val(mr.group(2))
                if o2.k=='ivaroff': out.append('  %s = %s'%(ivname(cn,o2.v or 0),expr(val(O_[0]))))
                continue
            m3=re.match(r'\[(x\d+|sp), ?#?(-?(?:0x[0-9a-f]+|\d+))\]?',O_[1])
            if not m3: continue
            base=m3.group(1); off=int(m3.group(2),0)
            tgt=r.get(canon(base))
            if tgt and tgt.k=='ivaroff': out.append('  %s = %s'%(ivname(cn,tgt.v or 0),expr(val(O_[0]))))
            elif base=='sp': setr('stk%d'%off,val(O_[0]))
            continue
        if mn in ('ldur','ldurb','ldurh','ldrsb','ldursw'):
            mr=re.match(r'\[(x\d+|sp), (x\d+)\]',O_[1])
            if mr:
                o2=val(mr.group(2))
                if o2.k=='ivaroff': setr(O_[0],Val('ivar',ivname(cn,o2.v or 0)))
                else: setr(O_[0],Val('unk',O_[0]))
                continue
            m3=re.match(r'\[(x\d+|sp), ?#?(-?(?:0x[0-9a-f]+|\d+))\]?',O_[1])
            if not m3: continue
            base=m3.group(1); off=int(m3.group(2),0)
            tgt=r.get(canon(base))
            if tgt and tgt.k=='ivaroff': setr(O_[0],Val('ivar',ivname(cn,tgt.v or 0)))
            elif base=='sp': setr(O_[0],Val('stk',off))
            else: setr(O_[0],Val('unk',O_[0]))
            continue
        if mn=='mov':
            if len(O_)<2: continue
            if O_[1].startswith(('x','w')): setr(O_[0],val(O_[1]))
            else:
                v=imm(O_[1]); setr(O_[0],Val('int',v) if v is not None else Val('unk',O_[0]))
            continue
        if mn=='movi': setr(O_[0],Val('flt',0.0)); continue
        if mn=='fmov':
            m4=re.search(r'#([-\d.]+)',O_[1]) if len(O_)>1 else None
            if m4: setr(O_[0],Val('flt',float(m4.group(1))))
            elif len(O_)>1 and O_[1].startswith(('x','w')): setr(O_[0],val(O_[1]))
            else: setr(O_[0],Val('unk',O_[0]))
            continue
        if mn=='add':
            if len(O_)>2 and O_[0].startswith('x') and O_[1].startswith('x'):
                b=r.get(canon(O_[1])); im=imm(O_[2])
                if b and b.k=='page' and im is not None:
                    if 'CFSTR' in cmt: setr(O_[0],Val('str',cmt.split('CFSTR',1)[1].strip().strip('"')))
                    elif 'classref' in cmt: setr(O_[0],Val('cls',cmt.split('classref',1)[1].strip()))
                    elif 'sel ' in cmt: setr(O_[0],Val('sel',cmt.split('sel',1)[1].strip().strip('"')))
                    else:
                        p=resolve_ptr(b.v+im); setr(O_[0],Val(p[0],p[1]))
                elif b and b.k=='int' and im is not None: setr(O_[0],Val('int',b.v+im))
                elif b and b.k=='stk' and im is not None: setr(O_[0],Val('stk',(b.v or 0)+im))
                elif len(O_[2])>0 and O_[2].startswith('x'): setr(O_[0],Val('unk',O_[0]))
                else: setr(O_[0],Val('unk',O_[0]))
            continue
        if mn in ('sub','and','orr','lsl','lsr','mul','sdiv','udiv','neg','mvn','sxtw','uxtw','ubfx','sbfx','bic','eor'):
            if O_ and re.match(r'^[wx]\d+$',O_[0]): setr(O_[0],Val('unk',O_[0]))
            continue
        if mn in ('cmp','tst','fcmp','ccmp'): setr('_flags',Val('flags',' '.join(O_))); continue
        if mn in ('cbz','cbnz','tbz','tbnz','b.eq','b.ne','b.lt','b.gt','b.le','b.ge','b.ls','b.hi','b.lo','b.hs'):
            fl=r.get('_flags')
            cond=fl.v if fl and fl.k=='flags' else ' '.join(O_[:-1])
            tgt=O_[-1].split('#')[-1]
            if mn in ('b.eq','b.ne','b.lt','b.gt','b.le','b.ge','b.ls','b.hi','b.lo','b.hs'):
                out.append('  IF(%s => %s) GOTO %s'%(mn[2:].upper(),cond,tgt))
            else:
                neg='NOT ' if mn=='cbnz' else ''
                out.append('  IF(%s%s) GOTO %s'%(neg,expr(val(O_[0])),tgt))
            continue
        if mn=='b': out.append('  GOTO %s'%O_[0].split('#')[-1]); continue
        if mn=='bl':
            target=cmt.replace('objc: ','').replace('-> ','')
            recv=val('x0'); a1=val('x1')
            if target.lstrip('_') in PASS:
                pending_super=False; continue
            if 'msgSendSuper2' in cmt and a1.k=='sel':
                s=gensym(); out.append('  %s = [super %s]'%(s,interleave(a1.v,[expr(val('x%d'%i)) for i in range(2,2+nargs)])))
                setr('x0',Val('call',s)); pending_super=False
                for i in range(1,19): r.pop('x%d'%i,None)
                continue
            is_c = target[:1]=='_' or '->' in cmt
            if (not is_c) and target and re.match(r'^[A-Za-z_]',target):
                ca=target.count(':')
                args=[]
                for i in range(ca):
                    av=val('x%d'%(2+i))
                    if av.k=='unk':
                        dv=val('d%d'%i)
                        if dv.k=='flt': av=dv
                    args.append(expr(av))
                s=gensym(); out.append('  %s = [%s %s]'%(s,expr(recv),interleave(target,args)))
                setr('x0',Val('call',s))
                for i in range(1,19): r.pop('x%d'%i,None)
                continue
            s=gensym()
            out.append('  %s = %s(%s)'%(s,target.lstrip('_'),expr(recv)))
            setr('x0',Val('call',s))
            for i in range(1,19): r.pop('x%d'%i,None)
            continue
        if mn.startswith('csel') or mn.startswith('cset'):
            setr(O_[0],Val('unk',O_[0])); continue
        if mn in ('fmaxnm','fminnm','fabs','fneg'): setr(O_[0],val(O_[1])); continue
        if O_ and re.match(r'^[wxdqs]\d+$',O_[0]): setr(O_[0],Val('unk',O_[0]))

os.makedirs(OUT,exist_ok=True)
for cn in sorted(meta):
    src=open(os.path.join(SRCDIR,'%s.asm'%cn)).read().split('\n')
    blocks=[]; cur=None
    for ln in src:
        if ln.startswith('// == ['):
            if cur: blocks.append(cur)
            hdr=re.search(r'\[(\w+)\] (\S+)\s+types=(\S+)\s+imp=(\S+)\s+entry=(\S+)',ln)
            cur=dict(kind=hdr.group(1),name=hdr.group(2),types=hdr.group(3),entry=hdr.group(5),lines=[])
        elif cur is not None: cur['lines'].append(ln)
    if cur: blocks.append(cur)
    res=[]
    for b in blocks:
        out=[]
        kind='class' if b['kind']=='class' else 'inst'
        try: trans_method(cn,kind,b['name'],b['lines'],out)
        except Exception as e:
            import traceback; out.append('  !!ERR %s'%traceback.format_exc().splitlines()[-1])
        res.append('\n== [%s] %s  types=%s entry=%s\n'%(b['kind'],b['name'],b['types'],b['entry'])+'\n'.join(x for x in out if x.strip()))
    open(os.path.join(OUT,cn+'.pc'),'w').write('\n'.join(res))
print('wrote',len(meta),'slice',IDX)
