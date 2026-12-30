"""Certify a partition into C13 blocks and an optional uniformly weighted remainder."""
from construct import weights,round_half,E,V,Q
import json,sys

def solve(block,labels,edges):
    n=len(block)
    if len(labels)!=n or any(type(i)!=int or i<0 for i in block):raise ValueError('block')
    parts={}
    for i,k in enumerate(block):
        if k==0:
            if labels[i] is not None:raise ValueError('remainder label')
        elif type(labels[i])!=int or labels[i] not in V:raise ValueError('C13 label')
        else:parts.setdefault(k,[]).append(i)
    adj=[set() for _ in block]
    cross=links=internal=0
    for i,j in edges:
        if any(type(t)!=int or not 0<=t<n for t in (i,j)) or i==j or j in adj[i]:
            raise ValueError('simple graph')
        adj[i].add(j)
        adj[j].add(i)
        a,b=block[i],block[j]
        if a==b==0:internal+=1
        elif not a or not b:links+=1
        elif a!=b:cross+=1
        elif tuple(sorted((labels[i],labels[j]))) not in E:raise ValueError('C13 edge')
    if any(adj[i]&adj[j] for i,j in edges):raise ValueError('triangle')
    # Twice the directed budget to keep all quantities integral.
    charge=2*sum(len(p)**2 for p in parts.values())+100*cross+50*links+25*internal
    if charge>2*n*n:raise ValueError('partition inconclusive')
    x=[Q(1,2)]*n
    for p in parts.values():
        w=weights([sum(labels[i]==a for i in p) for a in V])
        for i in p:x[i]=w[labels[i]]
    cost=sum((x[i]*x[j] for i,j in edges),Q(0))
    if 2*sum(x)!=n or 100*cost>charge:raise ArithmeticError('certificate failure')
    r=round_half(n,edges,x)
    S=set(r['subset'])
    swaps=[]
    while S:
        deg=[len(a&S) for a in adj]
        delta,i,j=min((deg[j]-int(j in adj[i])-deg[i],i,j)
                      for i in S for j in range(n) if j not in S)
        if delta>=0:break
        S.remove(i)
        S.add(j)
        swaps.append([i,j])
    return dict(charge=charge,limit=2*n*n,weights=list(map(str,x)),rounded=r,
                swaps=swaps,subset=sorted(S),induced_edges=sum(i in S and j in S for i,j in edges))

if __name__=='__main__':print(json.dumps(solve(**json.load(sys.stdin)),indent=2))
