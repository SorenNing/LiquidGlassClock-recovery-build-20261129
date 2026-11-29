import mparse,madis,objc,bisect,os,sys,json,struct
f=sys.argv[1]; idx=int(sys.argv[2])
s=mparse.slices(f)[idx]
d=madis.Dis(s); o=d.o
txt=s.sec('__text'); T0=txt['addr']; T1=T0+txt['size']
def raw_at(va):
    off=s.va2off(va)
    return struct.unpack('<I',s.raw[off:off+4])[0] if off is not None else None
PACI=0xD503237F
def entry_of(imp):
    for cand in (imp+8, imp):
        for v in (cand,):
            if raw_at(v)==PACI: return v
    # scan forward/back for pacibsp within +-0x60
    for delta in range(0,0x60,4):
        for v in (imp+8+delta, imp+8-delta, imp-delta):
            if T0<=v<T1 and raw_at(v)==PACI: return v
    return imp+8
clock=sorted(c for c in o.classes if c.startswith('LGClock'))
os.makedirs('asm2',exist_ok=True)
meta={}
for cn in clock:
    c=o.classes[cn]
    L=[f'// {cn} : {c["superclass"]}  instanceSize={c["isize"]}']
    for iv in c['ivars']: L.append(f'//   +{iv["offset"]:#04x} {iv["type"]:32s} {iv["name"]}')
    for p in c['props']: L.append(f'//   prop {p["name"]}  [{p["attrs"]}]')
    for kind,ml in (('inst',c['methods']),('class',c['classmethods'])):
        for m in ml:
            if not m['imp']: continue
            st=entry_of(m['imp'])
            L.append('')
            L.append(f'// == [{kind}] {m["name"]}  types={m["types"]}  imp={m["imp"]:#x} entry={st:#x}')
            L+=d.annotate(st)
    open(f'asm2/{cn}.asm','w').write('\n'.join(L))
    meta[cn]=dict(superclass=c['superclass'],isize=c['isize'],
        methods=[(m['name'],m['types'],m['imp']) for m in c['methods']],
        classmethods=[(m['name'],m['types'],m['imp']) for m in c['classmethods']],
        ivars=[(i['name'],i['type'],i['offset'],i['size']) for i in c['ivars']],
        props=[(p['name'],p['attrs']) for p in c['props']])
json.dump(meta,open('clock_meta.json','w'),indent=1)
print('exported',len(meta),'classes,',sum(len(v['methods'])+len(v['classmethods']) for v in meta.values()),'methods')
