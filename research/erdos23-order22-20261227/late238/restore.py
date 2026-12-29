"""Reconstruct this batch's input inventories from the previous public ledgers."""
import base64,gzip,hashlib,json,sys
from pathlib import Path as P
source=P(sys.argv[1])
dest=P(sys.argv[2])
dest.mkdir(exist_ok=True)
for n in (13,14):
 raw=gzip.decompress(base64.b64decode((source/f'ledger{n}.gz.b64').read_bytes()))
 data=b''.join(line.split()[2]+b'\n' for line in raw.splitlines() if line.startswith(b'D '))
 expected=json.load(open('counts.json'))[str(n)]['input_sha256']
 if hashlib.sha256(data).hexdigest()!=expected:raise ValueError('inventory mismatch')
 out=dest/f'remaining{n}.txt'
 if out.exists():
  if out.read_bytes()!=data:raise ValueError('different existing inventory')
 else:
  with out.open('xb') as f:f.write(data)
 print(n,expected)
