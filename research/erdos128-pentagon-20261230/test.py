from pentagon import solve,weights
from itertools import combinations
from math import comb
import json
if not __debug__:raise RuntimeError('enable assertions')
total=sharp=rounded=0
for bars in combinations(range(24),5):
    m=[y-x-1 for x,y in zip((-1,)+bars,bars)]
    n=sum(m)
    w=weights(m)
    assert all(0<=t<=1 for t in w)
    x=[a*b for a,b in zip(m,w)]
    cost=sum(x[i]*x[i-1] for i in range(5))
    assert 2*sum(x)>=n and 50*cost<=n*n
    total+=1
    if n and 50*cost==n*n:
        sharp+=1
        assert len(set(m))==1
    if n<=10:
        labels=[i for i,a in enumerate(m) for _ in range(a)]
        edges=[(i,j) for i,j in combinations(range(n),2) if abs(labels[i]-labels[j]) in (1,4)]
        for e in [edges,edges[::2]]:
            ans=solve(labels,e)
            s=set(ans['subset'])
            assert len(s)>=n//2 and s<=set(range(n))
            assert sum({i,j}<=s for i,j in e)==ans['induced_edges']<=n*n//50
            rounded+=1
assert total==comb(24,5) and rounded==2*comb(15,5)
print(total,'size vectors through order 19,',sharp,'nonempty tight fractional cases,',rounded,'graph checks')
for labels,e in [([0,2],[(0,1)]),([5],[]),([0,1],[(0,1),(1,0)]),([0],[(0,-1)])]:
    try:solve(labels,e)
    except ValueError:pass
    else:raise AssertionError
print('Four invalid controls rejected')
r=solve(**json.load(open('example.json')))
assert len(r['subset'])==5 and r['induced_edges']==2
print(r)
