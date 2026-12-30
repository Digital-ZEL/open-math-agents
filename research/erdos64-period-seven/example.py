"""Eleven chordless cells in a ring and one doubly chorded cell."""
from graph import graph,ports,P,H
types={i:P for i in range(11)}
types[11]=H
# Degree six circulant, plus four disjoint edges and three edges to H.
edges=[(i,(i+j)%11) for i in range(11) for j in (1,2,3)]
edges += [(i,i+4) for i in range(4)]+[(i,11) for i in (8,9,10)]
assert len(set(tuple(sorted(e)) for e in edges))==len(edges)
available={i:list(ports[t]) for i,t in types.items()}
links=[((i,available[i].pop()),(j,available[j].pop())) for i,j in edges]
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
print('Ring example',found)
