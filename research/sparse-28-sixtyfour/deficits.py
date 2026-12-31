"""Recheck the deficit bound using only the included triangle-free catalogue."""

from itertools import combinations
from pathlib import Path


def decode(line):
    if len(line) != 9 or line[0] != "I":
        raise ValueError("order ten required")
    g = [0] * 10
    pairs = ((i, j) for j in range(1, 10) for i in range(j))
    for t, (i, j) in enumerate(pairs):
        if (ord(line[1 + t // 6]) - 63) >> (5 - t % 6) & 1:
            g[i] |= 1 << j
            g[j] |= 1 << i
    return g


def subgraphs(g):
    """Delete zero or more isolated vertices and relabel the remainder."""
    if any(row.bit_count() > 4 for row in g):
        return
    order = sorted(range(10), key=lambda v: not g[v])
    for n in range(max(7, sum(bool(row) for row in g)), 11):
        keep = order[:n]
        yield [sum(1 << j for j, v in enumerate(keep) if g[u] >> v & 1) for u in keep]


def extensions(g):
    n = len(g)
    allowed = [i for i in range(n) if g[i].bit_count() < 4]
    for size in range(min(4, len(allowed)) + 1):
        for neighbors in combinations(allowed, size):
            mask = sum(1 << v for v in neighbors)
            if not any(g[v] & mask for v in neighbors):
                yield [row | ((mask >> v & 1) << n) for v, row in enumerate(g)] + [mask]


def check_graph(g, stats):
    n = len(g)
    record = stats[str(n)]
    record["visited"] += 1
    limits = [[] for _ in g]
    room = []
    for subset in combinations(range(n), 5):
        mask = sum(1 << v for v in subset)
        edges = sum((g[v] & mask).bit_count() for v in subset) // 2
        if not edges:
            return
        for v in subset:
            limits[v].append(len(room))
        room.append(edges - 1)
    record["no_independent_five"] += 1

    # Starting with weight three, lower individual weights by at most two.
    # At n=13 even one decrement must be impossible.
    def place(start, left):
        if not left:
            return True
        for v in range(start, n):
            cap = min(left, 2, min(room[s] for s in limits[v]))
            for amount in range(1, cap + 1):
                for s in limits[v]:
                    room[s] -= amount
                if place(v + 1, left - amount):
                    return True
                for s in limits[v]:
                    room[s] += amount
        return False

    if place(0, max(1, 13 - n)):
        raise ValueError(f"possible violation at size {n} with adjacency masks {g}")
    if 10 <= n < 13:
        for h in extensions(g):
            check_graph(h, stats)


def audit():
    stats = {str(n): dict(visited=0, no_independent_five=0) for n in range(7, 14)}
    cores = Path(__file__).with_name("core10.txt").read_text().splitlines()
    if len(cores) != 12172:
        raise ValueError("catalogue size")
    for line in cores:
        for g in subgraphs(decode(line)):
            check_graph(g, stats)
    return stats


if __name__ == "__main__":
    import json

    print(json.dumps(audit(), indent=2))
