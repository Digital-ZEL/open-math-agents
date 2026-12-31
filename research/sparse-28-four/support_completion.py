"""Complete a triangle-free graph from the neighborhoods of all deficient vertices."""

from itertools import combinations
from math import comb
from edge_anchors import _adjacency


def support_completion(degree, deficient_edges, supports, max_nodes=10000):
    """Full vertices come last, in the given order. A stopped search proves nothing."""
    if type(degree) is not int or not 1 <= degree <= 27:
        raise ValueError("expected an integer degree from 1 through 27")
    if type(max_nodes) is not int or not 0 <= max_nodes <= 1000000:
        raise ValueError("expected max_nodes from 0 through 1000000")
    if type(supports) is not list or not 1 <= len(supports) <= 27:
        raise ValueError("expected one to 27 lists of deficient neighbors")
    f = 28 - len(supports)
    low = _adjacency(f, deficient_edges)
    adj = low + [set() for _ in supports]
    full = range(f, 28)
    for i, group in enumerate(supports, f):
        if (type(group) is not list or any(type(j) is not int or not 0 <= j < f for j in group)
                or len(set(group)) != len(group)):
            raise ValueError("invalid support")
        for j in group:
            if adj[i] & adj[j]:
                raise ValueError("support must be independent")
            adj[i].add(j)
            adj[j].add(i)
    if any(len(adj[i]) >= degree for i in range(f)):
        raise ValueError("an indicated deficient vertex is not deficient")
    deficit = [degree - len(adj[i]) for i in range(f)]
    weights = [sum(deficit[j] for j in adj[i]) for i in full]
    forced = 3 * min(weights) > sum(deficit)
    can = [v.copy() for v in adj]
    for i, j in combinations(full, 2):
        if set(supports[i - f]).isdisjoint(supports[j - f]):
            can[i].add(j)
            can[j].add(i)
            if forced:
                adj[i].add(j)
                adj[j].add(i)
    visited = 0
    exhausted = False

    def visit(g, room):
        nonlocal visited, exhausted
        if visited == max_nodes:
            exhausted = True
            return None
        visited += 1
        while True:
            change = False
            for i in full:
                if len(g[i]) > degree or len(room[i]) < degree or not g[i] <= room[i]:
                    return None
                for j in room[i] - g[i]:
                    if len(g[i]) == degree or g[i] & g[j]:
                        room[i].remove(j)
                        room[j].remove(i)
                        change = True
                    elif len(room[i]) == degree or not room[i] & room[j]:
                        g[i].add(j)
                        g[j].add(i)
                        change = True
            for i, j in combinations(range(28), 2):
                if j in g[i]:
                    if g[i] & g[j]:
                        return None
                elif j not in room[i]:
                    common = room[i] & room[j]
                    if not common:
                        return None
                    if len(common) == 1:
                        v = next(iter(common))
                        for u in (i, j):
                            if v not in g[u]:
                                g[u].add(v)
                                g[v].add(u)
                                change = True
            if not change:
                break
        pending = [i for i in full if len(g[i]) < degree]
        if not pending:
            return g
        i = min(pending, key=lambda v: comb(len(room[v]) - len(g[v]), degree - len(g[v])))
        for neighbors in combinations(room[i] - g[i], degree - len(g[i])):
            copy = [r.copy() for r in g]
            for v in neighbors:
                copy[v].add(i)
                copy[i].add(v)
            answer = visit(copy, [r.copy() for r in room])
            if answer is not None or exhausted:
                return answer
        return None

    graph = visit(adj, can)
    edges = None
    if graph is not None:
        edges = [[i, j] for i, j in combinations(range(28), 2) if j in graph[i]]
        checked = _adjacency(28, edges)
        if (checked != graph or any(len(checked[i]) != degree for i in full)
                or any(j not in checked[i] and not checked[i] & checked[j]
                       for i, j in combinations(range(28), 2))):
            raise ArithmeticError("invalid completion")
    return dict(status="inconclusive" if exhausted else "completed" if graph else "excluded",
                visited=visited, deficient_vertices=f, deficit=sum(deficit),
                minimum_weight=min(weights), disjointness_forced_by_weight=forced,
                edges=edges, scope="One fixed support list on 28 vertices. No sparse-half conclusion.")
