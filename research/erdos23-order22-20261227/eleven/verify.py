from pathlib import Path
from itertools import combinations
import hashlib,sys
if not __debug__:raise RuntimeError
def allowed(m,k,n):
 e=m.bit_count()
 if e>=18:return True
 a=[0]*k;start=0
 for i in range(k):
  r=(m>>(i*(i-1)//2))&((1<<i)-1)
  start=max(start,(r&-r).bit_length()-1 if r else i)
  a[i]=r
  while r:
   x=r&-r
   a[x.bit_length()-1]|=1<<i
   r-=x
 cap=a[0].bit_count()
 assert max(x.bit_count() for x in a)==cap
 t=n-k
 need=max((18-e-t*t//4+t-1)//t,(36-2*e-t*cap+t-1)//t)
 if need<=0:return True
 eligible=[i for i in range(start,k) if a[i].bit_count()<cap]
 return any(all(not (a[x]>>y&1) for x,y in combinations(J,2)) for J in combinations(eligible,need))
def masks(path):return list(map(int,Path(path).read_text().split()))
for n in (13,14):
 prev=masks(f'../ten/eleven{n}.txt')
 valid={m for m in prev if allowed(m,11,n)}
 if sys.argv[1]=='11':
  actual={}
  for p in Path('filters').glob(f'out{n}-*'):
   for line in p.read_text().splitlines():
    m,flag=line.split();m=int(m)
    assert flag in ['true','false'] and m not in actual
    actual[m]=flag=='true'
  assert sorted(actual)==prev
  assert valid=={m for m in actual if actual[m]}
  Path(f'kept11-{n}.actual').write_text(''.join(f'{m}\n' for m in sorted(valid)))
  print(n,len(prev),len(valid),len(prev)-len(valid))
 else:
  rows=masks(f'level12-{n}.actual')
  keep=[m for m in rows if m%(1<<55) in valid and allowed(m,12,n)]
  assert keep==masks(f'kept12-{n}.actual')
  parents={x%(1<<55) for x in keep}
  assert parents<=valid
  print(n,len(rows),len(keep),len(valid-parents),hashlib.sha256(Path(f'kept12-{n}.actual').read_bytes()).hexdigest(),flush=True)
