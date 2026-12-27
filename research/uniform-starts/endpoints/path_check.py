"""Cross-check the final hand proof on low geometries before testing high coverage."""
from obstruction53 import *
from itertools import permutations

def point(t):
    e0,e1,e2=sorted(t)
    return e0[1],e0[2],e1[2]

def verify(marks,graphs):
    m=set(map(point,marks))
    coords=list(zip(*m))
    sizes=[Counter(c) for c in coords]
    if not all(sorted(s.values())==[3,3,4,5] for s in sizes):
        raise RuntimeError('Unexpected layer populations')
    E=[next(i for i,n in s.items() if n==5) for s in sizes]
    C=[next(i for i,n in s.items() if n==4) for s in sizes]
    lows=[{i for i,n in s.items() if n==3} for s in sizes]
    def proj(i,j):return {(p[i],p[j]) for p in m}
    def joined(i,j):return (E[i],E[j]) in proj(i,j)
    x,y,z=next((i,j,k) for i,j,k in permutations(range(3))
               if joined(i,j) and joined(j,k) and not joined(i,k))
    all_small=[p for p in m if all(p[k] in lows[k] for k in range(3))]
    if len(all_small)!=2:raise RuntimeError('Count of small cells')
    ox,oz=all_small[0][x],all_small[0][z]
    if (ox,oz)!=(all_small[1][x],all_small[1][z]):raise RuntimeError('Wrong locations')
    def z_options(c):
        if (ox,c) in proj(x,y):raise RuntimeError('Wrong XY class')
        return {u for u in I if (ox,u) not in proj(x,z) and (c,u) not in proj(y,z)}
    if not z_options(C[y])==z_options(E[y])=={0}:
        raise RuntimeError('Final forced conflict did not occur')

def check(spec):
    x,y,z=map(TYPES.get,spec)
    choices=matrices(x,y,True,True), matrices(x,z,False,True), matrices(y,z)
    count=0
    for graphs in product(*choices):
        low=frozenset((axis,i,j) for axis,g in enumerate(graphs) for i,j in g)
        ts=[t for t in CELLS if t<=low]
        if len(ts)<15 or frozenset().union(*ts)!=low:continue
        for subset in combinations(ts,15):
            cnt=Counter(e for t in subset for e in t)
            if len(cnt)!=30 or max(cnt.values())>2:continue
            if not all(sum(cnt[e]==1 for e in t)==1 for t in subset):continue
            count+=1
            verify(subset,graphs)
    print(spec,count,'low arrangements passed all checks',flush=True)

for spec in ('AAC','CCA','CCC','AAD','AAG'):
    check(spec)
