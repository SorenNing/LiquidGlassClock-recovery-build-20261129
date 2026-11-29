import sys, re, os
DROP = re.compile(r'^\s*0x[0-9a-f]+:\s+(pac|aut|retab|brk|hint|nop|b\.?e?q? |ldp\s+x29|stp\s+x29|mov\s+x29, sp|add\s+x29, sp|sub\s+sp, sp|add\s+sp, sp|mov\s+x29, x29|eor\s+x16|tbz\s+x16|mov\s+x16|sub\s+x16)')
def cond(path):
    out=[]; cur=None
    for ln in open(path):
        ln=ln.rstrip('\n')
        if ln.startswith('// == ['):
            if cur: out.append('')
            out.append('\n#'+ln[4:])
            continue
        if ln.startswith('//') or not ln.strip(): continue
        m=re.match(r'\s*(0x[0-9a-f]+):\s+(\S+)\s*(.*)',ln)
        if not m: continue
        va,mn,ops=m.groups()
        if mn in ('pacibsp','autibsp','paciasp','autiasp','retab','brk','hint','nop','bti'): continue
        if mn in ('stp','ldp') and 'x29' in ops: continue
        if mn=='mov' and re.match(r'^x29, sp$',ops): continue
        if mn=='add' and re.match(r'^x29, sp',ops): continue
        if mn in ('sub','add') and re.match(r'^sp, sp, #',ops): continue
        if mn in ('eor','tbz','tbnz') and 'x16' in ops: continue
        if mn=='mov' and ops=='x16, x30': continue
        if mn=='b' and '; objc: _objc_msgSend' == ops[ops.find(';'):].strip() if ';' in ops else False: continue
        out.append(f'{va[2:]} {mn} {ops}'.rstrip())
    return out
for f in sys.argv[1:]:
    lines=cond(f)
    print('\n'.join(lines))
