#!/usr/bin/env python3
"""Verify fail-closed hook policy, not selector-name metadata coverage."""
import json, sys
from pathlib import Path
root = Path(__file__).resolve().parents[1]
src = (root/'Tweak.xm').read_text()
policy = json.loads((root/'Meta/hook-policy.json').read_text())
startup = (root/'Headers/LGClockStartupPolicy.h').read_text()
recovered = [h for h in json.loads((root/'Meta/hooks.json').read_text()) if h.get('band')]
assert policy['recovered_sites'] == len(recovered)
assert policy['production_hooks_enabled'] is False and 'return false;' in startup
assert 'LGClockInstallVoidNoArgHook' in src
assert '%hook' not in src and '%orig' not in src
assert 'method_setImplementation' not in src
assert 'withBoundingRect:' not in src and 'ForLocation:' not in src
assert 'sel_registerName("dealloc")' not in src
assert 'NSClassFromString(@"UILabel")' not in src
assert src.count('MSHookMessageEx);') == len(policy['candidate_methods'])
assert 'if (!LGClockProductionHooksAllowed()) return;' in src
assert 'static __thread BOOL gLGClockUpdating;' in src
print(f'{len(recovered)} recovered sites retained as evidence; {len(policy["candidate_methods"])} ABI-validated candidates; 0 production hooks enabled (black-screen containment)')
