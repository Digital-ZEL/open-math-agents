from pathlib import Path
import sys
base=Path('../descent')
sys.path.insert(0,str(base.resolve()))
from improve import better,swaps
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
for n in (13,14):
 plain={m:t for i,m,k,t in (map(int,l.split()) for l in (base/'plain.out').read_text().splitlines()) if i==n}
 data={'data':[],'mix':[]}
 for line in (base/'dead.out').read_text().splitlines():
  i,m,k,_=map(int,line.split())
  if i!=n or not plain[m]:continue
  children=choices(m,11)
  assert len(children)==k and m in children
  hints=[]
  for c in children:
   p=better(c,12)
   if p:
    chars=swaps(p)
    hints.append((c>>55,[(ord(x)-48,ord(y)-48) for x,y in zip(chars[::2],chars[1::2])]))
  data['data' if len(hints)==k-1 else 'mix'].append((m,sorted(hints)))
 for mode,rows in data.items():
  Path(f'{mode}{n}.txt').write_text('\n'.join(map(str,rows))+'\n')
