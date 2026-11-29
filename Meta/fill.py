import re,sys,json

def fill(path, name, code):
    s=open(path).read()
    # match a stub block: signature line ending with 'reconstructed: original IMP 0x..' up to closing brace at col 0
    pat=re.compile(r'[-+]\s*\([^)]*\)\s*'+re.escape(name)+r'[^{]{0,160}?\{[^\n]*reconstructed: original IMP (0x[0-9a-f]+)[^\n]*\n.*?\n\}',re.S)
    m=pat.search(s)
    if not m:
        return False
    imp=m.group(1)
    return s[:m.start()]+code.replace('%IMP%',imp)+s[m.end():]

if __name__=='__main__':
    spec=json.load(open(sys.argv[1]))
    ok=0
    for path,items in spec.items():
        s=open(path).read()
        for name,code in items.items():
            pat=re.compile(r'[-+]\s*\([^)]*\)\s*'+re.escape(name)+r'[^{]{0,160}?\{[^\n]*reconstructed: original IMP (0x[0-9a-f]+)[^\n]*\n.*?\n\}',re.S)
            m=pat.search(s)
            if not m:
                print('MISS',path,name); continue
            s=s[:m.start()]+code.replace('%IMP%',m.group(1))+s[m.end():]
            ok+=1
        open(path,'w').write(s)
    print('filled',ok)
