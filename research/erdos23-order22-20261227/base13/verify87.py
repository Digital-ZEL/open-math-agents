from pathlib import Path as P
from subprocess import run
import sys
if not __debug__:raise RuntimeError('Enable assertions')
for f in ('generate.py','packed.py'):run([sys.executable,f],check=True)
rows=P('rows13').read_text().splitlines()
body=P('Bare87.lean').read_text().split('def bare87 : List Row := [\n')[1].split(']\ntheorem')[0]
assert body==',\n'.join(rows)
assert len(rows)==87 and len(P('case13').read_text().splitlines())==87
print('Matched 87 literal Lean records')
