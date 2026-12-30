from verify import *
types={0:P,1:P,2:D,3:D,4:H,5:H}
links=[((0,0),(1,0)),((2,1),(4,1)),((3,1),(5,1))]
for i in (0,1):
    for k,j in enumerate((2,3,4,2,3,5)):
        p=([3,4,4,5,6,4],[4,3,6,6,5,6])[i][k]
        links.append(((i,k+1),(j,p)))
g=graph(types,links)
assert len(g)==42 and all(len(r)==3 for r in g.values())
def walk(p,n):
    if len(p)==n:
        return p if p[0] in g[p[-1]] else None
    for v in sorted(g[p[-1]]-set(p)):
        q=walk(p+[v],n)
        if q:return q
for n in (4,8,16):
    c=next((p for v in g if (p:=walk([v],n))),None)
    if c:
        print('Cycle',c)
        break
assert c
