"""Sparse halves in saturated triangle-free graphs of order 28 with 124 edges and degree nine."""

from itertools import combinations
from edge_anchors import _adjacency


def _trials(g, x, y):
    rows = sorted(set(range(28)) - g[x] - g[y])
    for n in range(5, 11):
        for indices in combinations(rows, n):
            chosen = set(indices)
            for v, side in ((x, g[y] - {x}), (y, g[x] - {y})):
                order = sorted(side, key=lambda i: (len(g[i] & chosen), i))
                yield sorted(chosen.union(order[:13-n], {v}))


def _anchor(g):
    low = {v for v in range(28) if len(g[v]) < 9}
    full = sorted(set(range(28)) - low)
    weights = {v: sum(9 - len(g[j]) for j in g[v]) for v in full}
    r = max(weights.values())
    pairs = [(x, y) for y in full if weights[y] == r for x in sorted(g[y] - low)]
    if r == 1:
        pairs = [(x, y) for x, y in pairs if any(
            b in g[a] for a in g[y] & low for b in g[x] & low)]
        if not pairs:
            # Four degree-eight vertices in a cycle. Two adjacent classes of
            # six full vertices and the other two deficient vertices suffice.
            a = min(low)
            b = min(g[a] & low)
            return None, sorted((g[a] - low) | (g[b] - low) | (low - {a, b})), (1, 1)
    x, y = max(pairs, key=lambda p: (weights[p[0]], -p[1], -p[0]))
    return (x, y), None, (r, weights[x])


def four_half(vertices, edges, max_subsets=None):
    """Check both directions at full edges and then try a single marked edge."""
    if type(vertices) is not int or vertices != 28:
        raise ValueError("expected 28 vertices")
    g = _adjacency(28, edges)
    if len(edges) != 124 or max(map(len, g)) != 9:
        raise ValueError("expected maximum degree nine and 124 edges")
    if any(b not in g[a] and not g[a] & g[b] for a, b in combinations(range(28), 2)):
        raise ValueError("maximal triangle-free graph required")
    if max_subsets is None:
        max_subsets = 1276
    if type(max_subsets) is not int or not 0 <= max_subsets <= 1276:
        raise ValueError("max_subsets must be an integer from 0 through 1276")
    marked, direct, case = _anchor(g)
    result = dict(placement=list(case), marked=list(marked) if marked else None,
                  budget=1276, checked=0, neighborhood_trials=0,
                  scope="The full budget suffices on this input class. A cutoff alone is inconclusive.")

    def finish(group, method, pair):
        if len(group) != 14 or len(set(group)) != 14:
            raise ArithmeticError("invalid half")
        score = sum(i in g[j] for i, j in combinations(group, 2))
        if score <= 15:
            return dict(result, status="witness", subset=sorted(group), edges=score,
                        method=method, edge=list(pair) if pair else None)
        return None

    if direct is not None:
        witness = finish(direct, "cycle_classes", None)
        if witness is None:
            raise ArithmeticError("invalid cycle construction")
        return witness
    full = [i for i in range(28) if len(g[i]) == 9]
    for x in full:
        for y in sorted(g[x]):
            if len(g[y]) != 9:
                continue
            keep = g[x] - {y}
            other = sorted(g[y] - {x}, key=lambda v: (len(g[v] & keep), v))
            result["neighborhood_trials"] += 1
            witness = finish(keep.union(other[:6]), "neighborhoods", (x, y))
            if witness:
                return witness
    for i, group in enumerate(_trials(g, *marked)):
        if i == max_subsets:
            return dict(result, status="inconclusive", subset=None, edges=None,
                        method="isolate_endpoint", edge=list(marked))
        result["checked"] = i + 1
        witness = finish(group, "isolate_endpoint", marked)
        if witness:
            return witness
    raise ArithmeticError("exhausted both marked endpoint searches")
