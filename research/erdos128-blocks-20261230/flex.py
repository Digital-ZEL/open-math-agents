"""Sparse-half certificates on 13 independent classes. Integer search, rational output."""
import json,sys
from fractions import Fraction as Q
from rotate import H
from round_half import round_half

def search(m,e):
    """m is a size vector. e maps unordered pairs i<j to their edge counts."""
    if len(m)!=13 or any(type(a)!=int or a<0 for a in m):
        raise ValueError('sizes')
    n=sum(m)
    mat=[[0]*13 for _ in m]
    for (i,j),k in e.items():
        if not (type(i)==type(j)==type(k)==int and 0<=i<j<13 and 0<=k<=m[i]*m[j]):
            raise ValueError('edge count')
        mat[i][j]=mat[j][i]=k
    idx=sorted((i for i,a in enumerate(m) if a),key=lambda i:-m[i])
    suffix=[0]*(len(idx)+1)
    for p in reversed(range(len(idx))):
        suffix[p]=suffix[p+1]+2*m[idx[p]]
    chosen=[]
    # Defer the partial class until a subset of full classes is fixed.
    def visit(p,need,cost,skipped):
        slack=n*n-50*cost
        if slack<0 or need>suffix[p]+skipped:return None
        if not need:
            return [Q(int(i in chosen)) for i in range(13)]
        if p==len(idx):
            for i in idx:
                if i not in chosen and need<=2*m[i]:
                    links=sum(mat[i][j] for j in chosen)
                    if 50*links*need<=slack*2*m[i]:
                        return [Q(need,2*m[i]) if i==j else Q(int(j in chosen)) for j in range(13)]
            return None
        i=idx[p]
        if need>=2*m[i]:
            extra=sum(mat[i][j] for j in chosen)
            chosen.append(i)
            result=visit(p+1,need-2*m[i],cost+extra,skipped)
            chosen.pop()
            if result is not None:return result
        return visit(p+1,need,cost,max(skipped,2*m[i]))
    return visit(0,n,0,0)

def solve(labels,edges):
    if any(type(i)!=int or not 0<=i<13 for i in labels):raise ValueError('label')
    m=[labels.count(i) for i in range(13)]
    e={}
    seen=set()
    for i,j in edges:
        if any(type(k)!=int or not 0<=k<len(labels) for k in [i,j]):raise ValueError('endpoint')
        edge=tuple(sorted((i,j)))
        pair=tuple(sorted((labels[i],labels[j])))
        if pair not in H or edge in seen:raise ValueError('incompatible edge')
        seen.add(edge)
        e[pair]=e.get(pair,0)+1
    w=search(m,e)
    if w is None:raise ValueError('inconclusive')
    return dict(weights=list(map(str,w)),cap=all(150*k<=len(labels)**2 for k in e.values()),
                **round_half(len(labels),edges,[w[i] for i in labels]))

if __name__=='__main__':print(json.dumps(solve(**json.load(sys.stdin)),indent=2))
