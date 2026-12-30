"""Construct sparse halves at high degree, with a direct edge recount."""
from itertools import combinations
from edge_anchors import _adjacency


def high_degree_half(vertices, edges):
    """For k=floor(n/2)>=14 the guarantee is maximum degree at least k-3.

    For k>=19 the guarantee improves to k-4.
    Smaller degrees and orders are allowed. Only a returned witness is conclusive.
    No saturation hypothesis is needed. The supplied graph must be triangle-free.
    """
    n = vertices
    if type(n) is not int or not 2 <= n <= 512:
        raise ValueError("expected a graph of order 2 through 512")
    adj = _adjacency(n, edges)
    k, budget = n//2, n*n//50
    v = max(range(n), key=lambda i: len(adj[i]))
    a = adj[v]
    d = len(a)
    t = sorted(set(range(n))-a-{v})
    result = dict(vertices=n, pivot=v, degree=d, half=k, budget=budget,
                  guaranteed=(k >= 14 and d >= k-3) or (k >= 19 and d >= k-4),
                  scope="Witness for this input graph. Outside the guarantee, failure is inconclusive.")

    def finish(chosen, method):
        chosen = set(chosen)
        if len(chosen) != k:
            raise ArithmeticError("incorrect half size")
        induced = [edge for edge in edges if edge[0] in chosen and edge[1] in chosen]
        if len(induced) > budget:
            if result["guaranteed"]:
                raise ArithmeticError("failed high-degree bound")
            return dict(result, status="inconclusive")
        return dict(result, status="witness", subset=sorted(chosen),
                    method=method, edges=len(induced), induced=induced)

    if d >= k:
        return finish(sorted(a)[:k], "independent neighborhood")
    w = {u: len(adj[u] & a) for u in t}
    if d == k-1:
        return finish(a | {min(t, key=w.get)}, "one extra vertex")
    if d == k-2:
        for i, j in combinations(t, 2):
            if i in adj[j]:
                return finish(a | {i, j}, "disjoint supports on an edge")
        return finish([v, *t[:k-1]], "independent residual")
    if d not in (k-3, k-4):
        return dict(result, status="inconclusive")

    # R(3,3) <= 6, R(3,4) <= 9. Search a constant-size sample first.
    r, p = k-d, d//2
    low = [u for u in t if w[u] <= p]
    # At r=4, also inspect an eight-set to justify the degree correction.
    sample = low[:6] if r == 3 and len(low) >= 6 else low[:9] if r == 4 and len(low) >= 8 else []
    for group in combinations(sample, r):
        if all(i not in adj[j] for i, j in combinations(group, 2)):
            return finish(a.union(group), "independent low set")
    light = [u for u in low if w[u] < p]
    if len(light) >= r:
        return finish(a.union(light[:r]), "lighter vertices")
    # At most two (r=3) or four (r=4) selected vertices have weight p.
    top = sorted(t, key=w.get, reverse=True)[:k-1]
    return finish([v, *top], "heavy residual and pivot")
