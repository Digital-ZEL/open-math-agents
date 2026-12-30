"""Small exhaustive tests for the two local capacity arguments."""
from itertools import combinations, product

def matchings(vertices):
    if not vertices:
        yield {}
        return
    a,*rest=vertices
    for b in rest:
        for m in matchings([v for v in rest if v!=b]):
            yield {a:b,b:a,**m}

def paths(edges):
    g={}
    for a,b in edges:
        g.setdefault(a,set()).add(b)
        g.setdefault(b,set()).add(a)
    def visit(p):
        for v in g[p[-1]]:
            if v not in p:
                nxt=p+(v,)
                yield nxt
                if len(nxt)<5:
                    yield from visit(nxt)
    for v in g:
        yield from visit((v,))

# Three requesters 0,1,2 adjacent to 6, each with one S-neighbour.
# Up to three outside neighbours and six S-vertices suffice locally.
cases=cycle4=path4=controls=0
for ends in product(range(6),repeat=3):
    if any(i==j for i,j in enumerate(ends)):
        continue
    edges={(i,6) for i in range(3)}|{tuple(sorted((i,j))) for i,j in enumerate(ends)}
    if any(sum(i in pair for pair in edges)!=2 for i in range(3)):
        continue
    paths_here=list(paths(edges))
    closing=any(len(p)==4 and tuple(sorted((p[0],p[-1]))) in edges for p in paths_here)
    for mates in matchings(list(range(6))):
        cases+=1
        if closing:
            cycle4+=1
            continue
        forbidden=any(len(p)==5 and 6 not in (p[0],p[-1]) and mates[p[0]]!=p[-1]
                      for p in paths_here)
        assert forbidden
        path4+=1
        if not any(len(p)==5 and 6 not in (p[0],p[-1]) and mates[p[0]]==p[-1]
                   for p in paths_here):
            controls+=1
assert cycle4 and path4 and controls
print(cases,'triple patterns,',cycle4,'with 4-cycle,',path4,'others with forbidden path')

# Additional contacts of the two Q-neighbours of A. P is 4,5,
# two mate pairs are 0,1 and 2,3. No shared contact allowed.
count=fail=0
for states in product(range(3),repeat=6):
    rows=[{i for i,s in enumerate(states) if s==x} for x in [1,2]]
    legal=all(a<4 and b==a^1 for a in rows[0] for b in rows[1])
    for special in product([0,1],[2,3]):
        choices=[r for r in rows if len(r)<=1 and r.isdisjoint({4,5,*special})]
        if legal:
            assert choices
            count+=1
        elif not choices:
            fail+=1
assert count and fail
print(count,'second-type tests and',fail,'failures without the path restriction')

# Linked pairs: among two pairs with both matching links present at most
# one mate edge is permitted. Dropping this rule blocks the selection.
for left,right in product([False,True],repeat=2):
    edges={(0,2),(1,3)}
    if left: edges.add((0,1))
    if right: edges.add((2,3))
    c4=any(len(p)==4 and tuple(sorted((p[0],p[-1]))) in edges for p in paths(edges))
    assert c4==(left and right)

for i in range(1,1001):
    assert i*(484*i+1)**484 >= (i+1)*(484*i)**484
assert 1000*(485000+1)**484 < 1001*485000**484
print('Linked pair and prefix tests passed')
