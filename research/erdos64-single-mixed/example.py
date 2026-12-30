"""An 88-vertex mixed cubic graph."""
from itertools import combinations
from graph import P,D,H,ports,graph
types={i:P if i<8 else D if i in (8,11) else H for i in range(12)}
# Reserve links before assigning the remaining ports.
links=[((0,0),(1,0)),((1,3),(10,6)),((10,1),(9,6)),((9,1),(8,6)),((8,1),(0,3))]
remaining={i:set(ports[t]) for i,t in types.items()}
for pair in links:
    for i,x in pair:remaining[i].remove(x)
missing={(1,2),(3,4),(0,2),(1,3),(4,5),(6,7)}
edges=sorted(set(combinations(range(8),2))-missing-{(0,1)})
for a,b in edges+[(1,8),(2,11),(3,8),(4,11),(2,8),(3,9),(4,10),(5,11),(6,11),(7,11)]:
    links.append(((a,remaining[a].pop()),(b,remaining[b].pop())))
assert all(not v for v in remaining.values())
assert len({tuple(sorted((a,b))) for (a,x),(b,y) in links})==len(links)
# Replace cell 8 by a nine-cycle with two chords and the same number of ports.
from graph import chords
def vertex(i,x):
    if i==0:return (i,[1,2,3,5,6,7,8][x])
    return (i,dict(zip(ports[D],[1,3,5,7,8]))[x]) if i==8 else (i,x)
g={}
def join(u,v):
    g.setdefault(u,set()).add(v)
    g.setdefault(v,set()).add(u)
for i,t in types.items():
    n=9 if i in (0,8) else 7
    for x in range(n):join((i,x),(i,(x+1)%n))
    for a,b in ([(0,4),(2,6)] if i==8 else [(0,4)] if i==0 else chords[t]):join((i,a),(i,b))
for u,v in links:join(vertex(*u),vertex(*v))
assert len(g)==88 and all(len(nb)==3 for nb in g.values())
def cycle(path,n):
    if len(path)==n:
        return path if path[0] in g[path[-1]] else None
    for x in sorted(g[path[-1]]-set(path)):
        c=cycle(path+[x],n)
        if c:return c
for n in (4,8,16,32,64):
    found=next((p for v in g if (p:=cycle([v],n))),None)
    if found:break
assert found
print('Mixed example',found)
