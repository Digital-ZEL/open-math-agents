"""Test whether a weighted triangle-free core can accommodate more equal-weight rows."""

from itertools import combinations


def light_extension(degree, weights, edges, count, max_nodes=100000):
    """Order 28. All rows to be added have weight degree-5 into the pivot neighborhood."""
    d = degree
    if (
        type(d) is not int
        or d not in (8, 9)
        or type(weights) is not list
        or not 1 <= len(weights) <= 10
        or any(type(x) is not int or not 1 <= x < d - 5 for x in weights)
        or type(edges) is not list
        or type(count) is not int
        or not 1 <= count <= 27 - d - len(weights)
        or type(max_nodes) is not int
        or max_nodes < 0
    ):
        raise ValueError(
            "degree 8 or 9, 1..10 positive light weights, feasible row count and nonnegative budget required"
        )
    l = len(weights)
    adj = [0] * l
    for edge in edges:
        if (
            type(edge) is not list
            or len(edge) != 2
            or any(type(i) is not int or not 0 <= i < l for i in edge)
        ):
            raise ValueError("invalid edge")
        i, j = edge
        if i == j or adj[i] >> j & 1 or adj[i] & adj[j]:
            raise ValueError("loop, duplicate edge or triangle")
        adj[i] |= 1 << j
        adj[j] |= 1 << i
    p, k = d - 5, 14 - d
    output = dict(
        degree=d,
        count=count,
        nodes=0,
        scope="Necessary tests using light rows, single rows and pairs. A retained list does not certify a graph.",
    )

    def rules(size, price):
        for g in combinations(range(l), size):
            mask = sum(1 << i for i in g)
            cost = sum(weights[i] for i in g) + sum((adj[i] & mask).bit_count() for i in g) // 2
            if price > cost:
                yield mask, price - cost

    room = [d - w - row.bit_count() for w, row in zip(weights, adj)]
    if min(room) < 0 or any(rules(k, 16)) or any(rules(k - 1, 11 if d == 8 else 9)):
        return dict(output, status="excluded", reason="core")
    one = list(rules(k - 1, 16 - p))
    two = list(rules(k - 2, 16 - 2 * p))
    masks = [
        s
        for s in range(1 << l)
        if s.bit_count() <= d - p
        and all(not s & r for i, r in enumerate(adj) if s >> i & 1)
        and all((s & g).bit_count() >= t for g, t in one)
    ]
    output["choices"] = len(masks)
    if not masks:
        return dict(output, status="excluded", reason="single")
    for group in range(1, 1 << l):
        bound = sum(c for i, c in enumerate(room) if group >> i & 1)
        least = min((group & s).bit_count() for s in masks)
        if least * count > bound:
            return dict(
                output,
                status="excluded",
                reason="capacity",
                rows=[i for i in range(l) if group >> i & 1],
                minimum=least,
                capacity=bound,
            )
    pairs = {
        (s, t)
        for i, s in enumerate(masks)
        for t in masks[i:]
        if all((s & g).bit_count() + (t & g).bit_count() + int(not s & t) >= v for g, v in two)
    }

    class Limit(Exception):
        pass

    def solve(options, left, slots):
        if not slots:
            return []
        if output["nodes"] >= max_nodes:
            raise Limit
        output["nodes"] += 1
        if not options or min(s.bit_count() for s in options) * slots > sum(left):
            return None
        for s in options:
            remaining = [v - (s >> i & 1) for i, v in enumerate(left)]
            if min(remaining) < 0:
                continue
            suffix = solve([t for t in options if (s, t) in pairs], remaining, slots - 1)
            if suffix is not None:
                return [s] + suffix
        return None

    try:
        result = solve(masks, room, count)
    except Limit:
        return dict(output, status="inconclusive", reason="budget")
    if result is None:
        return dict(output, status="excluded", reason="pairs")
    return dict(output, status="retained", masks=result)
