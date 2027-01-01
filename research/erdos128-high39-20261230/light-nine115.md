# At most nine light rows at 115 edges

Suppose G is maximal triangle-free on 28 vertices with 115 edges, maximum degree nine and at least sixteen edges on every fourteen vertices. At a degree-nine vertex x let the nine neighbors be owners and the other eighteen vertices be rows T. Use the [residual reduction](profile.md) that every degree-nine vertex leaves forty edges outside its closed neighborhood. Write w for a row's number of adjacent owners, d for its degree in T, L for rows with w below four and U for the other rows.

**Then |L| ≤ 9.** This computer-assisted bound leaves the 115-edge case open. Of the 52 lists after the [initial enumeration](start115.md), [weight bound](six-bound115.md) and [deficit-nine exclusion](exclude-nine115.md), it removes four. All four also survive the separate [weight-four test](four115.md), so combining these results leaves 28 of 32 lists. To recover these four, take the retained lists in start115.md, keep deficit ten or eleven and maximum weight at most six, and select those with at least ten weights below four.

## Ten light rows

Use the support checker in [the weight bound](six-bound115.md). Its extra rules for weights above six are inactive here. The first argument lists the weights, the second bounds edges inside U from below, and the third is the pair cost floor. Compile the C++ block there as main and run

    ./main 333333333344444466 0 3
    ./main 233333333344444566 0 3
    ./main 233333333344455555 4 3

The numbers of column multisets before the pair test, after it and surviving the full check are respectively (1,0,0), (8,0,0) and (1255,1254,0).

Here is why the third run may require four edges. Write p and e for edges in L and U respectively. The sum of d on L is 40 + p − e. Every five light rows span at least one edge, and at least two if they contain the two, by adjoining the owners. Thus the triangle-free graph on L has maximum degree at most four, since each neighborhood is independent.

Generate these light graphs, trying each possible position for the two. For each light row require its degree in L ≤ d ≤ 9 − w. For subsets of L of sizes one through five, the sum of d less the internal edge count is at most 8, 12, 18, 21, 24 respectively by the [deletion bounds](endpoint40.md). If e ≤ 3 we can reduce the d values to total 37 + p without violating any of these inequalities, since their lower bounds sum to 2p and p ≤ 20. No such vector exists.

## Eleven light rows

The list consists of eleven threes, two fours and five fives. Each owner column is independent and has size at most eight. Apply the [independent set floors](start115.md) to the cheapest entries in each column. Requiring each weight class to supply its total incidence leaves just one multiset of columns, recorded here by counts of threes, fours and fives.

| Multiplicity | Threes | Fours | Fives |
|---:|---:|---:|---:|
| 4 | 4 | 0 | 4 |
| 3 | 3 | 2 | 3 |
| 2 | 4 | 1 | 0 |

The two fours share an owner. Each five must occur in at least one column of the second type, sharing an owner with both fours. Two fives share an owner since there are only nine owners. Hence U is independent. The same degree enumeration now has target 40 + p and gives only p = 15 with every light d equal to five.

Take a column of the first type. Its owner has degree nine. Its neighbors are independent, and their degree sum is 115 − 40 = 75 by the residual reduction at that owner. Subtract nine for x and four times eight for the light rows. The four fives have total degree 34, hence total d equal to fourteen. As d ≤ 4 on fives, at least two have d = 4.

Delete those two and the four light rows from T. They are independent, so this leaves 40 − 2·4 − 4·5 = 12 edges. Adding x and the column owner back to these twelve remaining rows adds just three edges, one to x and two to the remaining fives in the column. This contradicts the sixteen-edge requirement.

## Degree and column check

Run the following with Python 3, assertions enabled and nauty-geng on PATH. It tries every placement on one representative per graph, allowing equivalent placements to repeat. The two graph counts include those repetitions.

```python
from itertools import combinations
from subprocess import check_output
def graphs(n):
    raw=check_output(['nauty-geng','-q','-t','-D4',str(n)])
    for row in raw.splitlines():
        assert row[0]==63+n
        a=[set() for _ in range(n)]
        for j in range(n):
            for i in range(j):
                r=j*(j-1)//2+i
                if (row[1+r//6]-63)>>(5-r%6)&1:
                    a[i].add(j)
                    a[j].add(i)
        yield a

def degrees(a):
    n=len(a)
    p=sum(map(len,a))//2
    bounds=[[] for _ in a]
    for k,r in enumerate([8,12,18,21,24],1):
        for b in combinations(range(n),k):
            e=sum(j in a[i] for i,j in combinations(b,2))
            bounds[b[-1]].append((b,r+e))
    def extend(t,left):
        i=len(t)
        if i==n:
            if left==0:yield (p,t)
            return
        for d in range(max(len(a[i]),left-6*(n-i-1)),min(7 if n==10 and i==0 else 6,left)+1):
            v=t+[d]
            if all(sum(v[j] for j in b)<=r for b,r in bounds[i]):
                yield from extend(v,left-d)
    yield from extend([],(37 if n==10 else 40)+p)

def placements(n):
    for a in graphs(n):
        single=set(range(n))
        for b in combinations(range(n),5):
            e=sum(j in a[i] for i,j in combinations(b,2))
            if e==0:break
            if e==1 and n==10:single.difference_update(b)
        else:
            if n==11:yield a
            else:
                for i in single:
                    order=[i]+[j for j in range(n) if j!=i]
                    yield [{order.index(j) for j in a[k]} for k in order]
for n,count,expected in [(10,62,[]),(11,105,[(15,[5]*11)])]:
    rows=list(placements(n))
    assert len(rows)==count
    results=[z for a in rows for z in degrees(a)]
    print(n,len(rows),results,flush=True)
    assert results==expected
from itertools import product
def types(w):
 v=sorted(set(w));req=tuple(i*w.count(i) for i in v)
 opts=[]
 for c in product(*(range(min(w.count(i),8)+1) for i in v)):
  if sum(c)>8:continue
  a=[i for i,n in zip(v,c) for _ in range(n)]
  if any(len(a)>=j and sum(a[:j])<r for j,r in [(2,4),(3,6),(4,11),(5,16),(6,22),(7,26),(8,30)]):continue
  opts.append(c)
 opts.sort(key=sum,reverse=True)
 def go(r,start,k):
  if k==0:
   if not any(r):yield ()
   return
  for j in range(start,len(opts)):
   c=opts[j]
   if k*sum(c)<sum(r):break
   if any(i<h or i-h>(k-1)*w.count(z) for i,h,z in zip(r,c,v)):continue
   for a in go(tuple(i-h for i,h in zip(r,c)),j,k-1):yield (c,)+a
 return go(req,0,9)
from collections import Counter
assert [Counter(t) for t in types([3]*11+[4]*2+[5]*5)]==[
    Counter({(4,0,4):4,(3,2,3):3,(4,1,0):2})]
print("verified")
```
