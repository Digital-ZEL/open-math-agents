from round_half import round_half
from itertools import combinations,product
from fractions import Fraction as Q
import json
if not __debug__:raise RuntimeError('enable assertions')
case=json.load(open('example.json'))
r=round_half(**case)
assert len(r['subset'])==5 and r['induced_edges']==2 and r['moves']
print('Doubled cycle',r)
cycle=[(i,(i+1)%5) for i in range(5)]
r=round_half(5,cycle,[1,0,1,'1/2',0])
assert r['initial_cost']=='1/2' and r['subset']==[0,2]
print('Odd cycle',r)
for edges,w,msg in [(cycle,['1/2']*5,'cost'),(cycle,[0]*5,'mass'),(cycle,[2]*5,'box'),(cycle+[(1,0)],[1]*5,'not a simple graph')]:
    try:round_half(5,edges,w)
    except ValueError as exc:assert str(exc)==msg
    else:raise AssertionError(msg)
    print('Rejected',msg)
tested=ok=moves=0
for n in range(5):
    E=list(combinations(range(n),2))
    for mask in range(1<<len(E)):
        edges=[e for i,e in enumerate(E) if mask>>i&1]
        for w in product(range(3),repeat=n):
            tested+=1
            valid=sum(w)>=n and 50*sum(w[i]*w[j] for i,j in edges)<=4*n*n
            try:r=round_half(n,edges,[Q(t,2) for t in w])
            except ValueError:
                assert not valid
                continue
            S=set(r['subset'])
            assert valid and len(S)>=n//2 and 50*sum({i,j}<=S for i,j in edges)<=n*n
            ok+=1
            moves+=bool(r['moves'])
print('Cases, valid, moved',tested,ok,moves)
