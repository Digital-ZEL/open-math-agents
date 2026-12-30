"""Check the sparse dual and independently rescore the dense exceptions."""
from stats import W
from verify import V,E,P,image,induced,combinations
from fractions import Fraction as F
from collections import Counter
from adaptive import solve
from certificate import certificate, saving, radius_squared
import json

if not __debug__:raise RuntimeError("enable assertions")
Z=[tuple(v-1 for v in w) for w in W]
assert len(set(Z))==52
for w,z in zip(W,Z):
    assert sum(z)==0 and tuple(-v for v in z) in Z
    assert sum(w[i]*w[j] for i,j in E)==12
for p in P:
    assert {tuple(z[i] for i in p) for z in Z}==set(Z)
assert all(induced(s) for s in combinations(V,5))

def dual():
    row=[76,-32,5,5,8,-32,8,8,-32,8,5,5,-32]
    B=[[row[(i-j)%13] for j in V] for i in V]
    assert sum(row)==0
    assert all(B[p[i]][p[j]]==B[i][j]==B[j][i] for p in P for i in V for j in V)
    weights,x=json.load(open('dual.json'))
    signs=sorted({min(image(p,s) for p in P) for n in range(1,7) for s in combinations(V,n)})
    assert len(signs)==len(weights)==98
    for s,w in zip(signs,weights):
        coeff={int(i):F(a) for i,a in w.items()}
        assert min(coeff.values())>=0 and sum(coeff.values())<=312
        for j in V:
            assert sum(a*Z[i][j] for i,a in coeff.items())==2*sum(B[j][k] for k in s)
    reps=sorted({min(image(p,s) for p in P) for n in range(5) for s in combinations(V,n) if not induced(s)})
    def flag(s,i):return min((image(p,s),p[i]) for p in P)
    flags=sorted({flag(s,i) for s in reps for i in V})
    assert len(flags)==50 and len(reps)==8 and len(x)==520
    assert all(type(v)==int for v in x)
    a,b=x[:50],x[50:100]
    scale=10**6
    assert max(map(abs,x[100:-4]))<=scale
    a0,a1,b0,b1=x[-4:]
    for h,s in enumerate(reps):
        ids=[flags.index(flag(s,i)) for i in V]
        assert sum(a[i] for i in ids)>=a1*len(s)-a0
        assert sum(b[i] for i in ids)>=b1*len(s)-b0
        for i in V:
            orbit=[k for k in V if ids[k]==ids[i]]
            u=sum(x[100+52*h+t]*sum(z[k] for k in orbit) for t,z in enumerate(Z))
            for l,(r,j) in enumerate(flags):
                if (i in s)==(j in r):
                    assert (a[ids[i]]+b[l])*len(orbit)<=u*sum(B[j][k] for k in r)
    for n in (0,47):
        corr=F((a1+b1)*n-13*(a0+b0),312*scale*52)
        expected={0:-F(12721023377,1248000000),47:F(19231165803,2704000000)}
        assert corr==expected[n]
        print('lower bound for mean correlation',n,corr)
    assert F(52*52-1564,208)==F(285,52)
    assert F(7,175)+F(9,16*175**2)<F(401,10000)
    assert F(117,16*175**2)<F(1,4000)
    assert saving(F(1))>=F(298,100)
    assert radius_squared(5)<=13-4*F(4846,10000)
    print('savings',*(saving(F(i,5)) for i in (1,2,5)))

def dense():
    for n,total,top in zip(range(48,53),(38294005,1261373,29824,443,8),(1556,1564,1564,1544,1476)):
        lines=open(f'freq{n}.txt').read().splitlines()
        hist={int(k):int(v) for k,v in (line.split() for line in lines[1:-1])}
        assert lines[-1]==f'total {total}' and sum(hist.values())==total and max(hist)==top
        seen=set()
        count=Counter()
        for line in open(f'high{n}.txt'):
            score,peak,*r=map(int,line.split())
            assert len(r)==13 and all(0<=v<8192 for v in r) and tuple(r) not in seen
            seen.add(tuple(r))
            edges=[(i,j) for i in V for j in V if r[i]>>j&1]
            assert len(edges)==n
            for k in V:
                assert not induced([j for i,j in edges if i==k])
                assert not induced([i for i,j in edges if j==k])
            c=[max(abs(sum(z[i]*y[j] for i,j in edges)) for y in Z) for z in Z]
            assert score==52*n-sum(c) and peak==max(c)>=31 and n<=50
            count[score]+=1
        assert count=={k:v for k,v in hist.items() if k>1546}
        print(n,total,top,len(seen),sum(v for k,v in count.items() if k>1552))
dual()
dense()

def witness(m,links):
    result=solve(m,links)
    sel=result['selected']
    n=sum(map(sum,m))
    assert sum(map(sum,sel))==n//2
    assert all(0<=v<=cap for a,b in zip(sel,m) for v,cap in zip(a,b))
    cost=sum(a[i]*a[j] for a in sel for i,j in E)
    cost+=sum(sel[u][i]*sel[v][j] for u,v,r in links for i in V for j in V if r[i]>>j&1)
    assert cost==result['induced_edges'] and 50*cost<=n*n and result['mean_certifies']
    return cost

example=json.load(open('example.json'))
m=example['blocks']
links=example['links']
print('five blocks',witness(m,links))
for n in range(34,48):
    rows=[0]*13
    for i,j in [(i,j) for i in V for j in V if links[0][2][i]>>j&1][:n]:
        rows[i]|=1<<j
    assert sum(x.bit_count() for x in rows)==n
    print('link size',n,witness(m,[(i,j,rows) for i,j,_ in links]))
for r in ([3]+[0]*12,[8192]+[0]*12):
    try:solve(m,[(0,1,r)])
    except ValueError as exc:assert str(exc) in ('triangle','mask')
    else:raise AssertionError

assert certificate(m)['status']=='mass test passed'
def scaled(parts):
    return [[v*size for v in m[0]] for size in parts]
for shares in ([100]+[9]*10+[5]*2,[21]*4+[1]*16,[20]*5,[25]+[15]*5):
    blocks=scaled(shares)
    result=certificate(blocks)
    print(shares,result)
    assert result['status']=='mass test passed'
    print('star witness',witness(blocks,[(0,i,links[0][2]) for i in range(1,len(blocks))]))
assert certificate(scaled([1,1]))['status']=='inconclusive'
try:certificate([[173]+[175]*12])
except ValueError:pass
else:raise AssertionError
