from pathlib import Path
import sys
from collections import Counter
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
if not __debug__:raise RuntimeError
target=set(map(int,Path('masks.txt').read_text().split()))
roots=list(map(int,Path(sys.argv[1]).read_text().split()))
assert len(roots)==len(set(roots))==87142
results=set()
counts=Counter()
for m in roots:
 e=m.bit_count()
 if e>=18:continue
 rows=[r>>55 for r in choices(m,11)]
 av=sum(r.bit_count()==1 for r in rows)
 a=max(r.bit_count() for r in rows)
 if e+max(2*a,av+1)<18:
  results.add(m)
  counts[e,a,av]+=1
print(len(roots),len(results),len(target-results),len(results-target))
for k,v in sorted(counts.items()):print(*k,v)
assert results==target
