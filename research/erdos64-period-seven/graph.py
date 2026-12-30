"""Local graph helpers adapted from the singleton enumeration in PR 75."""
from functools import cache

P,D,H=range(3)
ports={P:range(7), D:(1,3,4,5,6), H:(1,4,6)}
chords={P:[], D:[(0,2)], H:[(0,2),(3,5)]}


def graph(types,links):
    g={}
    def join(u,v):
        g.setdefault(u,set()).add(v)
        g.setdefault(v,set()).add(u)
    for i,t in types.items():
        for x in range(7):
            join((i,x),(i,(x+1)%7))
        for x,y in chords[t]:
            join((i,x),(i,y))
    for a,b in links:
        assert a[1] in ports[types[a[0]]] and b[1] in ports[types[b[0]]]
        join(a,b)
    return g


def costs(g,u,v):
    # Number of vertices on each simple path, including its endpoints.
    def visit(x,path):
        if x==v:
            yield len(path)
        else:
            for y in g[x]-path:
                yield from visit(y,path|{y})
    return set(visit(u,{u}))


@cache
def turn(t,x,y):
    return tuple(sorted(costs(graph({0:t},[]),(0,x),(0,y))))


def exits(t,x):
    return [y for y in ports[t] if y!=x and turn(t,x,y) in
            [(2,7),(2,6,7),(3,4,6,7),(3,4,5,6,7)]]


def forbidden(types,links):
    flat=sum(links,())
    if len(set(flat))<len(flat):
        return True
    g=graph(types,links)
    for a,b in links:
        g[a].remove(b)
        g[b].remove(a)
        if costs(g,a,b)&{4,8,16,32}:
            return True
        g[a].add(b)
        g[b].add(a)
    return False


