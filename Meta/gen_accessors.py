import re,sys,os

OBJ='@"'

def parse_header(path):
    s=open(path).read()
    ivars=[]
    m=re.search(r'\{\n(.*?)\n\}',s,re.S)
    if m:
        for line in m.group(1).split('\n'):
            mm=re.match(r'\s*(.+?)\s+(_?\w+);',line)
            if mm:
                ivars.append((mm.group(2),mm.group(1).strip()))
    props={}
    for pm in re.finditer(r'@property\s*\(([^)]*)\)\s*(.+?)\s+(\w+);',s):
        attrs=[a.strip() for a in pm.group(1).split(',')]
        props[pm.group(3)]=attrs
    return ivars,props

def is_obj(t): return t.startswith(OBJ) or t in ('id','NSString *','NSArray *','NSMapTable *','UIView *','UILabel *')

def gen(cls):
    hdr='Headers/%s.h'%cls; src='Sources/%s.m'%cls
    ivars,props=parse_header(hdr)
    ivmap={n:t for n,t in ivars}
    if not os.path.exists(src): return 0
    s=open(src).read()
    n=0
    for name,typ in ivars:
        obj=is_obj(typ)
        pname=name.lstrip('_')
        attrs=props.get(pname,[])
        # getter
        pat=re.compile(r'-\s*\([^)]*\)\s*%s\s*\{\s*//\s*reconstructed: original IMP (0x[0-9a-f]+)[^}]*?\}'%re.escape(pname),re.S)
        def gsub(m):
            nonlocal n
            n+=1
            return '// original IMP %s\n- (%s)%s {\n    return %s;\n}'%(m.group(1),typ,pname,name)
        s=pat.sub(gsub,s)
        # setter
        setter='set%s%s'%(pname[0].upper(),pname[1:])
        pat2=re.compile(r'-\s*\([^)]*\)\s*%s:\([^)]*\)\w+\s*\{\s*//\s*reconstructed: original IMP (0x[0-9a-f]+)[^}]*?\}'%re.escape(setter),re.S)
        def ssub(m):
            nonlocal n
            n+=1
            if 'C' in attrs and obj:
                body='_%s = [value copy];'%pname
            elif 'W' in attrs and obj:
                body='_%s = value;'%pname
            else:
                body='_%s = value;'%pname
            return '// original IMP %s\n- (void)%s:(%s)value {\n    %s\n}'%(m.group(1),setter,typ,body)
        s=pat2.sub(ssub,s)
    # cxx_destruct
    objs=[n2 for n2,t in ivars if is_obj(t)]
    pat3=re.compile(r'-\s*\([^)]*\)\s*\.cxx_destruct\s*\{\s*//\s*reconstructed: original IMP (0x[0-9a-f]+)[^}]*?\}',re.S)
    def dsub(m):
        nonlocal n
        n+=1
        body='\n'.join('    %s = nil;'%o for o in objs)
        return '// original IMP %s\n- (void).cxx_destruct {\n%s\n}'%(m.group(1),body)
    s=pat3.sub(dsub,s)
    open(src,'w').write(s)
    return n

if __name__=='__main__':
    tot=0
    for cls in sys.argv[1:]:
        k=gen(cls); print(cls,k); tot+=k
    print('total',tot)
