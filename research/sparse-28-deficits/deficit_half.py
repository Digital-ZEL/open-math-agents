"""Find a sparse half from a full edge covering the two units of deficit."""

from itertools import combinations

from edge_anchors import _adjacency


def _trials(adj, x, y):
    left, right = adj[y] - {x}, adj[x] - {y}
    rows = sorted(set(range(28)) - adj[x] - adj[y])
    for n in range(13 - len(left), len(rows) + 1):
        for chosen in combinations(rows, n):
            group = set(chosen)
            for v, side in [(x, left), (y, right)]:
                fees = sorted(side, key=lambda j: (len(adj[j] & group), j))
                yield sorted(group.union(fees[: 13 - n], {v}))


def deficit_half(vertices, edges, max_subsets=None):
    """Maximal degree eight with 111 edges or degree nine with 125 edges."""
    if type(vertices) is not int or vertices != 28:
        raise ValueError("expected 28 vertices")
    adj = _adjacency(vertices, edges)
    d = max(map(len, adj))
    if d not in (8, 9) or len(edges) != 14 * d - 1:
        raise ValueError("expected maximum degree 8 or 9 and two units of deficit")
    if any(j not in adj[i] and not adj[i] & adj[j] for i, j in combinations(range(28), 2)):
        raise ValueError("maximal triangle-free graph required")
    limit = {8: 5020, 9: 1276}[d]
    if max_subsets is None:
        max_subsets = limit
    if type(max_subsets) is not int or not 0 <= max_subsets <= limit:
        raise ValueError(f"expected max_subsets from 0 through {limit}")
    low = {i for i in range(28) if len(adj[i]) < d}
    full_edges = []
    marked = []
    for x, y in combinations(sorted(set(range(28)) - low), 2):
        if y not in adj[x]:
            continue
        a, b = adj[x] - {y}, adj[y] - {x}
        full_edges.append((x, y, a, b))
        if low <= a | b:
            c = sum(len(adj[v] & a) for v in b)
            split = bool(a & low and b & low)
            marked.append((c, split, x, y))
    eligible = [m for m in marked if d == 9 or m[0] >= 18 + int(m[1])]
    info = dict(
        degree=d,
        deficient=sorted(low),
        covering_edges=len(marked),
        eligible_edges=len(eligible),
        budget=limit,
        guaranteed_family=d == 9 or bool(eligible),
        scope="A cutoff without a witness is inconclusive. The degree-eight endpoint guarantee requires an eligible edge.",
    )

    def finish(group, method, pair, checked):
        if group is None:
            return dict(
                info,
                status="inconclusive",
                subset=None,
                edges=None,
                method=method,
                edge=pair,
                checked=checked,
            )
        if len(set(group)) != 14:
            raise ArithmeticError("wrong subset order")
        score = sum(j in adj[i] for i, j in combinations(group, 2))
        if score <= 15:
            return dict(
                info,
                status="witness",
                subset=sorted(group),
                edges=score,
                method=method,
                edge=pair,
                checked=checked,
            )
        return None

    if d == 9 and len(low) == 2:
        u, v = sorted(low)
        if v in adj[u]:
            result = finish((adj[u] | adj[v]) - low, "deficient_pair", [u, v], 0)
            if result:
                return result
    for x, y, a, b in full_edges:
        for keep, other in ([(a, b)] if d == 8 else [(a, b), (b, a)]):
            take = sorted(other, key=lambda j: (len(adj[j] & keep), j))[: 14 - len(keep)]
            result = finish(keep.union(take), "neighborhoods", [x, y], 0)
            if result:
                return result
    if not eligible:
        if d == 9:
            raise ArithmeticError("missing covering edge")
        return finish(None, "no_eligible_edge", None, 0)
    _, _, x, y = max(eligible)
    for j, group in enumerate(_trials(adj, x, y)):
        if j >= max_subsets:
            return finish(None, "isolate_endpoint", [x, y], j)
        result = finish(group, "isolate_endpoint", [x, y], j + 1)
        if result:
            return result
    raise ArithmeticError("covered edge failed both tests")
