"""Finite geometric check for the equality case at order five and first sum 53.

See obstruction53.md for the reduction to three bipartite graphs.
The program uses only Python's standard library. It accepts no stored layouts,
external solver output or search certificates.
"""
from collections import Counter
from itertools import combinations, permutations, product

I = range(5)
TYPES = {'A': (2,2,2,2,2), 'C': (0,2,2,3,3), 'D': (0,0,2,3,5), 'G': (0,0,0,5,5)}
PAIRS = frozenset(product(range(3), I, I))
CELLS = [frozenset(((0,x,y), (1,x,z), (2,y,z))) for x,y,z in product(I, repeat=3)]

def permutations_of(degrees):
    return [p for p in permutations(I) if all(degrees[p[i]] == degrees[i] for i in I)]

def matrices(rows, cols, free_rows=False, free_cols=False):
    """All binary matrices with prescribed row and column sums, up to free relabeling."""
    row_perms = permutations_of(rows) if free_rows else [I]
    col_perms = permutations_of(cols) if free_cols else [I]
    seen = set()
    for matrix in product(*(combinations(I, r) for r in rows)):
        if any(sum(j in row for row in matrix) != cols[j] for j in I):
            continue
        edges = frozenset((i,j) for i in I for j in matrix[i])
        if edges in seen:
            continue
        for r,c in product(row_perms,col_perms):
            seen.add(frozenset((r[i],c[j]) for i,j in edges))
        yield edges

def cover_once(remaining, options):
    """Can pair-disjoint triangles B cover the complementary projections?"""
    if not remaining:
        return True
    options = [t for t in options if t <= remaining]
    if len(options)*3 < len(remaining):
        return False
    edge = min(remaining, key=lambda e: sum(e in t for t in options))
    return any(cover_once(remaining-t, options) for t in options if edge in t)

def possible(low):
    # A low triangle can use only low pairs. All 30 such pairs must occur.
    triangles = [t for t in CELLS if t <= low]
    if len(triangles)<15 or frozenset().union(*triangles)!=low:
        return 'low pairs'
    high = PAIRS-low
    options = [t for t in CELLS if t <= high]
    # The 15 visible B and 10 hidden cells require at least 25 triangles.
    if len(options)<25 or not cover_once(high, options):
        return 'high pairs'
    for chosen in combinations(triangles, 15):
        count = Counter(e for t in chosen for e in t)
        if len(count)!=30 or max(count.values())>2:
            continue
        if all(sum(count[e]==1 for e in t)==1 for t in chosen):
            raise RuntimeError(f'Unresolved layout: {chosen!r}')
    return 'low multiplicities'

def run():
    total = 0
    for spec in ('AAC','CCA','CCC','AAD','AAG'):
        x,y,z = map(TYPES.get, spec)
        # Relabel X and Y when choosing XY. Relabel Z when choosing XZ.
        # Every index has now been fixed, so keep all labeled YZ matrices.
        blocks = [list(matrices(x,y,True,True)),
                  list(matrices(x,z,False,True)),
                  list(matrices(y,z))]
        failures = Counter()
        for graphs in product(*blocks):
            low = frozenset((axis,i,j) for axis,g in enumerate(graphs) for i,j in g)
            failures[possible(low)] += 1
        total += sum(failures.values())
        print(spec, 'dimensions', [len(t) for t in blocks], dict(failures))
    if total != 63902: raise AssertionError('Enumeration size changed')
    print('Projection triples excluded', total)

if __name__ == '__main__':
    run()
