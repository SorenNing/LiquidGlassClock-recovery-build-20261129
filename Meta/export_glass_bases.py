#!/usr/bin/env python3
"""Export original base-class metadata and annotated instructions (no sample execution)."""
import bisect, hashlib, json, os, struct, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
from mparse import slices
from madis import Dis
from capstone.arm64 import ARM64_OP_MEM, ARM64_OP_IMM

binary, output = sys.argv[1:3]
out = Path(output); out.mkdir(parents=True, exist_ok=True)
sl = max(slices(binary), key=lambda s: s.sec('__text')['size'])
d = Dis(sl)
classes = ['LGBlurView', 'LGVibranceView', 'LGVibranceGlowView', 'LGButtonView', 'LGLiveBackdropView']
meta = {c: d.o.classes[c] for c in classes if c in d.o.classes}
text = sl.sec('__text'); start = text['addr']; end = start + text['size']
entries = set()
for c in d.o.classes.values():
    for m in c['methods'] + c['classmethods']:
        if m['imp']: entries.add(m['imp'] + 8)
for va in range(start, end, 4):
    off = sl.va2off(va)
    if struct.unpack_from('<I', sl.raw, off)[0] == 0xd503237f: entries.add(va)
entries = sorted(entries)

def annotate(entry, stop):
    regs = {}; lines = []
    off = sl.va2off(entry)
    for ins in d.md.disasm(sl.raw[off:off + stop - entry], entry):
        note = ''; ops = ins.operands
        if ins.mnemonic == 'adrp': regs[ops[0].reg] = ops[1].imm
        elif ins.mnemonic == 'add' and len(ops) == 3 and ops[2].type == ARM64_OP_IMM:
            if ops[1].reg in regs:
                address = regs[ops[1].reg] + ops[2].imm
                regs[ops[0].reg] = address
                cf = d._cfstr(address)
                st = sl.cstr(address) if sl.va2off(address) is not None else None
                if cf: note = 'CFSTR ' + repr(cf)
                elif st and 1 < len(st) < 180 and all(32 <= ord(ch) < 127 for ch in st): note = repr(st)
        elif ins.mnemonic in ('ldr', 'ldur', 'ldrb', 'ldrh', 'ldrsw') and len(ops) > 1 and ops[1].type == ARM64_OP_MEM:
            mem = ops[1].mem
            if mem.base in regs:
                address = regs[mem.base] + mem.disp
                if address in d.ivar_map: note = 'ivar ' + d.ivar_map[address]
                else:
                    v = d._p(address)
                    if isinstance(v, tuple): note = str(v)
                    elif isinstance(v, int):
                        st = sl.cstr(v)
                        cn = d.class_name_at(v)
                        if cn: note = 'class ' + cn
                        elif st and 1 < len(st) < 150 and all(32 <= ord(ch) < 127 for ch in st): note = 'ref ' + repr(st)
            regs.pop(ops[0].reg, None)
        elif ins.mnemonic in ('bl', 'b') and ops and ops[0].type == ARM64_OP_IMM:
            target = ops[0].imm
            note = d.stubs.get(target) or d.symnames.get(target) or ''
        lines.append(f'{ins.address:#x}: {ins.mnemonic:9} {ins.op_str}' + (' ; ' + note if note else ''))
    return lines

for cn, c in meta.items():
    lines = [f'// {cn} : {c["superclass"]}', '// Raw method type decoding may be unreliable; verify ABI against instructions/properties.']
    lines += ['// ivar ' + json.dumps(iv) for iv in c['ivars']]
    for kind in ('methods', 'classmethods'):
        for m in c[kind]:
            if not m['imp']: continue
            entry = m['imp'] + 8
            stop = entries[bisect.bisect_right(entries, entry)] if bisect.bisect_right(entries, entry) < len(entries) else end
            lines += ['', '// ' + kind + ' ' + m['name'] + ' entry=' + hex(entry)] + annotate(entry, stop)
    (out / (cn + '.asm')).write_text('\n'.join(lines) + '\n')
(out / 'metadata.json').write_text(json.dumps(meta, indent=2))
(out / 'sample.json').write_text(json.dumps({'sha256': hashlib.sha256(Path(binary).read_bytes()).hexdigest(), 'classes': list(meta)}, indent=2))
print('Exported', len(meta), 'classes to', output)
