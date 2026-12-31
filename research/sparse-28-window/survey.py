"""Optimize independently by deleting six vertices from each residual."""

from collections import Counter
from itertools import combinations
import json
from audit import ROOT, audit, require


def minimum(adj, root):
    # Drop six vertices of the nineteen. Their degree sum minus the
    # edges counted twice is exactly the loss from the 48 residual edges.
    residual = [i for i in range(28) if i != root and not adj[root] >> i & 1]
    require(len(residual) == 19, "wrong residual size")
    mask = sum(1 << i for i in residual)
    degrees = [(a & mask).bit_count() for a in adj]
    require(sum(degrees[i] for i in residual) == 96, "wrong residual degree sum")
    best = 48
    for group in combinations(residual, 6):
        lost = 0
        removed = 0
        for i in group:
            lost += degrees[i] - (adj[i] & removed).bit_count()
            removed |= 1 << i
        best = min(best, 48 - lost)
    return best


def survey(records):
    costs = Counter()
    failures = []
    for code, adj, x, y, h, before, after, price in records:
        left = minimum(adj, 26)
        right = minimum(adj, 27)
        costs[before, left, right] += 1
        if min(left, right) >= 16:
            failures.append(
                dict(core=code, adjacency=list(adj), marked=before, better=after, sparse=price)
            )
    return dict(minima=[[*key, value] for key, value in sorted(costs.items())], both_fail=failures)


if __name__ == "__main__":
    result = survey(audit())
    require(result == json.loads((ROOT / "survey.json").read_text()), "endpoint survey changed")
    print("Marked count, endpoint minima, assignments", result["minima"])
    print(len(result["both_fail"]), "assignments with neither endpoint isolated below 16")
