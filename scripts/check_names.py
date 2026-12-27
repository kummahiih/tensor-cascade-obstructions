#!/usr/bin/env python3
"""Resolve each mapped name from the actual root import again with Lean."""
from pathlib import Path
import json
import re
import subprocess
import tempfile

root=Path(__file__).resolve().parents[1]
rows=json.loads((root/'paper/claims.json').read_text())
selected={x['declaration'] for x in rows}
passages=(root/'verification/COVERAGE.md').read_text()
names=re.findall(r'^~~~lean\n(Obstructions\.[^\s]+) :$'.replace('~',chr(96)),passages,re.MULTILINE)
assert len(names)==len(set(names)) and selected <= set(names)
assert all(re.fullmatch(r'Obstructions[.][A-Za-z0-9._]+',n) for n in names)
with tempfile.TemporaryDirectory() as scratch:
    path=Path(scratch)/'Resolve.lean'
    path.write_text('import Obstructions\n'+''.join('#check '+n+'\n' for n in names))
    result=subprocess.run(['lake','env','lean',str(path)],cwd=root,text=True,capture_output=True)
    if result.returncode:
        raise RuntimeError(result.stdout+result.stderr)
    print('lake env lean Resolve.lean  (import Obstructions, one #check per name)')
    for n in names:
        assert re.search(r'^'+re.escape(n)+r'(?=\s)',result.stdout,re.MULTILINE), n
        print(('direct' if n in selected else 'supporting'), n)
    print(f'Lean resolved {len(names)} names, including {len(selected)} selected for the journal.')
