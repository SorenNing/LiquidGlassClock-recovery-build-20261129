#!/usr/bin/env python3
"""Scan the original dylib for every MSHookMessageEx call site and recover
(class, selector, replacement IMP, original-IMP slot).

Used to regenerate Meta/hooks.json, which Tweak.xm's hook wiring is derived from.
"""
import sys, os, struct, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mparse import slices
from fixups import Fixups
from objc import ObjC
from capstone import *
from capstone.arm64 import *
from capstone.arm64 import ARM64_OP_REG, ARM64_OP_IMM, ARM64_OP_MEM

DYLIB = sys.argv[1] if len(sys.argv) > 1 else \
    '/tmp/debx/d/var/jb/Library/MobileSubstrate/DynamicLibraries/liquidass.dylib'

sl = list(slices(DYLIB))
# pick the arm64e slice (complete implementation)
a = sl[1] if len(sl) > 1 else sl[0]
fx = Fixups(a)
o = ObjC(a)
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM); md.detail = True


def stubs(secname, step):
    st = a.sec(secname); out = {}
    if not st: return out
    off = a.va2off(st['addr']); base = st['addr']
    for i in range(0, st['size'], step):
        ins = list(md.disasm(a.raw[off + i:off + i + step], base + i))
        if not ins: continue
        reg = {}; slot = None
        for k in ins:
            if k.mnemonic == 'adrp':
                reg[k.operands[0].reg] = k.operands[1].imm
            elif k.mnemonic == 'add' and k.operands[2].type == ARM64_OP_IMM:
                b = k.operands[1].reg
                if b in reg: reg[k.operands[0].reg] = reg[b] + k.operands[2].imm
            elif k.mnemonic == 'ldr' and k.operands[1].type == ARM64_OP_MEM:
                b = k.operands[1].mem.base
                if b in reg:
                    slot = reg[b] + k.operands[1].mem.disp
                    break
        if slot:
            v = fx.val(slot)
            if v and v[0] == 'sym': out[base + i] = v[1]
    return out


AU = stubs('__auth_stubs', 0x10)
HOOK_STUB = next((k for k, v in AU.items() if v == '_MSHookMessageEx'), None)
GETCLASS = {k for k, v in AU.items() if v in ('_objc_getClass', '_NSClassFromString')}
# stubs that simply forward their argument/return value through
PASSTHRU = {k for k, v in AU.items() if v in ('_object_getClass', '_objc_opt_class',
                                              '_objc_opt_self', '_objc_retainAutoreleasedReturnValue')}
if HOOK_STUB is None:
    sys.exit('MSHookMessageEx stub not found')

txt = a.sec('__text')
toff = a.va2off(txt['addr'])
ins_all = list(md.disasm(a.raw[toff:toff + txt['size']], txt['addr']))
CALLS = [i for i, ins in enumerate(ins_all)
         if ins.mnemonic == 'bl' and ins.operands and ins.operands[0].type == ARM64_OP_IMM
         and ins.operands[0].imm == HOOK_STUB]

cls_va = {}
for cn, c in o.classes.items():
    if isinstance(c.get('va'), int):
        cls_va[c['va']] = cn

CALLEE = set(range(ARM64_REG_X19, ARM64_REG_X28 + 1)) | {ARM64_REG_FP, ARM64_REG_LR}
SKIP_W = ('str', 'stp', 'cmp', 'tst', 'blr', 'cbz', 'cbnz', 'tbz', 'tbnz',
          'strb', 'strh', 'strd', 'stur')


def wreg(ins):
    if ins.operands and ins.operands[0].type == ARM64_OP_REG and ins.mnemonic not in SKIP_W:
        return ins.operands[0].reg
    return None


def deref(x):
    if not x or x[0] not in ('va', 'mem', 'page'): return None
    addr = x[1]
    v = fx.val(addr)
    if v: return v
    off = a.va2off(addr)
    if off is None: return None
    raw = struct.unpack('<Q', a.raw[off:off + 8])[0]
    if (raw >> 62) & 1:
        ord_ = raw & 0xffff
        return ('sym', fx.imports[ord_]['name'] if ord_ < len(fx.imports) else '?')
    if (raw >> 63) & 1: return ('va', raw & 0xffffffff)
    return ('va', raw & 0x7ffffffff)


def resolve(reg, idx, depth=0):
    if depth > 8: return None
    j = idx - 1; n = 0
    while j >= 0 and n < 1200:
        ins = ins_all[j]
        if ins.mnemonic == 'bl' and reg not in CALLEE:
            tgt = ins.operands[0].imm if ins.operands and ins.operands[0].type == ARM64_OP_IMM else None
            if reg == ARM64_REG_X0:
                if tgt in GETCLASS:
                    return ('getclass', j)
                if tgt in PASSTHRU:
                    return resolve(ARM64_REG_X0, j, depth + 1)
            return None
        if wreg(ins) == reg:
            m = ins.mnemonic
            if m == 'adrp': return ('page', ins.operands[1].imm)
            if m in ('paciza', 'pacib', 'pacda', 'pacdb', 'autiza', 'autib', 'xpaci', 'xpacd'):
                j -= 1; n += 1; continue
            if m == 'mov':
                if ins.operands[1].type == ARM64_OP_REG:
                    src = ins.operands[1].reg
                    if src == ARM64_REG_X0 and j > 0 and ins_all[j - 1].mnemonic == 'bl':
                        tgt = ins_all[j - 1].operands[0].imm
                        if tgt in GETCLASS:
                            return ('getclass', j - 1)
                        if tgt in PASSTHRU:
                            return resolve(ARM64_REG_X0, j - 1, depth + 1)
                        return None
                    return resolve(src, j, depth + 1)
                if ins.operands[1].type == ARM64_OP_IMM:
                    return ('imm', ins.operands[1].imm)
                return None
            if m == 'add' and ins.operands[2].type == ARM64_OP_IMM:
                v = resolve(ins.operands[1].reg, j, depth + 1)
                if v and v[0] in ('page', 'va'): return ('va', v[1] + ins.operands[2].imm)
                return None
            if m in ('ldr', 'ldur') and ins.operands[1].type == ARM64_OP_MEM:
                mem = ins.operands[1].mem
                if mem.base == ARM64_REG_SP:
                    slot = mem.disp; k = j - 1; c = 0
                    while k >= 0 and c < 1200:
                        p = ins_all[k]
                        if (p.mnemonic in ('str', 'stur') and p.operands[1].type == ARM64_OP_MEM
                                and p.operands[1].mem.base == ARM64_REG_SP
                                and p.operands[1].mem.disp == slot):
                            return resolve(p.operands[0].reg, k, depth + 1)
                        if p.mnemonic == 'bl' and reg not in CALLEE: break
                        k -= 1; c += 1
                    return None
                v = resolve(mem.base, j, depth + 1)
                if v and v[0] in ('page', 'va'): return ('mem', v[1] + mem.disp)
                return None
            return None
        j -= 1; n += 1
    return None


def cstr(va):
    return a.cstr(va) if a.va2off(va) is not None else None



def cfstring_str(va):
    """Resolve a name that may be a __cfstring constant or a plain cstring."""
    st = a.sec('__cfstring', '__DATA_CONST') or a.sec('__cfstring', '__TEXT')
    if st and st['addr'] <= va < st['addr'] + st['size']:
        off = a.va2off(va + 0x10)
        if off is not None:
            ptr = struct.unpack('<Q', a.raw[off:off + 8])[0]
            t = fx.val(va + 0x10)
            if t and t[0] == 'va':
                ptr = t[1]
            o2 = a.va2off(ptr & 0x7ffffffff)
            if o2 is not None:
                return a.cstr(ptr & 0x7ffffffff)
    return cstr(va)


def class_of(idx):
    """Class name for the hook at instruction index idx."""
    v = resolve(ARM64_REG_X0, idx)
    if not v: return None
    if v[0] == 'getclass':
        inner = resolve(ARM64_REG_X0, v[1])
        if inner and inner[0] in ('page', 'va'):
            s = cfstring_str(inner[1])
            if s and all(ch.isalnum() or ch in '_$.' for ch in s): return s
        return None
    if v[0] == 'page': v = ('va', v[1])
    if v[0] in ('va', 'mem'):
        d = deref(v)
        if d and d[0] == 'va':
            nm = cls_va.get(d[1])
            if nm: return nm
            s = cstr(d[1])
            if s and all(ch.isalnum() or ch in '_$.' for ch in s) and len(s) > 2: return s
        if d and d[0] == 'sym':
            return d[1]
    return None


def sel_of(idx):
    v = resolve(ARM64_REG_X1, idx)
    if not v: return None
    if v[0] == 'page': v = ('va', v[1])
    if v[0] in ('va', 'mem'):
        d = deref(v)
        if d and d[0] == 'va': return cstr(d[1])
        if d and d[0] == 'sym': return d[1]
    return None


out = []
for ci in CALLS:
    x2 = resolve(ARM64_REG_X2, ci); x3 = resolve(ARM64_REG_X3, ci)
    out.append(dict(
        site=hex(ins_all[ci].address),
        cls=class_of(ci),
        sel=sel_of(ci),
        repl=hex(x2[1]) if (x2 and x2[0] in ('va', 'page')) else None,
        orig=hex(x3[1]) if (x3 and x3[0] in ('va', 'page')) else None,
    ))

named = [r for r in out if r['cls'] and r['sel']]
print('call sites: %d  fully resolved: %d  cls-only: %d  repl: %d' % (
    len(out), len(named), sum(1 for r in out if r['cls']), sum(1 for r in out if r['repl'])))
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'hooks_raw.json'),
                    'w'), ensure_ascii=False, indent=1)
for r in out[:6]:
    print(r)
