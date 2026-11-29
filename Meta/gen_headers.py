import json,re
meta=json.load(open('Meta/clock_meta.json'))
def t(enc):
    enc=enc.strip()
    if not enc: return 'id'
    c=enc[0]
    if enc.startswith('@"'): 
        m=re.match(r'@"([^"]+)"',enc); return (m.group(1)+' *') if m else 'id'
    if enc.startswith('^{'):
        m=re.match(r'\^\{([^=}]+)',enc)
        if not m: return 'void *'
        n=m.group(1)
        if n=='CGPath': return 'CGPathRef'
        if n=='CGColor': return 'CGColorRef'
        if n=='CGImage': return 'CGImageRef'
        return 'void *'
    if enc.startswith('{'):
        m=re.match(r'\{([^=}]+)',enc); return m.group(1) if m else 'void *'
    if enc.startswith('['):
        m=re.match(r'\[(\d+)([a-zA-Z@])\]',enc)
        if m: return '%s[%s]'%(t(m.group(2)),m.group(1))
        return 'void *'
    return {'d':'double','f':'float','B':'BOOL','q':'long long','Q':'unsigned long long',
     'c':'char','i':'int','I':'unsigned int','s':'short','S':'unsigned short','@':'id',
     'v':'void','*':'char *',':':'SEL','#':'Class','?':'void *'}.get(c,'id')
def guess_sig(name,types,ivars,props):
    ncol=name.count(':')
    iv=dict((n,(ty,off)) for n,ty,off,sz in ivars)
    pr={}
    for p,a in props:
        pr[p]=a
    ret=None; args=[]
    if ncol==0:
        base=name
        if base in iv: ret=t(iv[base][0])
        elif base.startswith('is') and base[2:] in iv: ret='BOOL'
        elif base in pr: 
            m=re.search(r'T([^,]+)',pr[base]); ret=t(m.group(1)) if m else 'id'
        else:
            tc=types[0] if types else '@'
            ret={'d':'double','f':'float','B':'BOOL','q':'long long','Q':'unsigned long long',
                 '@':'id','v':'void','c':'char','i':'int'} .get(tc,'id')
        return ret, []
    # setter / multi-arg
    if name.startswith('set') and ncol==1:
        base=name[3].lower()+name[4:-1]
        if base in iv: return 'void',[t(iv[base][0])]
        if base in pr:
            m=re.search(r'T([^,]+)',pr[base])
            return 'void',[t(m.group(1)) if m else 'id']
        return 'void',['id']
    # generic: infer from types tail
    tail=types
    tail=re.sub(r'^[0-9]','',tail)
    ret='void' if 'v' in types[:1] or (types and types[0] not in '@dfBqQ') else ('id' if (types or '@')[0]=='@' else 'void')
    args=['id']*ncol
    if re.search(r'(\}16|\}24|d16|d24|f16|f24|B16|B20|B24|q16|q24|Q16|@16|@24)',types):
        pass
    return ret,args
for cn,c in meta.items():
    sup=c['superclass'] or 'NSObject'
    L=[f'// {cn} — reconstructed from binary metadata (instanceSize={c["isize"]})',
       '#import <Foundation/Foundation.h>','#import <UIKit/UIKit.h>','','@interface '+cn+' : '+sup,'{']
    for n,ty,off,sz in c['ivars']:
        L.append(f'    {t(ty)} {n}; // +{off:#x} ({ty})')
    L.append('}')
    for p,a in c['props']:
        attrs=a.replace('"','')
        L.append(f'@property (nonatomic) {t(re.search(r"T([^,]+)",a).group(1)) if re.search(r"T([^,]+)",a) else "id"} {p}; // [{a}]')
    for m,ty,imp in c['methods']:
        if m in ('.cxx_destruct','.cxx_construct'): continue
        r,args=guess_sig(m,ty,c['ivars'],c['props'])
        if m.count(':')==0:
            L.append(f'- ({r}){m};')
        else:
            parts=m.split(':')
            sig=''
            for i,p in enumerate(parts[:-1]):
                sig+=f'{p}:({args[i]})a{i} '
            L.append(f'- ({r}){sig.strip()};')
    for m,ty,imp in c['classmethods']:
        if m.count(':')==0:
            L.append(f'+ (id){m};')
        else:
            parts=m.split(':'); sig=''
            for i,p in enumerate(parts[:-1]): sig+=f'{p}:(id)a{i} '
            L.append(f'+ (id){sig.strip()};')
    L.append('@end')
    open(f'Headers/{cn}.h','w').write('\n'.join(L))
print('headers written',len(meta))
