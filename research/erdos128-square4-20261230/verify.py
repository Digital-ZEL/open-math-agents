"""C13 labels, edges and placement templates."""
from itertools import combinations
V=range(13)
E={(i,j) for i,j in combinations(V,2) if j-i in (1,5,8,12)}
def induced(t):return [e for e in combinations(sorted(t),2) if e in E]
A=[s for s in combinations(V,6) if len(induced(s))==2]
D=[s for s in combinations(V,4) if not induced(s)]
P=[tuple((a*i+b)%13 for i in V) for a in (1,5,8,12) for b in V]
def image(p,t):return tuple(sorted(p[i] for i in t))
def option(p):
    s=image(p,(2,5,8,9,11,12))
    j=p[6]
    return s,j,tuple(i for i in V if i not in s and i!=j)
