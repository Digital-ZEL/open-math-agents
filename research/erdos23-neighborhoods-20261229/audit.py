"""Reconstruct the compressed ledgers and bind every entry to the family315 inventory."""
import base64,gzip,hashlib,json,subprocess as sp
from pathlib import Path as P
if not __debug__:raise RuntimeError('enable assertions')
for n,count in [(13,81763),(14,92523)]:
 data=gzip.decompress(base64.b64decode(P(f'proof{n}.gz.b64').read_bytes()))
 for line in data.splitlines():
  fields=line.split()
  assert len(fields)>=7 and (len(fields)-2)%5==0 and all(x.isdigit() for x in fields)
  assert int(fields[0])==n
 masks=sp.check_output(['./verify'],input=data)
 assert len(masks.splitlines())==len(set(masks.splitlines()))==count
 assert hashlib.sha256(masks).hexdigest()==json.load(open('inventory.json'))[str(n)]
 print(n,count,'verified')
for line,code in [('13 3890152523 2047 1 0 0 0',4),('13 3890152523 0 1 0 0 0',8),('13 3890152523 1598 1 0 0 1',5)]:
 r=sp.run(['./verify'],input=line.encode(),capture_output=True)
 assert r.returncode==code,(line,r.returncode)
 print('Rejected control',code)
