"""Find and extend a cut through a bipartite five-set of small boundary."""
from edge_anchors import _adjacency


def _block(adj):
    """Return a bipartition of five vertices with at most 23 edges leaving them."""
    v = max(range(28), key=lambda u: len(adj[u]))
    d = len(adj[v])
    if d <= 3:
        remain, take = set(range(28)), set()
        while len(take) < 5:
            u = min(remain)
            take.add(u)
            remain -= adj[u] | {u}
        return take, set(), "independent"
    neighbors = sorted(adj[v], key=lambda u: (len(adj[u]), u))
    if d <= 6 or sum(7-len(adj[u]) for u in neighbors[:4]) >= 4:
        return {v}, set(neighbors[:4]), "star"
    outside = set(range(28))-adj[v]-{v}
    for u in sorted(outside):
        common = sorted(adj[u] & adj[v])
        if len(common) >= 3:
            return {v, u}, set(common[:3]), "complete bipartite"
    # With 39 or 40 two-step walks, at most one endpoint occurs just once.
    # A deficient neighbor lies on a square. Extend the square using two
    # units of degree deficit among three neighbors of v.
    a = neighbors[0]
    for z in sorted(adj[a]-{v}):
        for b in sorted((adj[z] & adj[v])-{a}):
            for c in neighbors:
                if c not in (a, b) and sum(len(adj[u]) for u in (a, b, c)) <= 19:
                    return {v, z}, {a, b, c}, "extended square"
    raise ArithmeticError("missing low-boundary block")


def five_cut(vertices, edges, max_nodes=1000000):
    """Supply a cut with at most 30 internal edges. Optional budget counts coloring nodes."""
    if type(vertices) is not int or vertices != 28 or type(max_nodes) is not int or max_nodes < 0:
        raise ValueError("expected order 28 and a nonnegative integer node limit")
    adj = _adjacency(vertices, edges)
    if max(map(len, adj)) > 7:
        raise ValueError("maximum degree at most seven required")
    left, right, method = _block(adj)
    block = left | right
    boundary = sum(len(adj[u]-block) for u in block)
    if (left & right or len(block) != 5 or boundary > 23 or
            any(adj[u] & part for part in (left, right) for u in part)):
        raise ArithmeticError("invalid block")
    result = dict(block=[sorted(left), sorted(right)], boundary=boundary, method=method, nodes=0,
                  scope="A cut upper bound for this graph. The cut need not be optimal. "
                        "A cutoff is inconclusive.")
    rest = set(range(vertices))-block
    order = []
    while len(order) < len(rest):
        order.append(max(sorted(rest-set(order)), key=lambda i: (len(adj[i].intersection(order)),
                                                                len(adj[i] & rest))))
    masks = [sum(1 << u for u in adj[v]) for v in order]

    def color(i, a, b, loss):
        if loss > 19:
            return None
        if result["nodes"] >= max_nodes:
            raise TimeoutError
        result["nodes"] += 1
        if i == len(order):
            return {u for u in rest if a >> u & 1}
        bit = 1 << order[i]
        options = [((masks[i] & a).bit_count(), a | bit, b)]
        if i:
            options.append(((masks[i] & b).bit_count(), a, b | bit))
        for extra, j, k in sorted(options):
            found = color(i+1, j, k, loss+extra)
            if found is not None:
                return found
        return None

    try:
        old = color(0, 0, 0, 0)
    except TimeoutError:
        return dict(result, status="inconclusive")
    if old is None:
        raise ArithmeticError("no residual cut meeting the catalogue bound")

    def score(side):
        return sum((i in side) == (j in side) for i, j in edges)

    choices = [old | left, old | right]
    vals = list(map(score, choices))
    base = sum(i in rest and j in rest and ((i in old) == (j in old)) for i, j in edges)
    if sum(vals) != 2*base+boundary or base > 19 or min(vals) > 30:
        raise ArithmeticError("cut recount")
    return dict(result, status="cut", residual_side=sorted(old), residual_loss=base,
                orientation_losses=vals, side=sorted(choices[vals.index(min(vals))]), loss=min(vals))
