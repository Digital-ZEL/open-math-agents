from itertools import product,combinations
from fractions import Fraction as Q
from flex import search,solve
from rotate import H,choose
import json
if not __debug__:raise RuntimeError('enable assertions')
assert set(H)=={tuple(sorted((i,(i+k)%13))) for i in range(13) for k in (1,5)}
for domain in [(0,1),(1,2)]:
    passed=old=cap=0
    for m in product(domain,repeat=13):
        n=sum(m)
        e={(i,j):m[i]*m[j] for i,j in H}
        cap+=int(150*max(e.values())<=n*n)
        try:choose(m)
        except ValueError as err:assert str(err)=='template inconclusive'
        else:old+=1
        w=search(m,e)
        assert w is not None,m
        assert all(0<=a<=1 for a in w) and sum(0<a<1 for a in w)<=1
        y=[a*b for a,b in zip(m,w)]
        assert 2*sum(y)==n
        assert 50*sum(y[i]*y[j] for i,j in H)<=n*n
        passed+=1
    print(domain,'product cap',cap,'rotations',old,'flex',passed,flush=True)
example=json.load(open('example.json'))
answer=solve(**example)
assert len(answer['subset'])==3 and answer['induced_edges']==0 and not answer['cap']
print(answer)
# Large adjacent classes, with only one actual edge between them.
assert solve([0]*10+[1]*10,[[0,10]])['cap']
for labels,e in [([0,1],[[0,1],[1,0]]),([0,2],[[0,1]]),([0],[[0,-1]]),([13],[])]:
    try:solve(labels,e)
    except ValueError:pass
    else:raise AssertionError
assert search([1]*13,{ij:1 for ij in combinations(range(13),2)}) is None
print('Four malformed inputs rejected. Complete graph has no feasible certificate.')
