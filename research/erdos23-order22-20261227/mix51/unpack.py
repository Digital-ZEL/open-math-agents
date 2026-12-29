"""Recover the exact certificate ledgers and input lists from the public text files."""
from pathlib import Path
import base64,gzip,json,hashlib
def store(path,data):
 if path.exists():
  if path.read_bytes()!=data:raise ValueError(f'Different existing file {path}')
 else:
  with path.open('xb') as f:f.write(data)
for n in (13,14):
 data=gzip.decompress(base64.b64decode(Path(f'ledger{n}.gz.b64').read_bytes()))
 inv=b''.join(line.split()[2]+b'\n' for line in data.splitlines())
 expected=json.load(open('counts.json'))[str(n)]['input_sha256']
 if hashlib.sha256(inv).hexdigest()!=expected:raise ValueError('inventory mismatch')
 Path('inventory').mkdir(exist_ok=True)
 store(Path('inventory')/f'next{n}.txt',inv)
 store(Path(f'certs{n}'),data)
