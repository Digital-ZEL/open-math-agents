from pathlib import Path
from collections import defaultdict
import sys
if not __debug__:raise RuntimeError
def choices(m,k):
 adj=[0]*k
 start=0
 for i in range(k):
  row=(m>>(i*(i-1)//2))&((1<<i)-1)
  start=max(start,(row&-row).bit_length()-1 if row else i)
  for j in range(i):
   if row>>j&1:adj[i]|=1<<j;adj[j]|=1<<i
 d=adj[0].bit_count()
 assert d<k-1 and d<=7 and all(x.bit_count()<=d for x in adj)
 rows=[0]
 for i in range(start,k):
  if adj[i].bit_count()>=d:continue
  rows.extend([r|1<<i for r in rows if not adj[i]&r and r.bit_count()<d])
 return [m|(r<<(k*(k-1)//2)) for r in rows]
import json
from improve import better,swaps
def mask(l):return int(''.join(f'{ord(x)-63:06b}' for x in l.split()[0][1:])[::-1],2)
d=json.loads(Path('moves.json').read_text())
lines=Path('selected.out').read_text().splitlines()
if len(sys.argv)>1:
 source=[l for p in sys.argv[1:] for l in Path(p).read_text().splitlines() if str(mask(l)%2**55) in d]
 assert source==lines
assert len(lines)==len(set(map(mask,lines)))==22040
for r,(parents,a,b) in d.items():
 root=int(r)
 leaves={mask(l) for l in lines if mask(l)%2**55==root}
 assert sorted({m%2**66 for m in leaves})==parents
 counts=[]
 for k,domain,expected,hints in [(11,[root],set(parents),a),(12,parents,leaves,b)]:
  options={c for m in domain for c in choices(m,k)}
  assert expected<=options
  proof=[]; outside=[]
  for c in options-expected:
   if k==12 and not 18<=c.bit_count()<=27:
    outside.append(c);continue
   p=better(c,k+1)
   assert p
   proof.append(f'{c}|{swaps(p)}')
  assert sorted(proof)==sorted(hints)
  counts.extend([len(options),len(hints),len(expected),len(outside)])
 print(root,*counts)
