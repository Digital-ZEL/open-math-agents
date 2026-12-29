"""Independent subset enumeration and direct lexicographic comparison."""
import json
from pathlib import Path
from itertools import combinations
if not __debug__:raise RuntimeError
def edge(m,i,j):
 if i<j:i,j=j,i
 return i!=j and bool(m & (1<<(i*(i-1)//2+j)))
def options(m,k):
 n=range(k)
 deg=[sum(edge(m,i,j) for j in n) for i in n]
 cap=deg[0]
 assert cap==max(deg) and cap<=7 and cap<k-1
 closed={j for j in n if any(not any(edge(m,i,u) for u in range(j+1)) for i in range(j+1,k))}
 for x in range(1<<k):
  v=[j for j in n if (x>>j)&1]
  if len(v)>cap or any(j in closed or deg[j]>=cap for j in v):continue
  if any(edge(m,i,j) for i,j in combinations(v,2)):continue
  yield m | x<<(k*(k-1)//2)
def beats(m,s,k):
 p=list(range(k))
 assert len(s)%2==0
 for u,v in zip(s[::2],s[1::2]):
  i,j=ord(u)-48,ord(v)-48
  assert min(i,j)>=0 and max(i,j)<k
  p[i],p[j]=p[j],p[i]
 def key(q):return [edge(m,q[i],q[j]) for i in range(k) for j in range(i)]
 return key(p)>key(range(k))
def masks(paths):
 leaves=set()
 for path in paths:
  for line in Path(path).read_text().splitlines():
   g=line.split()[0]
   bits=[(ord(c)-63)>>i&1 for c in g[1:] for i in reversed(range(6))]
   m=sum(x<<i for i,x in enumerate(bits))
   assert m not in leaves
   leaves.add(m)
 return leaves
def check(leaves,root,parents,a,b):
 for k,domain,good,moves in [(11,[root],set(parents),a),(12,parents,{x for x in leaves if x%2**55==root},b)]:
  opts={c for m in domain for c in options(m,k)}
  hints={int(t.split('|')[0]):t.split('|')[1] for t in moves}
  assert len(hints)==len(moves)
  assert all(beats(c,s,k+1) for c,s in hints.items())
  rejected={c for c in opts if k==12 and not 18<=c.bit_count()<=27}
  assert opts==good|set(hints)|rejected
  assert len(opts)==len(good)+len(hints)+len(rejected)
  print(root,k,len(domain)*(1<<k),len(opts),len(good),len(hints),len(rejected))
if __name__=="__main__":
 leaves=masks(["selected.out"])
 for r,args in json.loads(Path("moves.json").read_text()).items():check(leaves,int(r),*args)
