"""Independent enumeration of all 2^11 subsets and all proposed labelings."""
from ast import literal_eval
from collections import Counter
from pathlib import Path
from sys import argv
if not __debug__: raise RuntimeError
def adjacent(m,i,j):
 if i==j:return 0
 i,j=max(i,j),min(i,j)
 return (m>>(i*(i-1)//2+j))&1
def edges(m,p):
 return tuple(adjacent(m,p[i],p[j]) for i in range(12) for j in range(i))
def improves(m,r,swaps):
 child=m+(r<<55)
 p=list(range(12))
 before=edges(child,p)
 for i,j in swaps:
  assert 0<=i<12 and 0<=j<12
  p[i],p[j]=p[j],p[i]
 return edges(child,p)>before
def possible(m):
 adj=[sum(adjacent(m,i,j)<<j for j in range(11)) for i in range(11)]
 d=adj[0].bit_count()
 assert 0<d<10
 assert max(x.bit_count() for x in adj)==d
 available=0
 for j in range(11):
  if adj[j].bit_count()>=d:continue
  if all(adj[i]%2**(j+1)!=0 for i in range(j+1,11)):available|=1<<j
 return {r for r in range(1,2048) if (r&available)==r and r.bit_count()<=d and
         all(not (r>>i&1 and r&adj[i]) for i in range(11))}
def capacity(n,c):
 k=12
 t=n-k
 adj=[sum(adjacent(c,i,j)<<j for j in range(k)) for i in range(k)]
 d=adj[0].bit_count()
 assert d<=21-n-1 and all(x.bit_count()<=d for x in adj)
 available=[j for j in range(k) if adj[j].bit_count()<d and
   all(adj[i]%(1<<(j+1)) for i in range(j+1,k))]
 def alpha(xs):
  if not xs:return 0
  x=xs[0]
  return max(alpha(xs[1:]),1+alpha([y for y in xs[1:] if not (adj[x]>>y)&1]))
 a=alpha(available)
 slack=sum(min(t,d-adj[j].bit_count()) for j in available)
 reduced=sum(min(t-1,d-adj[j].bit_count()) for j in available)
 e=c.bit_count()
 # The number of hidden edges is bounded by floor(t^2/4).
 if 2*e+t*(a+d)<36 or e+t*a+t*t//4<18:return 'independent'
 if e+max(slack,reduced+t*t//4)<18:return 'fork'
 if e+max(t*a,reduced+t*t//4)<18:return 'joint'
 assert e+t*d<18,(n,c)
 return 'degree'
base=Path('../descent')
special=[]
for n in (13,14):
 plain={m:(k,t) for x,m,k,t in (map(int,l.split()) for l in (base/'plain.out').read_text().splitlines()) if x==n}
 target={m:k for x,m,k,_ in (map(int,l.split()) for l in (base/'dead.out').read_text().splitlines()) if x==n}
 old={m for m,(_,t) in plain.items() if not t}
 assert old<=target.keys()
 used=set(old)
 for mode in ('data','mix'):
  counts=Counter()
  data=[literal_eval(l) for l in Path(f'{mode}{n}.txt').read_text().splitlines()]
  assert [m for m,_ in data]==sorted(set(m for m,_ in data))
  for m,rows in data:
   assert m in target and m<2**55 and m not in used and plain[m][1]>0
   used.add(m)
   assert 4*m.bit_count()+(n-11)**2<72
   opts=possible(m)
   assert len(opts)+1==target[m]==plain[m][0]
   assert len(rows)==len(dict(rows)) and dict(rows).keys()<=opts
   assert (mode=='data')==(dict(rows).keys()==opts)
   for r,p in rows:
    assert improves(m,r,p) and not improves(m,r,[])
    counts['swaps']+=len(p)
   counts['moves']+=len(rows)
   counts['eligible']+=1+len(opts)
   for r in sorted(opts-dict(rows).keys()):
    reason=capacity(n,m+(r<<55))
    counts[reason]+=1
    if reason=='degree':special.append((n,m,r))
  print(n,mode,len(data),*(counts[k] for k in ('eligible','moves','swaps','independent','fork','joint','degree')))
 assert used==set(target)
Path('degree.txt').write_text(''.join(f'{n} {m} {r}\n' for n,m,r in special))
