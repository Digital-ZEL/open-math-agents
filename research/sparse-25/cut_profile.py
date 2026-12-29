"""Necessary intersection profiles for one vertex on the larger side of a maximum cut."""
from itertools import combinations


def cut_profile(order, side, edges, max_degree, pivot, hits, min_cross=0, budget=1000000):
    """Return coordinate minima only after exhaustive search. All edges are internal to F."""
    if any(type(v) is not int for v in (order, side, max_degree, pivot, hits, min_cross)):
        raise ValueError("integer graph parameters required")
    if not (4 <= order and order % 2 == 0 and order//2 < side < order and side <= 16):
        raise ValueError("need even order and a strictly larger side of at most 16 vertices")
    s = order-side
    if not (0 <= pivot < side and 1 <= max_degree < order and
            0 <= hits <= s and 0 <= min_cross <= s):
        raise ValueError("invalid pivot, degree or crossing parameter")
    if budget is not None and (type(budget) is not int or budget < 0):
        raise ValueError("budget must be a nonnegative integer or null")
    adj = [set() for _ in range(side)]
    if type(edges) is not list:
        raise ValueError("expected an edge list")
    for pair in edges:
        if type(pair) is not list or len(pair) != 2 or any(
                type(v) is not int or not 0 <= v < side for v in pair):
            raise ValueError("expected zero-based pairs in the larger side")
        a, b = pair
        if a == b or a in adj[b] or adj[a] & adj[b]:
            raise ValueError("expected a simple triangle-free graph")
        adj[a].add(b)
        adj[b].add(a)

    points = range(side)
    floor = order*order//50 + 1
    lower = [max(min_cross, len(row)+1) for row in adj]
    upper = [min(s, max_degree-len(row)) for row in adj]
    values = [None]*side
    count, spent = 0, 0
    least = [hits+1]*side
    greatest = [-1]*side
    meta = dict(scope="necessary projections for the specified pivot and crossing bounds",
                counterexample_floor=floor, opposite_side=s, min_cross=min_cross)
    # Charge the search and every tested subset. No partial extrema escape on exhaustion.
    def charge():
        nonlocal spent
        if budget is not None and spent >= budget:
            raise TimeoutError
        spent += 1

    def search(j):
        nonlocal count
        charge()
        if j == side:
            for base, group in tests:
                charge()
                if base + sum(values[i] for i in group) < floor:
                    return
            count += 1
            for i, v in enumerate(values):
                least[i] = min(least[i], v)
                greatest[i] = max(greatest[i], v)
            return
        i = sequence[j]
        low, high = max(0, lower[i]-(s-hits)), min(hits, upper[i])
        if i == pivot:
            low, high = max(low, hits), min(high, hits)
        for t in adj[i]:
            if values[t] is not None:
                low = max(low, lower[i]+lower[t]-(s-hits)-values[t])
                high = min(high, hits-values[t])
        for v in range(low, high+1):
            values[i] = v
            search(j+1)
        values[i] = None

    feasible = (lower[pivot] <= hits <= upper[pivot] and
                all(l <= u for l, u in zip(lower, upper)))
    if feasible:
        lower[pivot] = upper[pivot] = hits
        sequence = [pivot]
        while len(sequence) < side:
            sequence.append(max((i for i in points if i not in sequence),
                                key=lambda i: (len(adj[i].intersection(sequence)), len(adj[i]))))
        tests = []
        try:
            charge()
            for group in combinations(points, order//2-hits):
                charge()
                base = sum(j in adj[i] for i, j in combinations(group, 2))
                if base < floor:
                    tests.append((base, group))
            tests.sort()
            search(0)
        except TimeoutError:
            return dict(**meta, status="inconclusive", spent=spent, profiles=None,
                        minima=None, maxima=None)
    return dict(**meta, status="survives" if count else "excluded", spent=spent,
                profiles=count, minima=least if count else None, maxima=greatest if count else None)
