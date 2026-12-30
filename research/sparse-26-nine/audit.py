"""Decode every terminal assignment independently, then count ordinary edges."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import json
import sys


def require(test, label):
    if not test:
        raise ValueError(label)


def decode(line, m):
    fields = list(map(int, line.split()))
    require(len(fields) == 26, "record length")
    rows, columns, witness = fields[:16], fields[16:25], fields[-1]
    require(all(0 <= mask < 1 << 16 for mask in rows + columns), "mask range")
    require(0 < witness < 1 << 26, "witness range")
    adj = [{j for j in range(16) if mask >> j & 1} for mask in rows]
    require(all(i not in row and all(i in adj[j] for j in row)
                for i, row in enumerate(adj)), "residual adjacency")
    require(sum(map(len, adj)) == 2*m, "residual edge count")
    for owner, mask in enumerate(columns, 16):
        col = {i for i in range(16) if mask >> i & 1}
        adj.append(col | {25})
        for i in col:
            adj[i].add(owner)
    adj.append(set(range(16, 25)))
    require(max(map(len, adj)) == 9, "maximum degree")
    edges = []
    for i, j in combinations(range(26), 2):
        if j in adj[i]:
            require(adj[i].isdisjoint(adj[j]), "triangle")
            edges.append([i, j])
        else:
            require(adj[i] & adj[j], "unsaturated pair")
    half = {v for v in range(26) if witness >> v & 1}
    count = sum(i in half and j in half for i, j in edges)
    require(len(half) == 13 and count <= 13, "invalid sparse half")
    return count, sorted(half), edges


def audit(path, m):
    counts = Counter()
    with Path(path).open() as source:
        for line in source:
            cost, _, _ = decode(line, m)
            counts[cost] += 1
    return sorted(counts.items())


if __name__ == "__main__":
    print(json.dumps(audit(sys.argv[1], int(sys.argv[2]))))
