"""Construct a sparse half for an expansion of two linked 13-label blocks."""
from itertools import combinations
from fractions import Fraction as F
from functools import lru_cache
import json,sys

V=range(13)
H=[(i,j) for i,j in combinations(V,2) if j-i in (1,5,8,12)]
@lru_cache(None)
def choices(k):
    return sorted((sum(i in s and j in s for i,j in H),s,sum(1<<i for i in s))
                  for s in combinations(V,k))

def core(rows):
    for k in sorted(range(14),key=lambda k:abs(13-2*k)):
        for a,s,_ in choices(k):
            if a+choices(13-k)[0][0]>13:break
            for b,t,m in choices(13-k):
                if a+b>13:break
                if a+b+sum((rows[i]&m).bit_count() for i in s)<=13:
                    return s+tuple(13+i for i in t)
    raise ArithmeticError('no sparse core')

def solve(blocks,rows):
    if len(blocks)!=2 or any(len(m)!=13 or any(type(v)!=int or v<=0 for v in m) for m in blocks):
        raise ValueError('groups')
    if len(rows)!=13 or any(type(v)!=int or not 0<=v<8192 for v in rows):
        raise ValueError('mask')
    edges=H+[(13+i,13+j) for i,j in H]+[(i,13+j) for i in V for j in V if rows[i]>>j&1]
    legal(rows)
    return expand(blocks[0]+blocks[1],edges,core(rows))

def legal(rows):
    if any(rows[i]&rows[j] for i,j in H) or any(
            (v>>i)&(v>>j)&1 for v in rows for i,j in H):
        raise ValueError('triangle')

def expand(cap,edges,selected):
    """Use any supplied sparse 13-set on a triangle-free graph of maximum degree eight of order 26."""
    if len(cap)!=26 or any(type(v)!=int or v<=0 for v in cap):
        raise ValueError('groups')
    edges=list(edges)
    selected=list(selected)
    S=set(selected)
    if len(selected)!=13 or len(S)!=13 or any(type(v)!=int or v not in range(26) for v in selected):
        raise ValueError('core')
    nbr=[set() for i in range(26)]
    for i,j in edges:
        if any(type(v)!=int or not 0<=v<26 for v in (i,j)) or i==j or j in nbr[i]:
            raise ValueError('edge')
        if nbr[i]&nbr[j]:raise ValueError('triangle')
        nbr[i].add(j)
        nbr[j].add(i)
    if max(map(len,nbr))>8:raise ValueError('degree')
    n=sum(cap)
    t=min(cap)
    need=F(n,2)-13*t
    outside=set(range(26))-S
    def cost(y):return sum(y[i]*y[j] for i,j in edges)
    e=sum(i in S and j in S for i,j in edges)
    if e>13:raise ValueError('core edges')
    d,v=min((len(nbr[i]&S),i) for i in outside)
    trials=[]
    if need<=cap[v]:
        y=[F(t*(i in S)) for i in range(26)]
        y[v]+=need
        trials.append((cost(y),'single',y))
    for A,tag in [(S,'given'),(outside,'complement')]:
        y=[F(z-t,2)+t*(i in A) for i,z in enumerate(cap)]
        trials.append((cost(y),tag,y))
    start,method,x=min(trials)
    case='sparse' if e<=12 else ('cheap' if d<=5 else 'paired')
    if sum(x)!=F(n,2) or any(not 0<=v<=w for v,w in zip(x,cap)):raise ArithmeticError('mass')
    # Transfer between two fractional groups until one count becomes integral.
    pending=[i for i,v in enumerate(x) if v.denominator!=1]
    while len(pending)>1:
        i,j=pending.pop(),pending.pop()
        if sum(x[k] for k in nbr[i])>sum(x[k] for k in nbr[j]):i,j=j,i
        move=min(1-x[i]%1,x[j]%1)
        x[i]+=move
        x[j]-=move
        pending.extend(k for k in (i,j) if x[k].denominator!=1)
    if pending:x[pending[0]]=F(int(x[pending[0]]))
    final=cost(x)
    if final>start or sum(x)!=n//2 or any(v.denominator!=1 or not 0<=v<=cap[i] for i,v in enumerate(x)):
        raise ArithmeticError('rounding')
    if 74*26*t>=73*n and 50*start>n*n:raise ArithmeticError('budget')
    if 50*final>n*n:raise ValueError('inconclusive')
    return dict(vertices=n,core=selected,initial=str(start),case=case,method=method,balanced=74*26*t>=73*n,
                selected=[list(map(int,x[:13])),list(map(int,x[13:]))],
                induced_edges=int(final),limit=n*n//50)

if __name__=='__main__':print(json.dumps(solve(**json.load(sys.stdin)),indent=2))
