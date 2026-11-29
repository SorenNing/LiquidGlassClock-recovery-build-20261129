import json,re,sys
meta=json.load(open('Meta/clock_meta.json'))
def t(enc):
    enc=enc.strip()
    if not enc: return 'id'
    if enc.startswith('@"'):
        m=re.match(r'@"([^"]+)"',enc); return (m.group(1)+' *') if m else 'id'
    if enc.startswith('^{'):
        m=re.match(r'\^\{([^=}]+)',enc)
        if not m: return 'void *'
        n=m.group(1)
        return {'CGPath':'CGPathRef','CGColor':'CGColorRef','CGImage':'CGImageRef'}.get(n,'void *')
    if enc.startswith('{'):
        m=re.match(r'\{([^=}]+)',enc); return m.group(1) if m else 'void *'
    return {'d':'double','f':'float','B':'BOOL','q':'long long','Q':'unsigned long long',
        'c':'char','i':'int','I':'unsigned int','@':'id','v':'void',':':'SEL','#':'Class'}.get(enc[0],'id')
def sig(m,ty,ivars,props):
    iv={n:ty2 for n,ty2,o,s in ivars}
    pr={p:a for p,a in props}
    n=m.count(':')
    if n==0:
        if m in iv: r=t(iv[m])
        elif m in pr:
            mm=re.search(r'T([^,]+)',pr[m]); r=t(mm.group(1)) if mm else 'id'
        else:
            tc=ty[0] if ty else '@'
            r={'d':'double','f':'float','B':'BOOL','q':'long long','Q':'unsigned long long','@':'id','v':'void','c':'char','i':'int'}.get(tc,'id')
        return r,[],''
    parts=m.split(':')
    args=[]
    if m.startswith('set') and n==1:
        base=m[3].lower()+m[4:-1]
        if base in iv: args=[t(iv[base])]
        elif base in pr:
            mm=re.search(r'T([^,]+)',pr[base]); args=[t(mm.group(1)) if mm else 'id']
        else: args=['id']
        r='void'
    else:
        r='void'; args=['id']*n
    out=''
    for i,p in enumerate(parts[:-1]): out+=f'{p}:({args[i]})a{i} '
    return r,[],out.strip()
def default_ret(r):
    return {'void':'','double':'return 0;','float':'return 0;','BOOL':'return NO;',
            'long long':'return 0;','unsigned long long':'return 0;','id':'return nil;',
            'int':'return 0;','char':'return 0;'}.get(r, f'return ({r})0;')
hdr=[]
for cn,c in meta.items():
    L=['','#import "%s.h"'%cn,'#import "LGClockSupport.h"','']
    L.append('@implementation '+cn)
    for kind,ml in (('inst',c['methods']),('class',c['classmethods'])):
        for m,ty,imp in ml:
            if m in ('.cxx_destruct','.cxx_construct'):
                if m=='.cxx_destruct': L.append('')
                continue
            r,_,s=sig(m,ty,c['ivars'],c['props'])
            head = ('+' if kind=='class' else '-')
            tag = f' // reconstructed: original IMP 0x{imp:x}'
            if s:
                L.append(f'{head} ({r}){s} {{{tag}')
            else:
                L.append(f'{head} ({r}){m} {{{tag}')
            L.append('    // disassembly: Assembly/%s.asm'%cn)
            L.append('    '+default_ret(r) if default_ret(r) else '    ')
            L.append('}')
    L.append('')
    L.append('@end')
    open('Sources/%s.m'%cn,'w').write('\n'.join(L))
print('generated',len(meta))
