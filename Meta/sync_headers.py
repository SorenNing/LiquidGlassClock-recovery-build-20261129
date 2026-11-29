import re,os,glob

def sel_of(sig):
    m=re.match(r'([-+])\s*\([^)]*\)\s*(.*)$',sig)
    if not m: return None
    body=m.group(2)
    parts=re.findall(r'(\w+):',body)
    if parts: return ''.join(p+':' for p in parts)
    return body.strip()

for impl in glob.glob('Sources/*.m'):
    cls=os.path.basename(impl)[:-2]
    hdr='Headers/%s.h'%cls
    if not os.path.exists(hdr): continue
    src=open(impl).read()
    sigs=[]
    for m in re.finditer(r'^([-+]\s*\([^)]*\)\s*[^\n{]+?)\s*\{',src,re.M):
        sigs.append(m.group(1).strip())
    bysel={}
    for s in sigs:
        k=sel_of(s)
        if k: bysel[k]=s
    h=open(hdr).read()
    out=[]
    changed=0
    for line in h.split('\n'):
        mm=re.match(r'\s*([-+])\s*\([^)]*\)\s*([^;]+);\s*$',line)
        if mm:
            txt=mm.group(2)
            parts=re.findall(r'(\w+):',txt)
            k=(''.join(p+':' for p in parts) if parts else txt.strip())
            if k and k in bysel:
                newline=bysel[k]+';'
                if line.strip()!=newline:
                    changed+=1
                    out.append(newline)
                    continue
        out.append(line)
    open(hdr,'w').write('\n'.join(out))
    print(cls,'synced',changed)
