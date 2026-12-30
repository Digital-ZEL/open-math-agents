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
    nbr=[set() for i in range(26)]
    for i,j in edges:
        if nbr[i]&nbr[j]:raise ValueError('triangle')
        nbr[i].add(j)
        nbr[j].add(i)
    cap=blocks[0]+blocks[1]
    n=sum(cap)
    t=min(cap)
    selected=core(rows)
    x=[F(v-t,2)+t*(i in selected) for i,v in enumerate(cap)]
    def cost():return sum(x[i]*x[j] for i,j in edges)
    start=cost()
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
    final=cost()
    if final>start or sum(x)!=n//2 or any(v.denominator!=1 or not 0<=v<=cap[i] for i,v in enumerate(x)):
        raise ArithmeticError('rounding')
    if 50*final>n*n:raise ValueError('inconclusive')
    return dict(vertices=n,core=selected,initial=str(start),balanced=150*26*t>=149*n,
                selected=[list(map(int,x[:13])),list(map(int,x[13:]))],
                induced_edges=int(final),limit=n*n//50)

if __name__=='__main__':print(json.dumps(solve(**json.load(sys.stdin)),indent=2))
