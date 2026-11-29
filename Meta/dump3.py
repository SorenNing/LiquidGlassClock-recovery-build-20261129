import sys,os,json,struct,bisect
import mparse,madis,objc
from capstone.arm64 import ARM64_OP_MEM
DYL=sys.argv[1]; OUT=sys.argv[2]
meta=json.load(open('clock_meta.json'))
best=None;bh=-1
for i,sl in enumerate(mparse.slices(DYL)):
    o=objc.ObjC(sl)
    if not any(c.startswith('LGClock') for c in o.classes): continue
    t=sl.sec('__text'); h=t['size'] if t else 0
    if h>bh: bh=h;best=(i,sl,o)
IDX,SL,O0=best
d=madis.Dis(SL)
txt0=SL.sec('__text')
starts=[]
for _va in range(txt0['addr'], txt0['addr']+txt0['size'], 4):
    _o=SL.va2off(_va)
    if _o is None: continue
    if struct.unpack('<I',SL.raw[_o:_o+4])[0]==0xD503237F: starts.append(_va)
starts.sort()
txt=SL.sec('__text'); T1=txt['addr']+txt['size']
def extent(entry):
    i=bisect.bisect_right(starts,entry)
    return min(starts[i] if i<len(starts) else T1, T1)

def annotate_range(entry,end):
    out=[];pend=None
    off=SL.va2off(entry); o2=SL.va2off(end)
    if off is None: return out
    for ins in d.md.disasm(SL.raw[off:o2], entry):
        note=''
        if ins.mnemonic=='adrp':
            pend=ins.operands[1].imm
        elif ins.mnemonic in ('add','ldr','ldrb','ldrsb','ldrh') and pend is not None:
            tgt=pend
            try:
                if ins.mnemonic=='add' and len(ins.operands)>2: tgt=pend+ins.operands[2].imm
                elif ins.operands[1].type==ARM64_OP_MEM: tgt=pend+ins.operands[1].mem.disp
            except Exception: pass
            ivn=d.ivar_map.get(tgt)
            if ivn: note=f'  ; ivar_off &{ivn}'
            else:
                pv=d._p(tgt)
                if isinstance(pv,tuple):
                    while isinstance(pv,tuple): pv=pv[-1]
                    if isinstance(pv,str):
                        nm=pv.replace('_OBJC_CLASS_$_','').replace('_OBJC_METACLASS_$_','meta:')
                        if nm.startswith('_OBJC_SELECTOR'): nm=None
                        if nm: note=f'  ; classref {nm}'
                elif isinstance(pv,int):
                    st2=SL.cstr(pv) if SL.va2off(pv) else None
                    if st2 and 2<len(st2)<80 and st2[0].isalpha() and '\x00' not in st2:
                        note=f'  ; sel "{st2}"'
                    else:
                        cln=d.class_name_at(pv)
                        if cln: note=f'  ; classref {cln}'
            if note and 'CFConstantString' in note: note=''
            if not note:
                s=SL.cstr(tgt) if SL.va2off(tgt) else None
                if s and 2<len(s)<140 and all(32<=ord(ch)<127 for ch in s[:40]): note=f'  ; "{s}"'
                else:
                    cf=d._cfstr(tgt)
                    if cf: note=f'  ; CFSTR "{cf}"'
            pend=None
        elif ins.mnemonic in ('bl','b'):
            t=ins.operands[0].imm if ins.operands else 0
            if t in d.stubs and d.stubs[t]: note=f'  ; objc: {d.stubs[t]}'
            elif t in d.symnames: note=f'  ; -> {d.symnames[t]}'
        out.append(f'  0x{ins.address:x}: {ins.mnemonic:<8} {ins.op_str}{note}')
    return out

os.makedirs(OUT,exist_ok=True)
tot=0
for cn in sorted(meta):
    c=O0.classes.get(cn)
    if not c: continue
    L=[f'// {cn} : {c["superclass"]}  instanceSize={c["isize"]}']
    for iv in c['ivars']: L.append(f'//   +{iv["offset"]:#04x} {iv["type"]:34s} {iv["name"]}')
    for kind,ml in (('inst',c['methods']),('class',c['classmethods'])):
        for m in ml:
            if not m['imp']: continue
            entry=m['imp']+8
            if SL.va2off(entry) is None: entry=m['imp']
            L.append('')
            L.append(f'// == [{kind}] {m["name"]}  types={m["types"]}  imp={m["imp"]:#x} entry={entry:#x}')
            body=annotate_range(entry,extent(entry)); L+=body; tot+=len(body)
    open(os.path.join(OUT,cn+'.asm'),'w').write('\n'.join(L)+'\n')
print('slice',IDX,'classes',len(meta),'insns',tot)
