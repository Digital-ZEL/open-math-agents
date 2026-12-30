"""Exact sparse halves for triangle-free networks of uniformly expanded C13 blocks."""
from verify import V,E,P,option
from regular import maps,M,perm
from stats import W
from round_half import round_half
from fractions import Fraction as F
from pathlib import Path
import json,sys
from functools import lru_cache
perms={tuple(k):pi for k,n,pi in json.loads(Path(__file__).with_name('perms.json').read_text())}
def transport(p):
    # New coordinates i denote old coordinates p[i].
    return [W.index(tuple(w[i] for i in p)) for w in W]
@lru_cache(None)
def couple(r):
    if len(r)!=13 or any(type(x)!=int or x not in M for x in r):raise ValueError('row')
    if any(sum(((r[i]>>j)&1)<<i for i in V) not in M for j in V):raise ValueError('column')
    for p in P:
        for q,m in zip(P,maps):
            key=tuple(m[r[i]] for i in p)
            if key not in perms:continue
            # Old column j becomes q[j], so old weight at j is new weight at q[j].
            a,b=transport(p),transport(q)
            pi=tuple(b[perms[key][a[k]]] for k in range(52))
            if sorted(pi)!=list(range(52)):raise ArithmeticError('not a permutation')
            return pi
    raise ValueError('unrecognized link')
def budget(t,pairs):
    if not t or any(type(x)!=int or x<1 for x in t):raise ValueError('sizes')
    adj=[set() for _ in t]
    e=0
    for i,j in pairs:
        if any(type(k)!=int or not 0<=k<len(t) for k in (i,j)) or i==j:raise ValueError('endpoint')
        if j in adj[i]:raise ValueError('duplicate')
        if adj[i]&adj[j]:raise ValueError('triangle')
        adj[i].add(j)
        adj[j].add(i)
        e+=t[i]*t[j]
    d=[sum(t[j] for j in nbrs) for nbrs in adj]
    v=max(range(len(t)),key=d.__getitem__)
    a=d[v]
    b=sum(t)-a
    m=sum(t[i]*(b-d[i]) for i in adj[v])
    root=max(range(len(t)),key=lambda i:t[i]*d[i])
    p=t[root]*d[root]
    s=sum(x*x for x in t)
    charge=52*(3*s+13*e)-287*p
    if not (0<=p<=e and m>=0 and 2*e+m<=2*a*b and s<=a*a+b*b
            and a*b*s<=(a*a+b*b)*(p+m) and s<=sum(t)**2-4*e+2*p
            and 4*charge<=701*sum(t)**2):
        raise ArithmeticError('star bound')
    return root,charge

def solve(sizes,links):
    root,charge=budget(sizes,[(i,j) for i,j,r in links])
    ids={root:tuple(range(52))}
    for i,j,r in links:
        pi=couple(tuple(r))
        if i==root:ids[j]=pi
        if j==root:ids[i]=tuple(pi.index(k) for k in range(52))
    # The remaining blocks have independent states. A doubled weight has mean one.
    fixed={}
    todo=[ids]+[{i:tuple(range(52))} for i in range(len(sizes)) if i not in ids]
    for group in todo:
        costs=[0]*52
        for i,j,r in links:
            if not ((i in group or j in group) and (i in fixed or i in group) and (j in fixed or j in group)):continue
            for k in range(52):
                x=W[group[i][k] if i in group else fixed[i]]
                y=W[group[j][k] if j in group else fixed[j]]
                costs[k]+=sizes[i]*sizes[j]*sum(x[u]*y[v] for u in V for v in V if r[u]>>v&1)
        k=costs.index(min(costs))
        fixed.update({i:states[k] for i,states in group.items()})
    y=[W[fixed[i]][a] for i,t in enumerate(sizes) for a in V for _ in range(t)]
    groups=[]
    edges=[]
    n=0
    for t in sizes:
        g=[range(n+i*t,n+(i+1)*t) for i in V]
        groups.append(g)
        n+=13*t
        edges.extend((a,b) for i,j in sorted(E) for a in g[i] for b in g[j])
    for u,v,r in links:
        edges.extend((a,b) for i in V for j in V if r[i]>>j&1 for a in groups[u][i] for b in groups[v][j])
    score=sum(y[i]*y[j] for i,j in edges)
    if sum(y)!=n or 13*score>charge:raise ArithmeticError('conditional expectation')
    return dict(vertices=n,edges=len(edges),center=root,states=[fixed[i] for i in range(len(sizes))],
                mean_upper=str(F(charge,52)),**round_half(n,edges,[F(v,2) for v in y]))
if __name__=='__main__':print(json.dumps(solve(**json.load(sys.stdin)),indent=2))
