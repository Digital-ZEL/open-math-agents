"""Exhaust the maximum-degree-ten branch of the sparse-half problem at order 26."""

from itertools import combinations, combinations_with_replacement, product
from collections import Counter


def value(C, z, fees):
    """Minimum on eight core vertices. Charge each isolate the optimistic maximum five."""
    cost = [0] + [100] * 8
    for (a, b), p in zip(C, fees):
        cost = [
            min(
                cost[k - i - j] + i * p + j * (5 - p) + i * j
                for i in range(min(a, k) + 1)
                for j in range(min(b, k - i) + 1)
            )
            for k in range(9)
        ]
    return min(cost[8 - i] + 5 * i for i in range(min(8, z) + 1))


def neighbors(graph, n):
    adj = [0] * n
    for i, j in graph:
        if not 0 <= i < j < n:
            raise ValueError("invalid edge")
        adj[i] |= 1 << j
        adj[j] |= 1 << i
    if any(adj[i] & adj[j] for i, j in graph):
        raise ValueError("triangle in construction")
    return adj


def witness(adj, left=13, budget=13, chosen=0, start=0):
    if not left:
        return chosen
    for i in range(start, 27 - left):
        cost = (adj[i] & chosen).bit_count()
        if cost <= budget:
            hit = witness(adj, left - 1, budget - cost, chosen | (1 << i), i + 1)
            if hit is not None:
                return hit
    return None


A = 1023


def shapes():
    """Filter sorted complete bipartite components by size, deletions and both five-sets."""
    for l in (0, 1, 2):
        sizes = [(a, b) for a in range(1, 6) for b in range(1, a + 1)]
        for t in range(1, 8):
            for C in combinations_with_replacement(sizes, t):
                z = 15 - l - sum(a + b for a, b in C)
                M = sum(a * b for a, b in C)
                if z < 0 or z + sum(a for a, b in C) > 9 or M < [24, 20, 17][l]:
                    continue
                if any(M - a < [20, 17, 14][l] for a, b in C):
                    continue
                if not all(
                    any(
                        value(C, z, fees) >= 14 and value(C, z, [5 - x for x in fees]) >= 14
                        for fees in product(*(range(6) if j != h else [0] for j in range(t)))
                    )
                    for h in range(t)
                ):
                    continue
                yield l, C, z


def types(groups, left=5):
    """One five-set for each intersection vector with the current cells."""
    if not groups:
        if left == 0:
            yield 0
        return
    g = groups[0]
    for i in range(min(left, g.bit_count()) + 1):
        mask = 0
        for _ in range(i):
            mask |= (g ^ mask) & -(g ^ mask)
        for x in types(groups[1:], left - i):
            yield mask | x


def masks(groups, number):
    if not number:
        yield ()
        return
    for B in types(groups):
        cells = [part for g in groups for part in (g & B, g & ~B) if part]
        for tail in masks(cells, number - 1):
            yield (B,) + tail


def construct(l, C, z):
    # First l vertices are low. The nontrivial components come next, then isolates.
    # Vertices 15..24 form the pivot neighborhood. Vertex 25 is the pivot.
    lows = [15, 240][:l]
    for labels in masks(lows + [A ^ sum(lows)], len(C)):
        core = []
        sides = []
        base = []
        for (a, b), B in zip(C, labels):
            i = l + len(core)
            U = list(range(i, i + a))
            V = list(range(i + a, i + a + b))
            core.extend([B] * a + [A ^ B] * b)
            sides.append((U, V))
            base.extend(product(U, V))
        if l == 2:
            base.append((0, 1))
        choices = []
        for j, H in enumerate(lows):
            for U, V in sides:
                choices.append(
                    [[]] + [[(j, i) for i in T] for T in [U, V] if not H & core[T[0] - l]]
                )
        for extra in product(*choices):
            for leaves in combinations_with_replacement(range(l + 1), z):
                W = lows + core + [A if j == l else A ^ lows[j] for j in leaves]
                E = base + sum(extra, []) + [(j, i) for i, j in enumerate(leaves, 15 - z) if j != l]
                yield W, E


def search(report=False):
    for l, C, z in shapes():
        counts = Counter()
        for W, E in construct(l, C, z):
            counts["all"] += 1
            if len(E) < 24:
                continue
            counts["density"] += 1
            graph = (
                set(E)
                | {(i, j + 15) for i, w in enumerate(W) for j in range(10) if w >> j & 1}
                | {(i, 25) for i in range(15, 25)}
            )
            deg = Counter(x for pair in graph for x in pair)
            if max(deg.values()) > 10:
                continue
            counts["degrees"] += 1
            a = neighbors(graph, 26)
            if any(
                not (a[i] & a[j]) and (i, j) not in graph for i, j in combinations(range(26), 2)
            ):
                continue
            counts["saturated"] += 1
            hit = witness(a)
            if not hit:
                raise ValueError("failed", W, E)
            U = [i for i in range(26) if hit >> i & 1]
            cost = sum((i, j) in graph for i, j in combinations(U, 2))
            if len(U) != 13 or cost > 13:
                raise ValueError("invalid witness")
            counts["witness"] += 1
            yield W, E, U
        if report:
            print(l, C, z, dict(counts))


if __name__ == "__main__":
    print("witnesses", sum(1 for _ in search(True)))
