"""Exact construction on uniform blow-ups of C13 copies linked along a forest."""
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
def solve(sizes,links):
    if not sizes or any(type(t)!=int or t<1 for t in sizes):raise ValueError('sizes')
    adj=[[] for _ in sizes]
    edges=[]
    groups=[]
    n=0
    for t in sizes:
        g=[range(n+i*t,n+(i+1)*t) for i in V]
        groups.append(g)
        n+=13*t
        edges.extend((a,b) for i,j in sorted(E) for a in g[i] for b in g[j])
    for u,v,r in links:
        if any(type(i)!=int or not 0<=i<len(sizes) for i in (u,v)) or u==v:raise ValueError('endpoint')
        pi=couple(tuple(r))
        adj[u].append((v,pi))
        adj[v].append((u,tuple(pi.index(k) for k in range(52))))
        edges.extend((a,b) for i in V for j in V if r[i]>>j&1 for a in groups[u][i] for b in groups[v][j])
    state={}
    for root in range(len(sizes)):
        if root in state:continue
        state[root]=list(range(52))
        queue=[(root,None)]
        for u,parent in queue:
            for v,pi in adj[u]:
                if v==parent:continue
                if v in state:raise ValueError('cycle')
                state[v]=[pi[k] for k in state[u]]
                queue.append((v,u))
    def assignment(k):
        return [W[state[u][k]][i] for u,t in enumerate(sizes) for i in V for _ in range(t)]
    def score(y):return sum(y[i]*y[j] for i,j in edges)
    costs=list(map(score,map(assignment,range(52))))
    if 50*sum(costs)>208*n*n:raise ArithmeticError('mean cost')
    k=costs.index(min(costs))
    y=assignment(k)
    if sum(y)!=n:raise ArithmeticError('mass')
    r=round_half(n,edges,[F(v,2) for v in y])
    return dict(vertices=n,edges=len(edges),seed=k,quarter_costs=costs,**r)
if __name__=='__main__':print(json.dumps(solve(**json.load(sys.stdin)),indent=2))
