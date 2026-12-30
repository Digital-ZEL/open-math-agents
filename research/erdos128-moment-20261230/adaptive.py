"""Sparse-half certificate on a graph of 13-label blocks. All costs use exact integers."""
from verify import V, E
from stats import W
from fractions import Fraction
from functools import lru_cache
import json,sys

K=range(52)
opposite=[W.index(tuple(2-x for x in w)) for w in W]
@lru_cache(maxsize=256)
def responses(edges):
    # One orientation per complementary pair. The other must be its complement.
    pi=[None]*52
    d=0
    sums=[[sum(b[j]-1 for u,j in edges if u==i) for i in V] for b in W]
    for k,a in enumerate(W):
        if pi[k] is not None:continue
        v,l=min((sum((a[i]-1)*b[i] for i in V),j) for j,b in enumerate(sums))
        pi[k]=l
        pi[opposite[k]]=opposite[l]
        d-=2*v
    return tuple(pi),d

def solve(blocks,links):
    if not blocks or any(len(m)!=13 or any(type(x)!=int or x<0 for x in m) or not sum(m) for m in blocks):
        raise ValueError('blocks')
    I=range(len(blocks))
    t=[min(m) for m in blocks]
    n=sum(map(sum,blocks))
    states=[[[x+t[i]*(w[j]-1) for j,x in enumerate(m)] for w in W] for i,m in enumerate(blocks)]
    edges=[(13*i+a,13*i+b) for i in I for a,b in sorted(E)]
    adj=[set() for i in I]
    data=[]
    # Expected cost times 208 = 52 states times doubled weights squared.
    local=[[sum(y[a]*y[b] for a,b in E) for y in block] for block in states]
    base=sum(map(sum,local))
    for i,j,r in links:
        if any(type(a)!=int or a not in I for a in (i,j)) or i==j:raise ValueError('endpoint')
        if j in adj[i]:raise ValueError('duplicate')
        if len(r)!=13 or any(type(x)!=int or not 0<=x<8192 for x in r):raise ValueError('mask')
        adj[i].add(j)
        adj[j].add(i)
        pairs=tuple((a,b) for a in V for b in V if r[a]>>b&1)
        edges.extend((13*i+a,13*j+b) for a,b in pairs)
        base+=52*sum(blocks[i][a]*blocks[j][b] for a,b in pairs)
        data.append((i,j,pairs))
    nbr=[set() for _ in range(13*len(blocks))]
    for a,b in edges:
        if nbr[a]&nbr[b]:raise ValueError('triangle')
        nbr[a].add(b)
        nbr[b].add(a)
    gain=[[0]*52 for _ in I]
    maps=[{} for _ in I]
    for i,j,pairs in data:
        for u,v,r in [(i,j,pairs),(j,i,tuple((b,a) for a,b in pairs))]:
            maps[u][v],d=responses(r)
            for k,l in enumerate(maps[u][v]):
                gain[u][k]-=t[u]*t[v]*sum((W[k][a]-1)*(W[l][b]-1) for a,b in r)
    allowed=[i for i in I if all(not adj[a]&adj[i] for a in adj[i])]
    best,root,seed=max(((gain[i][k],i,k) for i in allowed for k in K),default=(0,None,None))
    coupled={}
    if root is not None:
        pair=(seed,opposite[seed])*26
        coupled[root]=pair
        for v,pi in maps[root].items():
            coupled[v]=tuple(pi[k] for k in pair)
    expected=base-52*best
    # Minimize conditional expectation, retaining edges to unfixed neighbors.
    fixed={}
    for group in ([coupled] if coupled else [])+[{i:tuple(K)} for i in I if i not in coupled]:
        def y(i,k):
            if i in group:return states[i][group[i][k]]
            if i in fixed:return states[i][fixed[i]]
            return blocks[i]
        costs=[sum(local[i][p[k]] for i,p in group.items()) for k in K]
        for i,j,pairs in data:
            if i not in group and j not in group:continue
            for k in K:
                a,b=y(i,k),y(j,k)
                costs[k]+=sum(a[u]*b[v] for u,v in pairs)
        k=costs.index(min(costs))
        fixed.update({i:p[k] for i,p in group.items()})
    z=[a for i in I for a in states[i][fixed[i]]]
    def cost():return sum(z[a]*z[b] for a,b in edges)
    initial=cost()
    if sum(z)!=n or 52*initial>expected:raise ArithmeticError('conditional expectation')
    odd=[a for a,x in enumerate(z) if x%2]
    while len(odd)>=2:
        a,b=odd.pop(),odd.pop()
        if sum(z[i] for i in nbr[a])>sum(z[i] for i in nbr[b]):a,b=b,a
        z[a]+=1
        z[b]-=1
    if odd:z[odd.pop()]-=1
    selected=[x//2 for x in z]
    if sum(selected)!=n//2 or cost()>initial or any(not 0<=x<=m for x,m in zip(selected,sum(blocks,[]))):
        raise ArithmeticError('rounding')
    if 50*(cost()//4)>n*n:raise ValueError('inconclusive')
    return dict(vertices=n,center=root,independent=str(Fraction(base,208)),mean=str(Fraction(expected,208)),
                mean_certifies=50*expected<=208*n*n,states=[fixed[i] for i in I],
                selected=[selected[13*i:13*i+13] for i in I],induced_edges=cost()//4,limit=n*n//50)
if __name__=='__main__':print(json.dumps(solve(**json.load(sys.stdin)),indent=2))
