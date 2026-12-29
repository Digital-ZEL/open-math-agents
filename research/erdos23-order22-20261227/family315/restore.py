"""Rebuild the two input lists from the two preceding batches."""
import base64,gzip,hashlib,json,sys
from pathlib import Path as P
prior,late,dest=map(P,sys.argv[1:])
dest.mkdir(exist_ok=True)
for n in (13,14):
 rows=gzip.decompress(base64.b64decode((prior/f'ledger{n}.gz.b64').read_bytes()))
 omit={m for k,m,*_ in json.load(open(late/'rows.json')) if k==n}
 raw=b''.join(l.split()[2]+b'\n' for l in rows.splitlines() if l.startswith(b'D ') and int(l.split()[2]) not in omit)
 expected=json.load(open('counts.json'))['inventory'][str(n)]['sha256']
 if hashlib.sha256(raw).hexdigest()!=expected:raise ValueError('input mismatch')
 out=dest/f'next{n}.txt'
 if out.exists():
  if out.read_bytes()!=raw:raise ValueError('different existing file')
 else:
  with out.open('xb') as f:f.write(raw)
 print(n,expected)
