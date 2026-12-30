"""Find a sparse half containing the neighbors of a maximum-degree vertex."""
from itertools import combinations
from edge_anchors import _adjacency


def neighborhood_half(vertices, edges, budget=None, max_checks=200000):
    """Try maximal-degree neighborhoods without the pivot, in increasing codegree order."""
    n = vertices
    adj = _adjacency(n, edges)
    if n < 2 or n % 2:
        raise ValueError("positive even order required")
    if budget is None:
        budget = n*n//50
    if any(type(x) is not int or x < 0 for x in (budget, max_checks)):
        raise ValueError("nonnegative integer budgets required")
    k = n//2
    d = max(map(len, adj))
    result = dict(degree=d, budget=budget, checks=0, pivot=None, subset=None, edges=None,
                  scope="Only maximum-degree neighborhoods, excluding their pivot. "
                        "If a neighborhood has more than half the vertices, take a subset.")

    def witness(v, group):
        half = set(group)
        count = sum(i in half and j in half for i, j in edges)
        if len(half) != k or count > budget or v in half:
            raise ArithmeticError("witness recount failed")
        return dict(result, status="witness", pivot=v, subset=sorted(half), edges=count)

    for v, neighbors in enumerate(adj):
        if len(neighbors) != d:
            continue
        if d >= k:
            return witness(v, sorted(neighbors)[:k])
        weights = {i: len(neighbors & adj[i]) for i in range(n) if i != v and i not in neighbors}
        order = sorted(weights, key=lambda i: (weights[i], i))
        r = k-d
        if sum(weights[i] for i in order[:r]) > budget:
            continue
        for extra in combinations(order, r):
            if result["checks"] >= max_checks:
                return dict(result, status="inconclusive")
            result["checks"] += 1
            cost = sum(weights[i] for i in extra)
            if cost <= budget:
                cost += sum(j in adj[i] for i, j in combinations(extra, 2))
                if cost <= budget:
                    return witness(v, neighbors.union(extra))
    return dict(result, status="no_neighborhood_witness")
