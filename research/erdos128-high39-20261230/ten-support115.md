# Support tests at deficit ten and 115 edges

Let G be a maximal triangle-free graph of order 28 with maximum degree nine and 115 edges. Suppose every fourteen vertices span at least sixteen edges. Fix a degree-nine vertex x leaving forty edges on the eighteen rows T outside its closed neighborhood. The owners are its nine neighbors and w is the number of owners seen by each row. Write L for rows with w below four and U for the other rows. Assume Σ max(4 − w, 0) = 10.

**The 15 lists in the driver below are impossible.** This is a computer-assisted exclusion. The [light-row bound](light-nine115.md) and [weight-four test](four115.md) left 21 lists at deficit ten. The remaining lists at this deficit are 123333344444444556, 123333344444445555, 133333334444445555, 222333344444444556, 222333344444445555, 223333334444445555. Their existence is unresolved.

## Degree bound

Let p and e count edges induced by L and U respectively. Write d for degree within T. The sum of d over L is 40 + p − e. Any five light rows span at least sixteen minus their weight sum, by adjoining the owners. Thus the light graph has maximum degree at most four since five neighbors would be independent.

The following lower bounds b on e use only the light weights. The last column counts placements after the five-row test, allowing equivalent placements on each unlabeled graph to repeat.

| Light weights | b | Placements |
|---|---:|---:|
| 1233333 | 10 | 201 |
| 13333333 | 7 | 96 |
| 22222 | 16 | 1 |
| 222233 | 13 | 51 |
| 2223333 | 10 | 214 |
| 22333333 | 7 | 481 |
| 233333333 | 4 | 268 |

For each graph and placement, the light degree of each row is at most d, which in turn is at most nine minus its weight. Also, for any one through five rows the sum of d minus internal edges is at most 8, 12, 18, 21, 24 respectively by the [deletion bounds](endpoint40.md). If e < b we can lower some d values to reach sum 41 + p − b, preserving these inequalities. Indeed their lower bounds sum to 2p and p ≤ 2|L| ≤ 18 < 41 − b. The enumeration finds no vector at that target.

## Support test

Compile the C++ block of [the weight-six bound](six-bound115.md) as main. There are no weights above six here, so the extra rules for weights seven to nine do nothing. Run the commands below. The first argument lists the weights, the second is a lower bound on edges inside U (sometimes weakened to zero), and the third is the pair cost floor from [the initial reduction](start115.md). The three output counts after the weight string give the column multisets before and after the pair screen and those with a surviving support assignment. The earlier [support argument](nine115.md) applies since row counts, total incidence, residual edge count and cost floors are unchanged. No actual graph can be lost by counting all disjoint support pairs as available edges when checking lower bounds.

## Reproduction

Run this Python 3 code with assertions enabled and nauty-geng on PATH. The executable main should be in the working directory.

The driver records the weight list, edge lower bound and expected count after the pair screen. Use Python without optimization.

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

from itertools import combinations as C
def verify(s,e):
    n=len(s)
    for g in graphs(n):
        for x in C(range(n),s.count('1')):
            for y in C(sorted(set(range(n))-set(x)),s.count('2')):
                w=[1 if j in x else 2 if j in y else 3 for j in range(n)]
                caps=[9-i for i in w]
                if any(sum(w[i] for i in b)+sum(i in g[j] for i,j in C(b,2))<16 for b in C(range(n),5)):continue
                p=sum(map(len,g))//2
                bounds=[[] for i in w]
                for k,r in enumerate([8,12,18,21,24],1):
                    for b in C(range(n),k):
                        bounds[b[-1]].append((b,r+sum(i in g[j] for i,j in C(b,2))))
                def extend(v,left):
                    i=len(v)
                    if i==n:return left==0
                    hi=min([caps[i],left]+[r-sum(v[j] for j in b[:-1]) for b,r in bounds[i]])
                    return any(extend(v+[d],left-d) for d in range(max(len(g[i]),left-sum(caps[i+1:])),hi+1))
                assert not extend([],41+p-e)
                yield 1
cases={'1233333': (10, 201), '13333333': (7, 96), '22222': (16, 1), '222233': (13, 51), '2223333': (10, 214), '22333333': (7, 481), '233333333': (4, 268)}
for t,(e,n) in cases.items():
    assert sum(verify(t,e))==n
runs="""
123333344444444466 10 115257
133333334444444466 7 949
133333334444444556 7 65208
222224444444444466 16 4039
222224444444444556 16 122970
222224444444445555 16 148088
222233444444444466 13 68652
222233444444444556 13 5960978
222233444444445555 13 9011664
222333344444444466 10 39536
223333334444444466 7 853
223333334444444556 7 43315
233333333444444466 0 0
233333333444444556 0 11
233333333444445555 4 737
"""
for line in runs.strip().splitlines():
    w,e,expected=line.split()
    assert int(e)<=cases[w.split('4')[0]][0]
    row=check_output(['./main',w,e,'3'],text=True).split()
    assert len(row)==4 and row[0]==w and row[2:]==[expected,'0']
    print(*row,flush=True)
print('verified')
```
