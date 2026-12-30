"""Six bare cells paired along double links. All other links are between pairs."""
from suffix.verify import P,graph
links=[]
for i in (0,2,4):
    links.extend([((i,0),(i+1,0)),((i,2),(i+1,2))])
    for a,b in zip([1,3,4,5,6],[4,6,3,1,5]):
        links.append(((i+1,a),((i+2)%6,b)))
g=graph(dict.fromkeys(range(6),P),links)
assert len(g)==42 and all(len(row)==3 for row in g.values())
assert all(a!=b for (a,x),(b,y) in links)
def walk(path,n):
    if len(path)==n:
        return path if path[0] in g[path[-1]] else None
    for v in sorted(g[path[-1]]-set(path)):
        found=walk(path+[v],n)
        if found:return found
for n in [4,8,16,32]:
    cycle=next((q for v in g if (q:=walk([v],n))),None)
    if cycle:break
assert cycle
print('Paired example',cycle)
