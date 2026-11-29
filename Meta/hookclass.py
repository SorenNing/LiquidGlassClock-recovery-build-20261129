#!/usr/bin/env python3
"""Decide which MSHookMessageEx replacement bodies belong to the clock subsystem.

A replacement belongs to the clock subsystem when its body references
  * a selector that only exists on an LGClock* class, or
  * a clock-specific C string ("liquidglass-clock*", "Clock.*", LogLiquidGlassClock*),
  * or lives inside the clock code band (fallback, flagged as weak).

Writes Meta/hooks.json used by Tweak.xm.
"""
import sys, os, json, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import hookscan as H
from capstone.arm64 import *
from capstone.arm64 import ARM64_OP_REG, ARM64_OP_IMM, ARM64_OP_MEM

a, o, md = H.a, H.o, H.md

# selectors that live on LGClock* classes
clock_sels = {}
for cn, c in o.classes.items():
    if cn.startswith('LGClock'):
        for m in c['methods'] + c['classmethods']:
            if m.get('name'):
                clock_sels[m['name']] = cn
# class-object VAs
clock_va = {c['va']: cn for cn, c in o.classes.items()
            if cn.startswith('LGClock') and isinstance(c.get('va'), int)}

# clock-only selectors: on a LGClock class but not a very common system selector
COMMON = {'init', 'dealloc', 'layoutSubviews', 'setFrame:', 'frame', 'setHidden:',
          'viewDidLayoutSubviews', 'setBounds:', 'bounds', 'setAlpha:', 'alpha',
          'didMoveToWindow', 'setNeedsLayout', 'layoutIfNeeded', 'description'}
clock_only = {s: c for s, c in clock_sels.items() if s not in COMMON and len(s) > 4}

# clock specific strings
strs = {}
st = a.sec('__cstring', '__TEXT')
soff = a.va2off(st['addr'])
blob = a.raw[soff:soff + st['size']]
i = 0
while i < len(blob):
    e = blob.find(b'\0', i)
    if e < 0: break
    s = blob[i:e].decode('latin1', 'ignore')
    if 'clock' in s.lower() or s.startswith('LogLiquidGlass'):
        strs[st['addr'] + i] = s
    i = e + 1

# selref slot -> selector string
selrefs = o.selrefs()


def classify(start_va, limit=900):
    off = a.va2off(start_va)
    if off is None:
        return None, None
    reg = {}
    found_sel = None
    found_str = None
    for k, ins in enumerate(md.disasm(a.raw[off:off + limit * 4], start_va)):
        if k > limit:
            break
        if ins.mnemonic == 'adrp':
            reg[ins.operands[0].reg] = ins.operands[1].imm
        elif ins.mnemonic == 'add' and ins.operands[2].type == ARM64_OP_IMM:
            b = ins.operands[1].reg
            if b in reg:
                reg[ins.operands[0].reg] = reg[b] + ins.operands[2].imm
        elif ins.mnemonic in ('ldr', 'ldur') and ins.operands[1].type == ARM64_OP_MEM:
            mem = ins.operands[1].mem
            b = mem.base
            if b in reg:
                slot = reg[b] + mem.disp
                if slot in selrefs:
                    nm = selrefs[slot]
                    if nm in clock_only:
                        found_sel = found_sel or (nm, clock_only[nm])
                if slot in strs:
                    found_str = found_str or strs[slot]
                d = H.deref(('va', slot))
                if d and d[0] == 'va' and d[1] in clock_va:
                    found_sel = found_sel or ('<classref>', clock_va[d[1]])
                elif d and d[0] == 'va' and d[1] in strs:
                    found_str = found_str or strs[d[1]]
        elif ins.mnemonic in ('ret', 'retaa', 'retab'):
            break
    return found_sel, found_str


raw = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'hooks_raw.json')))
out = []
for r in raw:
    sel_hit = str_hit = None
    if r['repl']:
        sel_hit, str_hit = classify(int(r['repl'], 16))
    inband = bool(r['repl']) and 0x60000 <= int(r['repl'], 16) < 0x7eb60
    clock = bool(sel_hit or str_hit)
    out.append(dict(r, clock=clock, evidence=(sel_hit or str_hit), band=inband))

strong = [r for r in out if r['clock']]
band = [r for r in out if r['band']]
print('total %d | strong clock %d | in clock band %d' % (len(out), len(strong), len(band)))
print('--- strong ---')
for r in strong:
    print('%-30s %-44s %s  %s' % (r['cls'], r['sel'], r['repl'], r['evidence']))
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'hooks.json'), 'w'),
          ensure_ascii=False, indent=1)
