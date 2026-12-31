"""Small deficient-set screens at 122 edges, maximum degree nine."""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
import json


def small_covers(q, b, minimum):
    """Count surviving labeled deficient graphs. Keep q in sorted order."""
    f = len(q)
    points = range(f)
    pairs = list(combinations(points, 2))
    counts = [0, 0, 0]
    for edges in combinations(pairs, b):
        graph = [set() for _ in points]
        for i, j in edges:
            graph[i].add(j)
            graph[j].add(i)
        if any(graph[i] & graph[j] for i, j in edges):
            continue
        counts[0] += 1
        missing = [(i, j) for i, j in pairs if j not in graph[i] and not graph[i] & graph[j]]
        demands = [9-q[i]-len(graph[i]) for i in points]
        extra = sum(demands) - (28-f)
        if minimum == 1:
            budget = extra
        else:
            budget = 2*extra-sum(d for v, d in zip(q, demands) if v == 1)
        if budget < 0:
            continue
        counts[1] += 1
        # Each occurrence of a single point either uses another compatible
        # single or consumes at least one unit of the total budget.
        if minimum == 2 and any(
            demands[i] > budget + sum(demands[j] for j in points
                                     if j != i and q[j] == 1 and j not in graph[i])
            for i in points if q[i] == 1
        ):
            continue
        options = []
        for mask in range(1, 1 << f):
            support = {i for i in points if mask >> i & 1}
            if not minimum <= sum(q[i] for i in support) <= 5:
                continue
            if any(support & graph[i] for i in support):
                continue
            cost = len(support)-1
            if minimum == 2:
                cost = 2*cost - sum(q[i] == 1 for i in support)
            if cost < 0:
                raise ArithmeticError("negative cost")
            covered = sum(1 << k for k, (i, j) in enumerate(missing) if i in support and j in support)
            if covered and cost <= budget:
                options.append((cost, covered))

        @lru_cache(None)
        def cover(todo):
            if not todo:
                return 0
            return min((cost + cover(todo & ~bits) for cost, bits in options
                        if bits & (todo & -todo)), default=budget+1)

        counts[2] += cover((1 << len(missing))-1) <= budget
        cover.cache_clear()
    return counts


def audit():
    report = {}
    for f, t, upper in [(4, 1, 2), (4, 2, 2), (5, 2, 6)]:
        for b in range(upper+1):
            key = f"{f}/{t}/{b}"
            report[key] = {"".join(map(str, q)): small_covers(q, b, t)
                           for q in combinations_with_replacement(range(1, 6), f) if sum(q) == 8}
    return report


if __name__ == "__main__":
    print(json.dumps(audit(), indent=2))
