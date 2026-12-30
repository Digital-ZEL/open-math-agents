"""Construct a sparse half from an independent set or a maximum neighborhood."""
from edge_anchors import _adjacency
from half_ranges import seed_bound


def independent_half(vertices, edges, independent=None):
    """Prefer the supplied independent set unless a neighborhood is larger.

    The proof uses only triangle-freeness and an independent seed. A certificate
    marked 'bounded' meets the construction bound but exceeds the sparse budget.
    An inconclusive result never rules out a sparse half.
    """
    n = vertices
    if type(n) is not int or not 1 <= n <= 512:
        raise ValueError("expected a graph with 1..512 vertices")
    adj = _adjacency(n, edges)
    if independent is None:
        independent = []
    if (type(independent) is not list or any(type(i) is not int or not 0 <= i < n
                                             for i in independent)
            or len(set(independent)) != len(independent)):
        raise ValueError("expected distinct vertex labels")
    seed = set(independent)
    if any(adj[i] & seed for i in seed):
        raise ValueError("the given seed is not independent")
    v = max(range(n), key=lambda i: len(adj[i]))
    pivot = None
    if len(adj[v]) > len(seed):
        seed, pivot = adj[v].copy(), v
    k, budget = n//2, n*n//50
    a = len(seed)
    bound = seed_bound(n, a)
    r, p = k-a, a//2
    base = dict(vertices=n, half=k, budget=budget, seed=sorted(seed), pivot=pivot,
                maximum_degree=len(adj[v]), construction_bound=bound,
                guaranteed=bound is not None and bound <= budget,
                scope="A witness certifies this input only. Bounded can exceed the sparse budget.")

    def finish(chosen, method, **detail):
        group = set(chosen)
        hits = [pair for pair in edges if pair[0] in group and pair[1] in group]
        if len(group) != k or (bound is not None and len(hits) > bound):
            raise ArithmeticError("construction bound failed")
        status = "witness" if len(hits) <= budget else "bounded" if bound is not None else "inconclusive"
        return dict(base, status=status, subset=sorted(group), edges=len(hits), induced=hits,
                    method=method, **detail)

    if r <= 0:
        return finish(sorted(seed)[:k], "independent seed")
    outside = sorted(set(range(n))-seed)
    weight = {u: len(adj[u] & seed) for u in outside}
    heavy = [u for u in outside if weight[u] > p]
    if len(heavy) >= a:
        left, right = seed.copy(), set(heavy[:a])
        trace = []
        for u in sorted(set(outside)-right):
            x, y = len(left & adj[u]), len(right & adj[u])
            group = left if x <= y else right
            group.add(u)
            trace.append([u, int(group is right), min(x, y)])
            if len(group) == k:
                return finish(group, "two independent sets", second=heavy[:a], trace=trace)
        raise ArithmeticError("neither side reached half")
    low = [u for u in outside if weight[u] <= p]
    free = [u for u in low if p-weight[u] >= r-1][:r]
    if len(free) == r:
        return finish(seed.union(free), "large deficits", free=free)
    rows = sorted(set(low)-set(free))
    need = r-len(free)
    for owner in sorted(seed):
        column = [u for u in rows if u in adj[owner]][:need]
        extra = need-len(column)
        credit = sum(p-weight[u] for u in column)
        if credit >= (need-1)*extra:
            fill = sorted(set(rows)-set(column))[:extra]
            return finish(seed.union(free, column, fill), "owner column", owner=owner,
                          free=free, column=column, added=fill, credit=credit,
                          charge=(need-1)*extra)
    if bound is not None:
        raise ArithmeticError("no qualifying column within theorem range")
    return finish(seed.union(sorted(low, key=weight.get)[:r]), "low-weight trial")
