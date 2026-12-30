from dense import *
from regular import generate
from stats import canonrows
from itertools import product
from pathlib import Path
from fractions import Fraction as Q
if not __debug__:raise RuntimeError('enable assertions')

def rank(A):
    # A nonzero minor modulo a prime is nonzero over the rationals.
    A=[list(row) for row in A]
    k=0
    for j in V:
        i=next((i for i in range(k,len(A)) if A[i][j]%101),None)
        if i is None:continue
        A[i],A[k]=A[k],A[i]
        for i in range(k+1,len(A)):
            A[i]=[(a*A[k][j]-b*A[i][j])%101 for a,b in zip(A[i],A[k])]
        k+=1
    return k

assert len(set(W))==52 and all(sum(w)==13 and sum(w[i]*w[j] for i,j in E)==12 for w in W)
assert len(set(P))==52 and all({tuple(sorted((p[i],p[j]))) for i,j in E}==E for p in P)
assert all(tuple(p[i] for i in q) in P for p in P for q in P)
for k in range(0,52,13):
    z=[[v-1 for v in w] for w in W[k:k+13]]
    assert rank(z)==12 and not any(map(sum,zip(*z)))
assert all(tuple(w[i] for i in p) in W for p in P for w in W)

def legal(r):
    return all(not r[a]&r[b] and all(not (x>>a&1 and x>>b&1) for x in r) for a,b in E)
def check(r):
    assert legal(r)
    pairs=tuple((i,j) for i in V for j in V if r[i]>>j&1)
    pi,d=responses(pairs)
    assert all(pi[opposite[k]]==opposite[pi[k]] for k in K)
    value=sum(W[k][i]*W[pi[k]][j] for k in K for i,j in pairs)
    assert value==52*len(pairs)-d
    return value

rows=list(generate51())
assert len(rows)==len(set(rows))==443
assert all(sum(x.bit_count() for x in r)==51 for r in rows)
assert all(canonical(tuple(sum((r[i]>>j&1)<<i for i in V) for j in V)) in rows for r in rows)
v=list(map(check,rows))
assert max(v)==1544
print('51-edge ordered types',len(v),'maximum',max(v))
full={canonrows(r) for r in generate()}
assert len(full)==8 and max(map(check,full))==1476
print('52-edge ordered types',len(full),'maximum',max(map(check,full)))
assert Q(3)+Q(19,52)+Q(141,10000)<Q(169,50)

def run(g):
    y=solve(**g)
    sel=y['selected']
    assert all(0<=a<=b for row,m in zip(sel,g['blocks']) for a,b in zip(row,m))
    assert 2*sum(map(sum,sel)) in (y['vertices'],y['vertices']-1)
    cost=sum(row[i]*row[(i+k)%13] for row in sel for i in V for k in (1,5))
    cost+=sum(sel[a][i]*sel[b][j] for a,b,r in g['links'] for i in V for j in V if r[i]>>j&1)
    assert cost==y['induced_edges']<=y['limit']
    return y
g=json.load(open('example.json'))
y=run(g)
r=g['links'][0][2]
assert legal(r) and sum(x.bit_count() for x in r)==51
for i,j in product(V,repeat=2):
    if r[i]>>j&1:continue
    a=r[:];a[i]|=1<<j
    assert not legal(a)
assert y['mean_certifies'] and Q(y['independent'])>y['limit']
print('Maximal irregular example',y['vertices'],y['induced_edges'],y['limit'])
# Exact 95% and 99.8% lower endpoints. Multiple sizes and both orientations.
def first(r,n):
    a=[0]*13
    for i,j in [(i,j) for i,j in product(V,repeat=2) if r[i]>>j&1][:n]:a[i]|=1<<j
    return a
for t,patterns in [(19,[first(r,24),[1<<i|1<<((i+2)%13) for i in V]]),
                   (499,[r,min(full),first(r,30)])]:
    blocks=[[k*(t+13*(i==j)) for i in V] for j,k in enumerate([1,3,1,2,1])]
    result=run(dict(blocks=blocks,links=[(i,(i+1)%5,patterns[i%len(patterns)]) for i in range(5)]))
    assert result['mean_certifies']
    print('Boundary minimum',t,'order',result['vertices'],'cost',result['induced_edges'],'limit',result['limit'])
for bad,reason in [([3]+[0]*12,'triangle'),([8192]+[0]*12,'mask')]:
    try:solve(g['blocks'],[(0,1,bad)])
    except ValueError as ex:assert str(ex)==reason
    else:raise AssertionError('bad link')
try:solve([[1]*13]*3,[(0,1,[1]*1+[0]*12),(1,2,[1]+[0]*12),(2,0,[1]+[0]*12)])
except ValueError as ex:assert str(ex)=='triangle'
else:raise AssertionError('three-block triangle')
print('Invalid masks and both triangle types rejected')
