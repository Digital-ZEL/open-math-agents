"""Exact best one-center cut move on a triangle-free graph."""


def cut_flips(vertices, edges, side):
    """Minimize internal edges, then imbalance, over one center and any crossing neighbors."""
    n = vertices
    if type(n) is not int or n < 1:
        raise ValueError("vertices must be a positive integer")
    if type(side) is not list or any(type(i) is not int or not 0 <= i < n for i in side):
        raise ValueError("side must list zero-based vertices")
    left = set(side)
    if len(left) != len(side):
        raise ValueError("duplicate vertex in side")
    if type(edges) is not list:
        raise ValueError("expected an edge list")
    adj = [set() for _ in range(n)]
    for pair in edges:
        if (
            type(pair) is not list
            or len(pair) != 2
            or any(type(i) is not int or not 0 <= i < n for i in pair)
        ):
            raise ValueError("expected zero-based pairs")
        u, v = pair
        if u == v or u in adj[v] or not adj[u].isdisjoint(adj[v]):
            raise ValueError("expected a simple triangle-free graph")
        adj[u].add(v)
        adj[v].add(u)

    def score(group):
        return (sum((i in group) == (j in group) for i, j in edges), abs(n - 2 * len(group)))

    initial = score(left)
    best, center, count = initial, None, 0
    delta = [1 if i not in left else -1 for i in range(n)]
    margin = [sum(-delta[i] * delta[j] for j in adj[i]) for i in range(n)]
    for i in range(n):
        # Crossing leaves are independent. Subtract two per flipped spoke
        # because the single-vertex margins counted that edge twice.
        moves = sorted(margin[j] - 2 for j in adj[i] if delta[i] != delta[j])
        cost = initial[0] + margin[i]
        for k in range(len(moves) + 1):
            if k:
                cost += moves[k - 1]
            value = (cost, abs(n - 2 * (len(left) + delta[i] * (1 - k))))
            if value < best:
                best, center, count = value, i, k
    flipped = []
    if center is not None:
        leaves = sorted((margin[j], j) for j in adj[center] if delta[center] != delta[j])
        flipped = [center] + [j for _, j in leaves[:count]]
    result = left.symmetric_difference(flipped)
    if score(result) != best:
        raise ArithmeticError("cut witness failed")
    return dict(
        status="improved" if flipped else "locally_optimal",
        loss=initial[0],
        imbalance=initial[1],
        new_loss=best[0],
        new_imbalance=best[1],
        center=center,
        flipped=flipped,
        new_side=sorted(result),
        scope="One center and any subset of its crossing neighbors, or no change. Local optimality need not be global.",
    )
