"""A partition excluded by the five-cell condition of PR 77."""
from itertools import combinations
from graph import P,H,ports,graph
types={i:P if i<8 else H for i in range(12)}
# Circuit 0-1-10-9-8-0 with P distances 3 and three H turns using port 6.
links=[((0,0),(1,0)),((1,3),(10,6)),((10,1),(9,6)),((9,1),(8,6)),((8,1),(0,3))]
remaining={i:set(ports[t]) for i,t in types.items()}
for pair in links:
    for i,x in pair:remaining[i].remove(x)
missing={(0,2),(1,3),(4,5),(6,7)}
edges=sorted(set(combinations(range(8),2))-missing-{(0,1)})
for a,b in edges+[(2,8),(3,9),(4,10),(5,11),(6,11),(7,11)]:
    links.append(((a,remaining[a].pop()),(b,remaining[b].pop())))
assert all(not v for v in remaining.values())
assert len({tuple(sorted((a,b))) for (a,x),(b,y) in links})==len(links)
g=graph(types,links)
assert len(g)==84 and all(len(nb)==3 for nb in g.values())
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
print('Five-cell example',found)
