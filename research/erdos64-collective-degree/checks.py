"""Finite controls for the charging argument. Python 3, assertions enabled."""
from itertools import combinations, product

# Three mates A, one P vertex, four possible Q neighbours. Each A has
# two Q neighbours, P can have any subset. Test the private-choice step
# against direct enumeration of all length-four paths between ends.
def incidence():
    pairs=list(combinations(range(4),2))
    valid=negative=0
    for rows in product(pairs,repeat=3):
        for mask in range(16):
            adj=[set(r) for r in rows]+[{i for i in range(4) if mask>>i&1}]
            if any(len(a&b)>1 for a,b in combinations(adj,2)):
                continue
            bad=any(x!=y for b in range(4) for a,c in combinations(set(range(4))-{b},2)
                    for x in adj[a]&adj[b] for y in adj[c]&adj[b])
            choices=[adj[i]-set().union(*(adj[j] for j in range(4) if j!=i))
                     for i in range(3)]
            if not bad:
                assert all(choices)
                assert len({min(row) for row in choices})==3
                valid+=1
            elif not all(choices):
                negative+=1
    assert valid and negative
    print(valid,'admissible incidence patterns and',negative,'failures without path exclusion')
incidence()

# Direct simple-cycle search, including the hub and its marks.
def cycle(edges,k):
    g={}
    for a,b in edges:
        g.setdefault(a,set()).add(b)
        g.setdefault(b,set()).add(a)
    def walk(path):
        if len(path)==k:
            return path[0] in g[path[-1]]
        return any(walk(path+[y]) for y in g[path[-1]] if y not in path)
    return any(walk([v]) for v in g)

# v=0, matched neighbours 1,2, singleton 3, and 4,5 their two
# matched leads. Singleton leads a=6,A=7. Vertex 4 selects 6.
base=[(0,1),(0,2),(0,3),(1,2),(1,4),(2,5),(3,6),(3,7),(4,6)]
for chord in [False,True]:
    edges=base+([(6,7),(7,8)] if chord else [(7,8),(7,9)])
    assert not cycle(edges,4) and not cycle(edges,8)
    assert cycle(edges+[(7,4)],4)
    assert cycle(edges+[(7,5)],8)
    if chord:
        assert cycle(edges+[(8,5)],8)
    else:
        assert cycle(edges+[(8,4),(9,5)],8)
# The common-neighbour control uses distinct singleton labels.
assert cycle([(0,1),(0,2),(1,3),(2,4),(3,5),(5,6),(6,7),(7,4)],8)
# In contrast, a length-four path between mates can close to six.
mates=[(0,1),(1,2),(1,3),(2,4),(4,5),(5,6),(6,3)]
assert cycle(mates,6) and not cycle(mates,8) and not cycle(mates,4)
print('Direct cycle controls passed')

# Independently test the integer factor in the telescoping step.
for i in range(1,1001):
    assert i*(440*i+1)**440 >= (i+1)*(440*i)**440
assert 1000*(441000+1)**440 < 1001*441000**440
print('1000 discrete growth checks and insufficient-factor control passed')
