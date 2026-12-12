"""Minimize the uncut edges of one triangle-free graph."""
def integer(value, name, low=None, high=None):
    if type(value) is not int:
        raise ValueError(f"{name} must be a JSON integer")
    if (low is not None and value < low) or (high is not None and value > high):
        raise ValueError(f"{name} is outside the supported range [{low}, {high}]")
    return value


def triangle_cut(vertices, edges):
    """Exact max cut via an independent neighborhood and a fixed pivot color."""
    n = integer(vertices, "vertices", 1, 22)
    if not isinstance(edges, list) or len(edges) > n * (n - 1) // 2:
        raise ValueError("supply a list of distinct unordered edges")
    adj = [0] * n
    for pair in edges:
        if not isinstance(pair, list) or len(pair) != 2:
            raise ValueError("each edge must be a two-element array")
        i, j = (integer(x, "endpoint", 0, n - 1) for x in pair)
        if i == j or adj[i] & (1 << j):
            raise ValueError("self-loop or duplicate edge")
        if adj[i] & adj[j]:
            raise ValueError("triangle present")
        adj[i] |= 1 << j
        adj[j] |= 1 << i
    pivot = max(range(n), key=lambda x: adj[x].bit_count())
    neighbors = [i for i in range(n) if adj[pivot] >> i & 1]
    rest = [i for i in range(n) if i != pivot and i not in neighbors]
    # Only rest is enumerated. Gray code changes one color per step.
    free = sum(1 << i for i in rest)
    base = sum((adj[i] & free).bit_count() for i in rest) // 2
    best, side, tested = len(edges) + 1, 0, 0
    for step in range(1 << len(rest)):
        if step:
            v = rest[(step & -step).bit_length() - 1]
            row = adj[v] & free
            delta = 2 * (row & side).bit_count() - row.bit_count()
            base += -delta if side >> v & 1 else delta
            side ^= 1 << v
        tested += 1
        if base >= best:
            continue
        cost, chosen = base, side
        for i in neighbors:
            ones = (adj[i] & side).bit_count()
            zeros = adj[i].bit_count() - ones
            cost += min(ones, zeros)
            if ones < zeros:
                chosen |= 1 << i
        if cost < best:
            best, answer = cost, chosen
            if best == 0:
                break
    colors = [answer >> i & 1 for i in range(n)]
    uncut = [[i, j] for i, j in edges if colors[i] == colors[j]]
    if len(uncut) != best:
        raise ArithmeticError("cut reconstruction mismatch")
    return dict(scope="one supplied simple triangle-free graph", pivot=pivot,
                maximum_degree=len(neighbors), assignments_visited=tested,
                minimum_monochromatic=best, ordered_loss=2 * best,
                maximum_cut=len(edges) - best, colors=colors, monochromatic_edges=uncut)


if __name__ == "__main__":
    import sys, json
    with open(sys.argv[1]) as f:
        print(json.dumps(triangle_cut(**json.load(f)), indent=2))
