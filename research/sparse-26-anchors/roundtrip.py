"""Independently split each audited graph and search for another sparse half."""
from collections import Counter
from pathlib import Path

from check_witnesses import decode, require
from edge_anchors import edge_anchors, split_edge
from neighborhood_half import neighborhood_half


def run():
    counts = Counter()
    checks = 0
    with Path("terminal.txt").open() as f:
        for line in f:
            n, m, edges, half, _ = decode(line)
            data, order = split_edge(26, edges, [24, 25])
            require(order == list(range(26)), "labeling")
            rebuilt = edge_anchors(**data)
            require(rebuilt["edges"] == edges and rebuilt["status"] == "maximal", "reconstruction")
            require(rebuilt["residuals"][0] == m, "residual")
            r = neighborhood_half(26, edges)
            require(r["status"] == "witness", "new search")
            group = set(r["subset"])
            cost = sum(group.issuperset(edge) for edge in edges)
            require(len(group) == 13 and cost == r["edges"] <= 13, "witness")
            counts[n, m, r["subset"] != half] += 1
            checks += r["checks"]
    print("Rebuilt and searched", sum(counts.values()), "assignments")
    print("Residual subsets checked", checks)
    print("Core order, residual edges, matching witness, different witness")
    for n, m in sorted({key[:2] for key in counts}):
        print(n, m, counts[n, m, False], counts[n, m, True])


if __name__ == "__main__":
    run()
