#!/usr/bin/env python3
"""Check that every method in clock_meta.json has an implementation in Sources/."""
import json,re,os,sys
here=os.path.dirname(os.path.abspath(__file__))
root=os.path.dirname(here)
meta=json.load(open(os.path.join(here,'clock_meta.json')))

def impl_sels(path):
    s=open(path).read(); out=set()
    for m in re.finditer(r'^([-+])\s*\(([^)]*)\)\s*([^{;]*?)\{',s,re.M|re.S):
        body=' '.join(m.group(3).split())
        parts=re.findall(r'(\w+):',body)
        out.add(''.join(p+':' for p in parts) if parts else body.strip())
    return out

total=missing=generated=0
for cn in sorted(meta):
    want=set(n for n,t,i in meta[cn]['methods']+meta[cn]['classmethods'] if n)
    src=os.path.join(root,'Sources','%s.m'%cn)
    hdr=os.path.join(root,'Headers','%s.h'%cn)
    if not os.path.exists(src):
        print('%s: MISSING FILE'%cn); missing+=len(want); continue
    have=impl_sels(src)
    # .cxx_destruct is synthesized by clang/ARC for object ivars. It is
    # not a legal Objective-C selector to spell as a source method.
    if any(n == '.cxx_destruct' for n,t,i in meta[cn]['methods']+meta[cn]['classmethods']):
        have.add('.cxx_destruct')
        generated += 1
    props=set(re.findall(r'@property[^;]*?(\w+);',open(hdr).read()))
    for w in want:
        total+=1
        if w in have: continue
        if w.rstrip(':') in props: continue
        if w.startswith('set') and w[3:].lower() in {p.lower() for p in props}: continue
        print('%s: missing %s'%(cn,w)); missing+=1
print('%d/%d metadata entries accounted for: %d source/property entries, %d ARC-generated destructors; not a compile or behavior check' % (total-missing, total, total-missing-generated, generated))
sys.exit(1 if missing else 0)
