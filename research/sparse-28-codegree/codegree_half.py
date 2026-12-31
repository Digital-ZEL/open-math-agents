"""Construct a sparse half of a maximal triangle-free 8-regular graph on 28 vertices."""

from itertools import combinations
from edge_anchors import _adjacency
from cycle_window import cycle_window


def _cost(adj, group):
    return sum(j in adj[i] for i, j in combinations(group, 2))


def _local(adj, x, y, z, w):
    """Yield one cheapest half per row subset and endpoint, plus the deletion tests."""
    if w == 1:
        a, b = adj[x] - {y}, adj[z] - {y}
        for v in sorted(a | b):
            yield sorted({y} | ((a | b) - {v})), "delete_owner"
        endpoints = [(x, b, z), (z, a, x)]
        rows = sorted(set(range(28)) - a - b - {x, y, z})
    else:
        a, b = adj[y] - {z}, adj[z] - {y}
        endpoints = [(y, b, None), (z, a, None)]
        rows = sorted(set(range(28)) - a - b - {y, z})
    for include in range(2 if w == 1 else 1):
        for size in range(6 - include, len(rows) + 1):
            k = 13 - include - size
            for group in combinations(rows, size):
                for v, side, other in endpoints:
                    fixed = set(group) | {v}
                    if include:
                        fixed.add(other)
                    order = sorted(side, key=lambda j: (len(adj[j] & fixed), j))
                    yield sorted(fixed.union(order[:k])), "isolate_endpoint"


def codegree_half(vertices, edges, max_subsets=5034, local_only=False):
    """The budget counts endpoint or deletion trials. A low-cycle edge is free."""
    if (
        type(vertices) != int
        or vertices != 28
        or type(max_subsets) != int
        or not 0 <= max_subsets <= 5034
        or type(local_only) != bool
    ):
        raise ValueError("expected 28 vertices, budget 0..5034 and boolean local_only")
    adj = _adjacency(vertices, edges)
    if any(len(ns) != 8 for ns in adj):
        raise ValueError("expected an 8-regular graph")
    w, x, z = min(
        (len(adj[i] & adj[j]), i, j) for i, j in combinations(range(28), 2) if j not in adj[i]
    )
    if not w:
        raise ValueError("maximal triangle-free input required")
    if w > 2:
        raise ArithmeticError("nonneighbor codegrees sum to 56")
    y = min(adj[x] & adj[z])
    screen = cycle_window(vertices, edges, 0)
    within = screen["within_window"]
    info = dict(
        codegree=w,
        marked_path=[x, y, z],
        minimum=screen["minimum"],
        maximum=screen["maximum"],
        guaranteed_family=within or not local_only,
        scope="The guarantee requires a complete budget. A cutoff without a witness is inconclusive.",
    )

    def result(group, method, tried):
        if group is None:
            return dict(
                info, status="inconclusive", method=method, checked=tried, subset=None, edges=None
            )
        count = _cost(adj, group)
        if len(group) != 14 or len(set(group)) != 14 or count > 15:
            raise ArithmeticError("invalid sparse half")
        return dict(
            info, status="witness", method=method, checked=tried, subset=group, edges=count
        )

    if not local_only and not within:
        r = (
            screen
            if screen["status"] == "witness"
            else cycle_window(vertices, edges, min(5020, max_subsets))
        )
        return result(r["subset"], r["method"], r["checked"])
    tried = 0
    for group, method in _local(adj, x, y, z, w):
        if tried == max_subsets:
            break
        tried += 1
        if _cost(adj, group) <= 15:
            return result(group, method, tried)
    if within and tried == (5034 if w == 1 else 5020):
        raise ArithmeticError("order-28 bound contradicted")
    return result(None, "local", tried)
