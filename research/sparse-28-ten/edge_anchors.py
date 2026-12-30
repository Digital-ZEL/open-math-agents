"""Compress and reconstruct a maximal triangle-free graph at a marked edge."""
from itertools import combinations


def _adjacency(n, edges):
    if type(n) is not int or not 0 <= n <= 512 or type(edges) is not list:
        raise ValueError("expected 0 to 512 vertices and a list of edges")
    adj = [set() for _ in range(n)]
    for pair in edges:
        if type(pair) is not list or len(pair) != 2 or any(
            type(i) is not int or not 0 <= i < n for i in pair
        ):
            raise ValueError("invalid edge")
        i, j = pair
        if i == j or j in adj[i] or adj[i] & adj[j]:
            raise ValueError("loop, repeated edge or triangle")
        adj[i].add(j)
        adj[j].add(i)
    return adj


def split_edge(vertices, edges, anchors):
    """Return the compressed input and the original labels in reconstruction order."""
    adj = _adjacency(vertices, edges)
    if (type(anchors) is not list or len(anchors) != 2
            or any(type(i) is not int or not 0 <= i < vertices for i in anchors)
            or anchors[1] not in adj[anchors[0]]):
        raise ValueError("anchors must be the endpoints of an edge")
    x, y = anchors
    if any(j not in adj[i] and not adj[i] & adj[j] for i, j in combinations(range(vertices), 2)):
        raise ValueError("a maximal triangle-free graph is required")
    left, right = sorted(adj[y]-{x}), sorted(adj[x]-{y})
    core = sorted(set(range(vertices))-adj[x]-adj[y])
    interior = [[i, j] for i, j in combinations(range(len(core)), 2) if core[j] in adj[core[i]]]
    rows = [[sum(1 << i for i, u in enumerate(side) if u in adj[v])
             for side in (left, right)] for v in core]
    data = dict(left=len(left), right=len(right), core_edges=interior, rows=rows)
    return data, core+left+right+[x, y]


def edge_anchors(left, right, core_edges, rows):
    """Each row gives two bit masks into the left and right independent sets."""
    if (any(type(s) is not int or s < 0 for s in (left, right)) or type(rows) is not list
            or left+right+len(rows)+2 > 512):
        raise ValueError("expected nonnegative side sizes and at most 512 vertices in all")
    z = len(rows)
    a, b = range(z, z+left), range(z+left, z+left+right)
    x, y = b.stop, b.stop+1
    adj = _adjacency(z, core_edges)+[set() for _ in range(left+right+2)]

    def link(i, j):
        if not adj[i].isdisjoint(adj[j]):
            raise ValueError("row masks create a triangle")
        adj[i].add(j)
        adj[j].add(i)

    link(x, y)
    for i in a:
        link(i, y)
    for i in b:
        link(i, x)
    for i, row in enumerate(rows):
        if type(row) is not list or len(row) != 2:
            raise ValueError("each row needs two masks")
        for mask, side in zip(row, (a, b)):
            if type(mask) is not int or not 0 <= mask < 1 << len(side):
                raise ValueError("mask outside side")
            for j, u in enumerate(side):
                if mask >> j & 1:
                    link(i, u)
    cross = 0
    for i in a:
        for j in b:
            if adj[i].isdisjoint(adj[j]):
                link(i, j)
                cross += 1
    missing = next(([i, j] for i, j in combinations(range(y+1), 2)
                    if j not in adj[i] and adj[i].isdisjoint(adj[j])), None)
    edges = [[i, j] for i in range(y+1) for j in sorted(adj[i]) if i < j]
    residuals = [sum(i not in adj[v] and j not in adj[v] for i, j in edges) for v in (x, y)]
    degree_sum = sum(len(adj[i]) for i in range(z))
    if sum(residuals) != degree_sum:
        raise ArithmeticError("anchor degree identity failed")
    return dict(vertices=y+1, edges=edges, anchors=[x, y], residuals=residuals,
                core_degree_sum=degree_sum, cross_edges=cross, maximum_degree=max(map(len, adj)),
                status="maximal" if missing is None else "infeasible", uncovered_pair=missing,
                scope="The rows and core are fixed. Maximality forces all cross edges. No half claim.")
