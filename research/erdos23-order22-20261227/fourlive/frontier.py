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
from collections import Counter
base=Path(sys.argv[1])
parents=set(map(int,(base/'parents.out').read_text().split()))
leaves={mask(l) for p in (base/'extra.out',Path(sys.argv[2])) for l in p.read_text().splitlines()}
assert len(parents)==2318 and len(leaves)==66072
assert {m%2**66 for m in leaves}<=parents
t=Counter()
for line in (base/'summary.out').read_text().splitlines():
 root,np,nf,*_=map(int,line.split())
 ps={m for m in parents if m%2**55==root}
 fs={m for m in leaves if m%2**55==root}
 assert len(ps)==np and len(fs)==nf
 initial=set(choices(root,11))
 final={c for p in ps for c in choices(p,12)}
 assert ps<=initial and fs<=final
 assert all(c.bit_count()<=27 for c in initial)
 out=Counter(c.bit_count() for c in final if not 18<=c.bit_count()<=27)
 t.update(out)
 print(root,np,nf,len(initial),len(final),*[out[i] for i in (17,28,29,30,31)])
print(sorted(t.items()),file=sys.stderr)
