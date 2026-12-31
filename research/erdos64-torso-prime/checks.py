"""Synthetic two-terminal pieces on K4. No external graph library."""
from itertools import combinations, product
from math import gcd
from fractions import Fraction
E=list(combinations(range(4),2))
def graph(edges):
    g={}
    for a,b in edges:
        g.setdefault(a,set()).add(b)
        g.setdefault(b,set()).add(a)
    return g
def boundary(g,S):
    return set().union(*(g[x] for x in S))-S
def sides(g):
    V=set(g)
    for j in range(1,len(V)//2+1):
        for t in combinations(V,j):
            yield set(t),boundary(g,set(t))
def parameter(g):
    return max(Fraction(len(s),len(b)) for s,b in sides(g))
def build(types):
    edges=[]
    for i,((a,b),t) in enumerate(zip(E,types)):
        u=4+2*i
        v=u+1
        if t in (0,2):edges.append((a,b))
        if t in (1,2,3):edges.extend([(a,u),(u,b)])
        if t==3:edges.extend([(a,v),(v,b),(u,v)])
        if t==4:edges.extend([(a,u),(u,v),(v,b)])
    return graph(edges)
def routes(g,a,b):
    def walk(p):
        if p[-1]==b:
            yield p
            return
        for v in g[p[-1]]-set(p):
            if v>=4 or v==b:yield from walk(p+[v])
    return list(walk([a]))
def check(types):
    g=build(types)
    small=[s for s,b in sides(g) if len(b)==2 and len(s)<=len(g)//4]
    blocks=[s for s in small if not any(s<t for t in small)]
    assert set(g)-set().union(*blocks)==set(range(4))
    assert all(not (s&t or s&boundary(g,t)) for s,t in combinations(blocks,2))
    k=max(1,parameter(g).__ceil__())
    paths=[routes(g,*e) for e in E]
    for t,ps in zip(types,paths):
        assert {len(p)-1 for p in ps}==({1},{2},{1,2},{2,3},{3})[t]
    total=0
    for choice in product(*paths):
        H=graph([e for p in choice for e in zip(p,p[1:])])
        assert parameter(H) <= (k+1)*(2*k+2)+1
        total+=1
    return total
# Two arbitrary decorated edges, four single subdivisions keep n >= 8.
cases=[(i,j,1,1,1,1) for i,j in product(range(5),repeat=2)]
print('graphs, choices',len(cases),sum(check(t) for t in cases))
g=build([4]*6)
assert gcd(*(len(p)-1 for e in E for p in routes(g,*e)))==3
assert all(2**j%3 for j in range(20))
print('uniform length three control passed')
