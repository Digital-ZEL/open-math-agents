"""Screen all edges of an 8-regular order-28 graph and report local counts."""

from itertools import combinations
from edge_anchors import _adjacency
from cycle_half import cycle_half


def cycle_window(vertices, edges, max_subsets=5020):
    if (
        type(vertices) is not int
        or vertices != 28
        or type(max_subsets) is not int
        or not 0 <= max_subsets <= 5020
    ):
        raise ValueError("need order 28 and a budget of 0..5020 endpoint tests")
    adj = _adjacency(vertices, edges)
    if any(len(ns) != 8 for ns in adj):
        raise ValueError("expected degree eight")
    counts = {}
    for u, v in combinations(range(28), 2):
        if v in adj[u]:
            counts[u, v] = sum(len(adj[a] & adj[v]) - 1 for a in adj[u] - {v})
    lo = min(counts, key=counts.get)
    hi = max(counts, key=counts.get)
    summaries = []
    saturated = True
    for x in range(28):
        w = [len(adj[x] & adj[i]) for i in range(28) if x != i and i not in adj[x]]
        saturated &= min(w) > 0
        incident = [counts[min(x, y), max(x, y)] for y in adj[x]]
        squares = sum((k - 3) ** 2 for k in w)
        if sum(w) != 56 or sum(incident) != 109 + squares or sum(incident) % 2:
            raise ArithmeticError("inconsistent four-cycle moments")
        summaries.append(
            dict(
                vertex=x,
                squares=squares,
                incident_17=incident.count(17),
                histogram=[w.count(j) for j in range(9)],
            )
        )
    low, high = counts[lo], counts[hi]
    result = dict(
        minimum=low,
        minimum_edge=list(lo),
        maximum=high,
        maximum_edge=list(hi),
        saturated=saturated,
        within_window=16 <= low and high <= 18,
        vertices=summaries,
        scope="A returned half is verified. Passing the cycle bounds alone is inconclusive.",
    )
    if low <= 15:
        u, v = lo
        chosen = sorted((adj[u] | adj[v]) - {u, v})
        if len(chosen) != 14 or sum(j in adj[i] for i, j in combinations(chosen, 2)) != low:
            raise ArithmeticError("low edge witness")
        return dict(
            result,
            status="witness",
            method="two_neighborhoods",
            subset=chosen,
            edges=low,
            checked=0,
        )
    r = cycle_half(vertices, edges, max_subsets)
    success = r["status"] == "witness"
    return dict(
        result,
        status="witness" if success else "inconclusive",
        method="maximum",
        subset=r["subset"] if success else None,
        edges=r["edges"] if success else None,
        checked=r["checked"],
        selected_edge=r["anchors"],
        guaranteed_family=r["guaranteed_family"],
    )
