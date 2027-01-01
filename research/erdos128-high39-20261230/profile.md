# Full vertices at residual 40 and 115 edges

Suppose G is a maximal triangle-free graph of order 28, maximum degree nine and size 115. Call a vertex of degree nine full. Assume the eighteen vertices outside the closed neighborhood of **each** full vertex induce exactly 40 edges. This is the case remaining at this size under the half-set hypothesis after the lower residual bounds and the [exclusion of 41](exclude41.md) and [larger residuals](residual115.md). The calculation below uses the exact residual assumption directly.

**At least eight vertices are deficient.** More precisely, write f for the number of nonfull vertices and b for the number of edges they span. The following intervals are necessary. Endpoints are inclusive. They do not assert existence.

| f | b |
|---:|---:|
| 8 | 0–3 |
| 9 | 0–7 |
| 10 | 1–11 |
| 11 | 1–16 |
| 12 | 1–20 |
| 13 | 5–25 |
| 14 | 10–30 |
| 15 | 18–36 |
| 16 | 25–42 |
| 17 | 33–46 |
| 18 | 40–50 |
| 19 | 48–54 |
| 20 | 55–59 |
| 21 | 63–64 |
| 22 | 70 |

## Proof

Write F for the p = 28 − f full vertices and D for their complement. Define deficiency d(v) = 9 − deg(v). Deficiencies sum to 22. Each lies between zero and eight since an isolated vertex would contradict maximality. The number of crossing edges is c = 9f − 22 − 2b, and F spans a = 115 − b − c edges.

For x in F its nine neighbors are independent. Their degrees therefore sum to the number of edges outside the residual, namely 75. Consequently their deficiencies sum to **six**. Every full vertex has three to eight neighbors in F. At each such vertex, the positive deficiencies of its neighbors form a partition of six.

For any vertex in D of deficiency d, let t count its full neighbors and i = 9 − d − t its other neighbors. Thus i ≤ f − 1 and i ≤ b. Its t full neighbors form an independent set S in F. Every vertex of S has at most 1 + (6 − d) neighbors in D, so has at least d + 2 neighbors in F. Hence when t is positive we have d ≤ 6, p − t ≥ d + 2 and a ≥ t(d + 2). Also t ≤ p − 3 and a ≤ 8(p − t), since the complement of S in F meets every edge of F.

For an independent set of size s greater than half the order n of a triangle-free graph there are at most s(n − s) edges. Indeed each edge in the complement of the set forces at least s missing crossing pairs at its two endpoints. Each missing pair is counted at most n − s − 1 times. If the complement has at most one vertex the result is immediate. Apply this bound to the t neighbors in F and the i neighbors in D separately.

Group D by deficiency. If a union of classes contains m vertices and the sum of their i values is g, then

    b − floor((f − m)^2 / 4) ≤ g ≤ b + floor(m^2 / 4).

This follows by subtracting the edges entirely outside the union from b and adding those entirely inside, and applying Mantel's theorem on each side.

For a deficiency class j let u(j) be the sum of t over the class. Then the sum of u is c and the sum of j u(j) is 6p. No class above six contributes. The vector u must be the sum of p multiplicity vectors of partitions of six, each using at most the class sizes. The checker tries partitions of 22, then totals for classes six through three. The two sum equations give the remaining two entries. It relaxes the possible class totals to intervals, applies the union inequalities and tests the partition requirement recursively. At each step a partition containing the largest outstanding part can come first by reordering. The recursion needs only one witness per accepted pair.

## Reproduction

Save as check.py and run with Python 3.10 or newer with assertions enabled. Of 441 pairs in the initial edge-count domain, exactly 178 pass these tests. This screen is independent of other necessary conditions.

```python
from functools import lru_cache
from itertools import combinations
if not __debug__:raise SystemExit("Run without -O")
@lru_cache(None)
def parts(n,k,top):
 if k==0:return [()] if n==0 else []
 return [(x,)+r for x in range(min(top,n-k+1),0,-1) if x*k>=n for r in parts(n-x,k-1,x)]
patterns=[s for k in range(1,7) for s in parts(6,k,6)]
@lru_cache(None)
def fits(n,p,u):
 if p==0:return not any(u)
 if not sum(u) or sum(u)>6*p or any(k>p*m for k,m in zip(u,n)):return False
 d=max(i+1 for i,k in enumerate(u) if k)
 for pat in patterns:
  if pat[0]!=d:continue
  v=tuple(pat.count(i) for i in range(1,7))
  if any(t>m or t>k for t,m,k in zip(v,n,u)):continue
  if fits(n,p-1,tuple(k-t for k,t in zip(u,v))):return True
 return False
def find(f,b):
 p=28-f;c=9*f-22-2*b;a=115-c-b
 if c>6*p:return
 for seq in parts(22,f,8):
  h=[0]+[seq.count(d) for d in range(1,9)]
  ranges={};bad=False
  for d in range(1,9):
   n=h[d]
   if not n:
    ranges[d]=(0,0);continue
   deg=9-d
   opt=[t for t in range(max(0,deg-f+1),min(deg,p-3)+1)
     if (not t or (d<=6 and p-t>=d+2 and a>=t*(d+2)))
     and (t*2<=p or a<=t*(p-t)) and a<=8*(p-t)
     and (2*(deg-t)<=f or b<=(deg-t)*(f-deg+t))]
   if not opt:bad=True;break
   lo=max(n*min(opt),n*deg-b-n*n//4)
   hi=min(n*max(opt),p*min(n,6//d),n*deg-max(0,b-(f-n)**2//4))
   if lo>hi:bad=True;break
   ranges[d]=(lo,hi)
  if bad:continue
  classes=[d for d in range(1,9) if h[d]]
  u=[0]*9
  def go(d,x,y):
   if d==2:
    u[2]=y-x;u[1]=2*x-y
    if any(not ranges[i][0]<=u[i]<=ranges[i][1] for i in (1,2)):return
    for k in range(1,len(classes)):
     for I in combinations(classes,k):
      n=sum(h[i] for i in I)
      g=sum(h[i]*(9-i)-u[i] for i in I)
      if g>b+n*n//4 or g<b-(f-n)**2//4:return
    if fits(tuple(h[1:7]),p,tuple(u[1:7])):return (seq,tuple(u[1:]))
    return
   for t in range(ranges[d][0],ranges[d][1]+1):
    if t>x or y-d*t<x-t or y-d*t>(d-1)*(x-t):continue
    u[d]=t
    r=go(d-1,x-t,y-d*t)
    if r:return r
  answer=go(6,c,6*p)
  if answer:return answer

from collections import defaultdict
def universe():
 for f in range(1,23):
  p=28-f
  for b in range(f*f//4+1):
   c=9*f-22-2*b
   a=115-b-c
   if 0<=c<=p*f and 0<=a<=p*p//4:yield f,b
if __name__=='__main__':
 d=defaultdict(list)
 for f,b in universe():
  if find(f,b):d[f].append(b)
 print(len(list(universe())),sum(map(len,d.values())))
 for f,s in d.items():print(f,min(s),max(s),sorted(set(range(min(s),max(s)+1))-set(s)))
 expected={8: (0, 3), 9: (0, 7), 10: (1, 11), 11: (1, 16), 12: (1, 20), 13: (5, 25), 14: (10, 30), 15: (18, 36), 16: (25, 42), 17: (33, 46), 18: (40, 50), 19: (48, 54), 20: (55, 59), 21: (63, 64), 22: (70, 70)}
 assert len(list(universe()))==441
 assert dict(d)=={f:list(range(l,h+1)) for f,(l,h) in expected.items()}
```
