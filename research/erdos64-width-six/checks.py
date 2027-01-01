"""Independent example checks on the graph literals in SharpBound.lean."""
import ast,re
from pathlib import Path
from collections import deque
if not __debug__:
    raise SystemExit('assertions required')
def literal(name):
    s=Path('SharpBound.lean').read_text()
    return ast.literal_eval(re.search('def '+name+r' : .*? := (\[.*?\])\n',s)[1])
G=list(map(set,literal('graph')))
seq=literal('order')
w=literal('witness')
assert len(G)==102 and sorted(seq)==list(range(102))
assert all(len(m)==3 and x not in m and all(x in G[y] for y in m) for x,m in enumerate(G))
assert all({y+51 for y in G[x] if y<51}=={y for y in G[x+51] if y>=51} for x in range(51))
assert [(i,j) for i in range(51) for j in G[i] if j>=51]==[(4,55),(42,93),(43,94)]
widths=[]
for t in range(1,103):
    b=set.union(*(G[x] for x in seq[:t]))-set(seq[:t])
    widths.append(len(b))
assert max(widths)==6
assert len(set(w))==len(w)==32 and all(x in G[y] for x,y in zip(w,w[1:]+w[:1]))
def distances(x,n):
    q=deque([x])
    d={x:0}
    while q:
        v=q.popleft()
        for y in G[v]:
            if y<n and y not in d:
                d[y]=d[v]+1
                q.append(y)
    return d
assert len(distances(0,102))==102
ports=[4,42,43]
print('port distances', [distances(x,51)[y] for x in ports for y in ports if y>x])
# Equal-length internally disjoint paths with common ends characterize even cycles.
def check(h):
    for s in range(102):
        ends={}
        def visit(x,interior,d):
            if d==h:
                seen=ends.setdefault(x,[])
                assert all(interior&t for t in seen)
                seen.append(interior)
                return
            for y in G[x]:
                if y>s and y not in interior:
                    visit(y,interior|({x} if d else set()),d+1)
        visit(s,set(),0)
for h in (2,4,8):
    check(h)
print('Connected cubic graph, 102 vertices, 153 edges, width-six order, shortest power 32')
