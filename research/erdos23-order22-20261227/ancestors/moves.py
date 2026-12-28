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
 return [m|(r<<(k*(k-1)//2)) for r in rows if m.bit_count()+r.bit_count()<=27]
def read(path):return list(map(int,Path(path+'.actual').read_text().split()))
if __name__=='__main__':
 for k,a,b in [(11,'roots','parents'),(12,'parents','terminal')]:
  xs=read(a);ys=set(read(b))
  options=[x for m in xs for x in choices(m,k)]
  print(k,len(xs),len(options),len(ys),len(ys-set(options)))
from improve import better,swaps
def prepare(k,domain,expected):
 good=set(expected)
 byroot=defaultdict(list)
 count=0
 for m in domain:
  for c in choices(m,k):
   if c in good:continue
   p=better(c,k+1)
   if p:byroot[m%(1<<55)].append(f'{c}|{swaps(p)}')
   else:
    if count<3:print('extra',c,c.bit_count())
    count+=1
 print(k,sum(map(len,byroot.values())),count,flush=True)
 return byroot
if __name__=='__main__':
 roots=read('roots');parents=read('parents');term=read('terminal')
 for k,dom,exp in [(11,roots,parents),(12,parents,term)]:
  hints=prepare(k,dom,exp)
  for r in roots:Path(f'{r}.{k}').write_text(' '.join(hints[r]))
 masks=defaultdict(list)
 for m in term:masks[m%(1<<55)].append(m)
 for r in roots:Path(f'{r}.targets').write_text(' '.join(map(str,masks[r])))
