#!/usr/bin/env python3
"""Import user-owned, previously archived glyph code (no sample binary)."""
from pathlib import Path
import hashlib,json
root=Path(__file__).resolve().parents[1]
ref=Path('/var/minis/workspace/liquidclock-renderer-reference-011')
out=root/'GlyphPipeline'; out.mkdir(exist_ok=True)
receipts=[]
for name in ('LACClockTextField.h','LACClockTextField.mm'):
 src=ref/'src/clock'/name
 target=out/name
 if target.exists(): raise SystemExit(f'Refuse overwrite {target}')
 target.write_bytes(src.read_bytes())
 receipts.append({'file':str(target.relative_to(root)),'origin':str(src.relative_to(ref)), 'sha256':hashlib.sha256(src.read_bytes()).hexdigest()})
source=ref/'tests/test_textfield_native.mm'
target=root/'tests/test_glyph_native.mm'
if target.exists(): raise SystemExit(f'Refuse overwrite {target}')
target.write_text(source.read_text().replace('../src/clock/LACClockTextField.mm','../GlyphPipeline/LACClockTextField.mm'))
(out/'import-receipt.json').write_text(json.dumps(receipts,indent=2)+'\n')
print('Imported glyph pipeline and original native tests; geometry-only header supplied separately.')
