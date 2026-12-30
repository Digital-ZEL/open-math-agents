from forest import *
from regular import generate,mask
from stats import canonrows
from obstruction import homs
from itertools import combinations
from math import comb
from fractions import Fraction as Q
if not __debug__:raise RuntimeError('enable assertions')
assert set(homs())==set(P) and len(P)==52
assert len(set(W))==52 and all(sum(w)==13 and sum(w[i]*w[j] for i,j in E)==12 for w in W)
assert all(sum(w[i] for w in W)==52 for i in V)
assert all(tuple(p[i] for i in q) in P for p in P for q in P)
def cost(r,pi):
    assert sorted(pi)==list(range(52))
    return sum(W[k][i]*W[pi[k]][j] for i in V for j in V if r[i]>>j&1 for k in range(52))
raw=json.load(open('perms.json'))
assert len(raw)==len(perms)==8
for r,n,pi in raw:assert cost(r,pi)==n<=1556
rows=list(generate())
assert len(rows)==159 and {canonrows(r) for r in rows}==set(perms)
assert all(cost(r,couple(tuple(r)))<=1556 for r in rows)
assert Q(3)+(Q(1556,208)-6)/4==Q(701,208)<Q(169,50)
print('159 column representatives, eight ordered link types. Maximum certified cost 1556/208.')
def maps_to_H(r):
    return any(all(tuple(sorted((i,p[j]))) in E for i in V for j in V if r[i]>>j&1) for p in P)
assert sum(map(maps_to_H,perms))==1
assert not maps_to_H(next(iter(perms)))
f=[min(sum((i in t)!=(j in t) for i,j in E) for t in combinations(V,k)) for k in range(14)]
assert min(Q(f[i]+f[j]+4*abs(i-j),(i+j)*(26-i-j)) for i in range(14) for j in range(14) if 0<i+j<26)==Q(1,9)
assert Q(25,26*9)>Q(2,25)
print('Seven types outside H. Cut lower bound 1/9 on 26 vertices, 25/234 after uniform expansion.')
def verify(sizes,links):
    r=solve(sizes,links)
    labels=[(a,i) for a,t in enumerate(sizes) for i in V for _ in range(t)]
    def edge(a,i,b,j):
        if a==b:return (i,j) in E
        return any((a==u and b==v and m[i]>>j&1) or (b==u and a==v and m[j]>>i&1) for u,v,m in links)
    s=set(r['subset'])
    n=len(labels)
    assert len(s)==n//2 and s<=set(range(n))
    assert sum(edge(*labels[i],*labels[j]) for i,j in combinations(sorted(s),2))==r['induced_edges']<=n*n//50
    return r
def reject(sizes,links,why):
    try:solve(sizes,links)
    except ValueError as e:assert str(e)==why
    else:raise AssertionError('accepted invalid input')
for r in perms:verify([1,1],[(0,1,r)])
result=verify(**json.load(open('example.json')))
assert result['induced_edges']==10 and result['edges']==104
print('Example',result['vertices'],'vertices,',len(result['subset']),'selected,',result['induced_edges'],'edges')
for u,r in enumerate(perms):
    p,q=P[7+u],P[34-u]
    relabeled=tuple(perm(q,r[p[i]]) for i in V)
    assert cost(relabeled,couple(relabeled))<=1556
    verify([2,1,3,1,1],[(1,0,r),(1,2,relabeled),(3,2,r)])
r=next(iter(perms))
reject([1,1],[(0,1,[0]*13)],'row')
reject([1,1],[(0,1,[r[0]]*13)],'column')
reject([1,1,1],[(0,1,r),(1,2,r),(2,0,r)],'cycle')
reject([1,1],[(0,1,r),(1,0,r)],'cycle')
reject([0,1],[],'sizes')
print('Relabelings, unequal sizes, reverse links and disconnected blocks passed. Five invalid inputs rejected.')
