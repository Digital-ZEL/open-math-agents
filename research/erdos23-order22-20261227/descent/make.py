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
from improve import better,swaps
from pathlib import Path
import sys
n=int(sys.argv[1])
with open(f'hints{n}.txt','w') as f:
 for x in Path(f'sample{n}.txt').read_text().split()[:-4]:
  opts=choices(int(x),11)
  hits=[]
  for c in opts:
   p=better(c,12)
   if p:hits.append(f'{c}|{swaps(p)}')
  print(x,len(opts),*hits,file=f)
