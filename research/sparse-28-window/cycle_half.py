"""Construct a sparse half from a global or rooted four-cycle count."""

from itertools import combinations
from math import comb
from edge_anchors import _adjacency


def _choose(adj, pivot=None):
    n = len(adj)
    d = len(adj[0])
    if not d or any(len(a) != d for a in adj):
        raise ValueError("expected a regular triangle-free graph of positive degree")

    # For uv, count paths u-a-b-v with a != v and b != u.
    def cycles(u, v):
        return sum(len(adj[a] & adj[v]) - 1 for a in adj[u] if a != v)

    if pivot is None:
        unique = [True] * n
        if n == 28 and d == 8:
            unique = [adj.count(ns) == 1 for ns in adj]
        neg, _, x, y = min(
            (-cycles(u, v), not (unique[u] and unique[v]), u, v)
            for u in range(n)
            for v in adj[u]
            if u < v
        )
        best = -neg
    else:
        if type(pivot) is not int or not 0 <= pivot < n:
            raise ValueError("pivot must be a vertex")
        # Distribute d(d-1) two-step walks as evenly as possible among
        # nonneighbors, then take the first attainable count at or above this bound.
        t = n - 1 - d
        a, r = divmod(d * (d - 1), t) if t else (0, 0)
        threshold = (t * a * (a - 1) + 2 * a * r + d - 1) // d
        x = pivot
        best, y = min((s, v) for v in adj[x] if (s := cycles(x, v)) >= threshold)
    z = sorted(set(range(n)) - adj[x] - adj[y])
    m = sum(len(adj[i] & set(z)) for i in z) // 2
    residual = n * d // 2 - d * d
    if best != (d - 1) ** 2 - residual + m:
        raise ArithmeticError("outside edge identity")
    return x, y, z, best, m


def cycle_half(vertices, edges, max_subsets=100000, pivot=None):
    """Optimize within this two-sided family or return an explicit cutoff."""
    n = vertices
    if (
        type(n) is not int
        or not 2 <= n <= 128
        or type(max_subsets) is not int
        or not 0 <= max_subsets <= 1000000
    ):
        raise ValueError("need 2..128 vertices and a budget from zero through one million")
    adj = _adjacency(n, edges)
    x, y, z, cycles, m = _choose(adj, pivot)
    d = len(adj[0])
    k = n // 2
    lo, hi = k - d, min(k - 1, len(z))
    total = 2 * sum(comb(len(z), j) for j in range(lo, hi + 1))
    saturated = all(v in adj[u] or bool(adj[u] & adj[v]) for u, v in combinations(range(n), 2))
    best = None
    tried = 0
    for size in range(lo, hi + 1):
        if tried == max_subsets:
            break
        for group in combinations(z, size):
            if tried == max_subsets:
                break
            U = set(group)
            cost = sum(len(adj[v] & U) for v in U) // 2
            for anchor, other in ((x, y), (y, x)):
                if tried == max_subsets:
                    break
                fees = sorted((len(adj[v] & U), v) for v in adj[other] if v != anchor)
                used = fees[: k - 1 - size]
                score = cost + sum(f for f, v in used)
                candidate = (
                    score,
                    sorted([anchor, *group, *(v for f, v in used)]),
                    anchor,
                    list(group),
                )
                if best is None or candidate < best:
                    best = candidate
                tried += 1
    subset = best[1] if best else None
    if best and (
        len(set(subset)) != k or sum(j in adj[i] for i, j in combinations(subset, 2)) != best[0]
    ):
        raise ArithmeticError("witness recount")
    guarantee = n == 28 and saturated and (d == 9 or (d == 8 and pivot is None and cycles >= 19))
    status = (
        "witness"
        if best and best[0] <= n * n // 50
        else ("inconclusive" if tried < total else "no_witness_in_family")
    )
    if guarantee and tried == total and status != "witness":
        raise ArithmeticError("order-28 theorem contradicted")
    return dict(
        status=status,
        vertices=n,
        degree=d,
        saturated=saturated,
        anchors=[x, y],
        selection="maximum" if pivot is None else "rooted",
        four_cycles=cycles,
        outside=z,
        outside_edges=m,
        choices=total,
        checked=tried,
        complete=tried == total,
        subset=subset,
        edges=best[0] if best else None,
        anchor=best[2] if best else None,
        rows=best[3] if best else None,
        budget=n * n // 50,
        guaranteed_family=guarantee,
        scope="Only a witness proves the bound. Completion concerns this family alone. "
        "The order-28 guarantee requires saturation and either degree nine or a global maximum of at least 19 at degree eight with the unique-neighborhood tie-break.",
    )
