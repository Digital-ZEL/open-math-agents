"""Choose a maximum-degree pivot minimizing residual edges in a triangle-free graph."""


def pivot_choice(vertices, edges):
    n = vertices
    if type(n) is not int or not 1 <= n <= 4096 or type(edges) is not list:
        raise ValueError("expected 1 to 4096 vertices and a list of edges")
    adj = [set() for _ in range(n)]
    for pair in edges:
        if type(pair) is not list or len(pair) != 2 or any(type(i) is not int or not 0 <= i < n for i in pair):
            raise ValueError("invalid edge")
        i, j = pair
        if i == j or j in adj[i] or not adj[i].isdisjoint(adj[j]):
            raise ValueError("loop, repeated edge or triangle")
        adj[i].add(j)
        adj[j].add(i)
    deg = list(map(len, adj))
    d = max(deg)
    # N(i) is independent, so its degree sum counts every deleted edge once.
    costs = {i: len(edges)-sum(deg[j] for j in adj[i]) for i in range(n) if deg[i] == d}
    v = min(costs, key=lambda i: (costs[i], i))
    order = [i for i in range(n) if i != v and i not in adj[v]]
    label = {x: j for j, x in enumerate(order)}
    residual = [[label[x], label[y]] for x, y in edges if x in label and y in label]
    weights = [len(adj[x] & adj[v]) for x in order]
    count = 0
    best = None
    for i, j in edges:
        if i in costs and j in costs:
            count += 1
            candidate = (costs[i]+costs[j], min(i, j), max(i, j))
            if best is None or candidate < best:
                best = candidate
    certificate = None
    if best is not None:
        total, x, y = best
        outside = sorted(set(range(n))-adj[x]-adj[y])
        degree_sum = sum(deg[z] for z in outside)
        if degree_sum != total or len(outside) != n-2*d:
            raise ArithmeticError("pair identity failed")
        certificate = dict(endpoints=[x, y], outside=outside, degree_sum=degree_sum,
                           residual_sum=total, cap=d*(n-2*d), deficit=d*(n-2*d)-total)
    return dict(degree=d, pivot=v, residual_edges=costs[v], residual_labels=order,
                residual=residual, weights=weights, max_pairs=count, pair=certificate,
                costs=[[i, c] for i, c in costs.items()],
                scope="Minimum over maximum-degree pivots. No saturation or sparse-half claim.")
