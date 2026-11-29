#!/usr/bin/env python3
"""Check that every clock-owned hook in Meta/hooks.json is wired up in Tweak.xm."""
import json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)

hooks = json.load(open(os.path.join(HERE, 'hooks.json')))
src = open(os.path.join(ROOT, 'Tweak.xm')).read()

blocks = dict(re.findall(r'%hook\s+(\w+)\n(.*?)%end', src, re.S))
wired = {}
for cls, body in blocks.items():
    sels = re.findall(r'^-\s*\([^)]*\)\s*([^{]+)\{', body, re.M)
    names = set()
    for raw in sels:
        parts = re.findall(r'(\w+)\s*:', raw)
        names.add(''.join(p + ':' for p in parts) if parts else raw.strip())
    wired[cls] = names

# runtime-resolved hooks: emitted by gen_tweak.py as
#   // __hook__ <Full.Class> <selector>
# inside LGClockInstallRuntimeHooks()
for m in re.findall(r'// __hook__\s+(\S+)\s+(.+)', src):
    wired.setdefault(m[0], set()).add(m[1].strip())

want = [h for h in hooks if h.get('band')]
wired_n = unresolved = missing = 0
for h in want:
    cls, sel = h.get('cls'), h.get('sel')
    if not cls or not sel:
        unresolved += 1
        print('  %-10s %-42s %-46s class/selector lives in a runtime arg' %
              (h['site'], cls or '-', sel or '-'))
        continue
    full = cls
    short = cls.rsplit('.', 1)[-1]
    if sel in wired.get(full, set()) or sel in wired.get(short, set()):
        wired_n += 1
        if full != short:
            print('  %-10s %-42s %-46s WIRED (runtime marker)' % (h['site'], full, sel))
    else:
        missing += 1
        print('  %-10s %-42s %-46s NOT WIRED' % (h['site'], cls, sel))

print('%d clock hook sites: %d wired, %d statically unresolvable, %d missing' %
      (len(want), wired_n, unresolved, missing))
sys.exit(1 if missing else 0)
