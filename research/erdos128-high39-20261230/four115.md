# Simultaneous neighborhoods of weight-four rows at 115 edges

Let G be maximal triangle-free on 28 vertices with 115 edges and maximum degree nine. Assume every fourteen vertices span at least sixteen edges. Fix a vertex x of degree nine such that the eighteen rows T outside its closed neighborhood span 40 edges. The nine neighbors of x are the owners. A row's weight is the number of owners it sees.

**The following configurations of rows are impossible.** The left column lists weights on distinct selected rows L, one digit per row. The middle column is the minimum number of additional weight-four rows forbidden with L. Zero means L alone is impossible. The final column counts labeled graphs on L passing the initial tests below.

| Weights on L | Forbidden from | Labeled graphs |
|---|---:|---:|
| 12223 | 7 | 3 |
| 113333 | 4 | 42 |
| 122333 | 8 | 62 |
| 122233 | 0 | 0 |
| 1223333 | 0 | 0 |
| 222223 | 5 | 40 |
| 12333333 | 2 | 1080 |
| 22233333 | 4 | 1260 |
| 133333333 | 5 | 10080 |

For example, if there is a one, two twos and three threes, there can be at most seven fours. L need not contain all rows below four. These computer-assisted bounds are necessary conditions. They leave the 115-edge case open.

## The light graph

Write e(S) for the number of internal edges and f(S) for e(S) plus the weight sum. Use the [small-set bounds and pair equality condition](start115.md) at 40 residual edges. On two through five rows the costs f are at least 3, 6, 11 and 16. If a pair costs three then for every outside row its weight plus its number of neighbors in the pair is four or five.

Generate labeled triangle-free graphs on L one row at a time. Choose an independent subset of the preceding rows as the new neighborhood, imposing the cost and pair tests as soon as their vertices are present. No vertex can see five rows of L, since they would be independent and cost at most fifteen. Impose maximum degree four within L. This gives the counts in the table without symmetry reduction.

## Fitting the fours together

Select b further rows of weight four. For each such row its neighborhood M in L is independent and has size at most four. It meets every four-set of cost eleven by the five-row bound. It meets every triple of cost six by the four-row bound. It meets any pair of cost three at most once by pair equality.

For a triple J of cost seven, call an outside row cheap if its weight plus its number of neighbors in J is four. Any two cheap rows must be adjacent, since otherwise the resulting five-set costs fifteen. Thus there are at most two. If r such rows are already in L, at most 2 − r of the b neighborhoods may miss J. Each neighborhood missing J must include all r of those rows.

For S in L of size i from one through five let d_L(S) be its degree sum in L. The total number of edges from S to the b selected fours is bounded by

    min(c[i] + e(S), sum over j in S of (9 − w(j))) − d_L(S),
    c[1..5] = (8, 12, 18, 21, 24).

Indeed for i from two through five, deleting S from T leaves at least 28, 22, 19, 16 edges respectively by the [deletion argument](exclude41.md), which only needs triangle freedom and the thirteen-row floor. The latter follows by adjoining x. The number of removed edges is the degree sum in T minus e(S). For one row the degree in T is at most eight by positivity of its weight. The other bound uses maximum degree nine.

Try the possible neighborhoods as a multiset, allowing repetitions. Subtract their usages from all the bounds simultaneously. Each usage is nonnegative, so exceeding any bound permits immediate rejection. A graph would give such a multiset even if these tests ignore other restrictions on edges between the fours. None exists at the stated thresholds. For each positive threshold the same tests admit a multiset at one fewer four. That control tests the calculation only and gives no graph construction.

## Reproduction

Save as `check.py` and run `python3 -B check.py` with Python 3.10 or newer and assertions enabled. The printed rows should reproduce the table. For application to any sorted weight list, discard it if it contains a listed multiset and at least the indicated number of fours.

```python
from itertools import combinations
from functools import lru_cache
if not __debug__:raise SystemExit('Use Python without -O')
def subsets(V,k):return list(map(frozenset,combinations(V,k)))
@lru_cache(None)
def graphs(w):
 if not w:return [()]
 n=len(w)-1;out=[]
 for edges in graphs(w[:n]):
  available=[i for i in range(n) if len(edges[i])<4]
  tests=[]
  for j,f in enumerate([3,6,11,16],1):
   for a in subsets(range(n),j):
    deficit=f-w[n]-sum(w[i] for i in a)-sum(len(edges[i]&a) for i in a)//2
    if deficit>0:tests.append((a,deficit))
  for count in range(min(4,len(available))+1):
   for M in subsets(available,count):
    if any(edges[i]&M for i in M):continue
    if any(len(M&a)<v for a,v in tests):continue
    adj=tuple(edges[i]|{n} if i in M else edges[i] for i in range(n))+(M,)
    if any(w[i]+w[j]+int(j in adj[i])==3 and
           any(w[t]+len(adj[t]&{i,j}) not in (4,5) for t in range(n+1) if t not in (i,j))
           for i,j in combinations(range(n+1),2)):continue
    out.append(adj)
 return out

def extend(w,g,b):
 n=len(w);V=set(range(n))
 def e(s):return sum(len(g[i]&s) for i in s)//2
 def cost(s):return sum(w[i] for i in s)+e(s)
 tight=[s for s in subsets(V,4) if cost(s)==11]
 triple=[s for s in subsets(V,3) if cost(s)<=7]
 pairs=[s for s in subsets(V,2) if cost(s)==3]
 opts=[]
 for i in range(5):
  for m in subsets(V,i):
   if e(m) or any(not m&s for s in tight):continue
   if any(cost(s)+len(s&m)<7 for s in triple):continue
   if any(len(s&m)>1 for s in pairs):continue
   if any(not m&s and any(w[j]+len(g[j]&s)==4 for j in V-s-m)
          for s in triple):continue
   opts.append(m)
 if not b:return True
 if not opts:return False
 bounds=[]
 for i in range(1,6):
  for s in subsets(V,i):
   cap=min([0,8,12,18,21,24][i]+e(s),sum(9-w[j] for j in s))-sum(len(g[j]) for j in s)
   if cap>=i*b:continue
   v=[len(s&m) for m in opts]
   if min(v)*b>cap:return False
   bounds.append((cap,v))
 for s in triple:
  missed=sum(w[j]+len(g[j]&s)==4 for j in V-s)
  if cost(s)==7:bounds.append((2-missed,[int(not m&s) for m in opts]))
 def go(left,cap,start):
  if min(cap,default=0)<0:return False
  if not left:return True
  for i in range(start,len(opts)):
   new=[t-v[i] for t,(_,v) in zip(cap,bounds)]
   if go(left-1,new,i):return True
  return False
 return go(b,[t for t,row in bounds],0)

cases={'12223':7,'113333':4,'122333':8,'122233':0,'1223333':0,'222223':5,'12333333':2,'22233333':4,'133333333':5}
for low,b in cases.items():
 w=tuple(map(int,low))
 G=graphs(w)
 assert not any(extend(w,g,b) for g in G)
 if b:assert any(extend(w,g,b-1) for g in G)
 print(low,b,len(G),flush=True)
```
