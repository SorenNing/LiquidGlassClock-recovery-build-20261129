#!/usr/bin/env python3
import concurrent.futures, json, os, subprocess, sys
from pathlib import Path
root = Path(__file__).resolve().parents[1]
sdk = os.environ.get('LG_IOS_SDK', '/var/minis/shared/sdks/iPhoneOS16.5.sdk')
assert Path(sdk).is_dir(), 'Set LG_IOS_SDK to an iPhoneOS SDK'
out = root/'build'/'syntax'; out.mkdir(parents=True, exist_ok=True)
arch = sys.argv[1] if len(sys.argv) > 1 else 'arm64'
def check(source):
    args = ['clang', '-target', arch+'-apple-ios15.0', '-isysroot', sdk,
            '-fobjc-arc', '-fblocks', '-fsyntax-only', '-ferror-limit=0',
            '-I'+str(root/'Headers'), '-I'+str(root/'Sources'), '-Wno-everything',
            '-Werror=implicit-function-declaration', str(source)]
    result = subprocess.run(args, capture_output=True, text=True)
    (out/(source.name+'.'+arch+'.log')).write_text(result.stdout+result.stderr)
    row = {'file': source.name, 'exit': result.returncode}
    (out/(source.name+'.'+arch+'.json')).write_text(json.dumps(row)+'\n')
    return row
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
    rows = list(pool.map(check, sorted((root/'Sources').glob('*.m'))))
print(json.dumps(rows, indent=2))
(out/(arch+'.json')).write_text(json.dumps(rows, indent=2)+'\n')
raise SystemExit(any(row['exit'] != 0 for row in rows))
