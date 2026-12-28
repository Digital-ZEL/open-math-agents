from collections import Counter
from pathlib import Path
import sys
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
cases=[]
for line in Path(sys.argv[1]).read_text().splitlines():
 n,m,*_=map(int,line.split())
 if n!=13:continue
 rows=[x>>55 for x in choices(m,11)]
 alpha=max(x.bit_count() for x in rows)
 av=sum(x.bit_count()==1 for x in rows)
 e=m.bit_count()
 if e+max(2*alpha,av+1)<18:cases.append(m)
assert cases==sorted(set(cases)) and len(cases)==1433
Path('masks.txt').write_text(''.join(f'{m}\n' for m in cases))
