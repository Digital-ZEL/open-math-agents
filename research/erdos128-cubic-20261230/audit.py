from construct import *
from identity import W,R,verify
from itertools import combinations
from random import Random
if not __debug__:raise RuntimeError
assert verify()==455
def witness(m):
    n=sum(m)
    w=weights(m)
    z=[a*t for a,t in zip(m,w)]
    assert all(0<=t<=1 for t in w) and 2*sum(z)==n
    assert 50*155766*sum(z[i]*z[k] for i,k in combinations(V,2) if k-i in (1,5,8,12))<=147550*n*n
    surplus=remainder=total=0
    for p in P:
        x=[m[i] for i in p]
        L=x+[n-2*sum(x[i] for i in s) for s in A]
        u=sum(L[i]*a for i,a in W.items())
        total+=u
        surplus+=u*(n*n-50*(x[8]*x[9]+x[11]*x[12])-25*L[13+A.index(S)]*(x[5]+x[11]))
        remainder+=sum(a*L[i]*L[j]*L[k] for (i,j,k),a in R.items())
    assert total==4*155766*n and surplus==52*632*n**3+remainder and remainder>=0
rng=Random(128)
witness([0]*13)
witness([1]*13)
witness([0]*1+[1]*12)
witness([2]+[1]*12)
for _ in range(100):
    # Add a common offset to meet all inequalities, with some equality cases.
    y=[rng.randrange(100) for _ in V]
    b=max(0,max(2*sum(y[i] for i in s)-sum(y) for s in A))
    witness([Q(a+b,17) for a in y])
print('104 exact vectors including empty, uniform and boundary cases')
m=[4,3,2]+[3]*10
assert max(150*m[i]*m[j] for i,j in H)>sum(m)**2
data=json.load(open('example.json'))
assert [data['labels'].count(i) for i in V]==m
assert data['edges']==[[i,j] for i,j in combinations(range(sum(m)),2) if abs(data['labels'][i]-data['labels'][j]) in (1,5,8,12)]
for edges in [data['edges'],data['edges'][::2]]:
    a=solve(data['labels'],edges)
    s=set(a['subset'])
    assert len(s)>=sum(m)//2 and sum({i,j}<=s for i,j in edges)==a['induced_edges']<=sum(m)**2//50
    print('order',sum(m),'edges',len(edges),'selected',len(s),'induced',a['induced_edges'])
for m in [[3]+[1]*12,[-1]+[1]*12,[1]*12]:
    try:weights(m)
    except ValueError:pass
    else:raise AssertionError
print('Rejected one outside case and two malformed inputs')
# Independent polarization test. A homogeneous cubic vanishes identically
# if all third differences on coordinate triples vanish.
from itertools import combinations_with_replacement
from functools import lru_cache
@lru_cache(None)
def residual(t):
    n=len(t)
    result=-52*632*n**3
    for a in (1,5,8,12):
        for b in V:
            x=[t.count((a*i+b)%13) for i in V]
            g=x+[n-2*sum(x[i] for i in s) for s in A]
            twice=2*(x[8]*x[9]+x[11]*x[12])+(n-2*sum(x[i] for i in [2,5,8,9,11,12]))*(x[5]+x[11])
            result+=sum(k*g[i] for i,k in W.items())*(n*n-25*twice)
            result-=sum(k*g[r]*g[s]*g[v] for (r,s,v),k in R.items())
    return result
for t in combinations_with_replacement(V,3):
    assert sum((-1)**(3-d)*residual(u) for d in range(4) for u in combinations(t,d))==0
print('455 third differences vanished')
