"""Independently decode the catalogue and find and recount a witness in every terminal graph."""

from collections import Counter
from hashlib import sha256
from itertools import combinations
import json
from pathlib import Path
import sys
import tarfile
from cut_flips import cut_flips

ARCHIVE = "0424c19d8a4b00eb449b4c148d27ff38e53a9f1348850451d925b9312f6f7215"


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def graph(code, n):
    require(len(code) == 1 + (n * (n - 1) // 2 + 5) // 6 and ord(code[0]) == n + 63, "graph6 order")
    require(all(63 <= ord(x) <= 126 for x in code), "graph6 alphabet")
    bits = "".join(f"{ord(c)-63:06b}" for c in code[1:])
    pairs = ((i, j) for j in range(n) for i in range(j))
    return {p for p, bit in zip(pairs, bits) if bit == "1"}


def neighbors(edges, n):
    adj = [set() for _ in range(n)]
    for i, j in edges:
        require(0 <= i < j < n, "malformed edge")
        adj[i].add(j)
        adj[j].add(i)
    require(all(adj[i].isdisjoint(adj[j]) for i, j in edges), "triangle")
    return adj


def catalogue(path):
    require(sha256(Path(path).read_bytes()).hexdigest() == ARCHIVE, "catalogue digest")
    with tarfile.open(path, "r:") as archive:

        def read(name):
            return archive.extractfile(name).read().decode("ascii").splitlines()

        large, small = read("minbip23_20x.g6"), read("minbip22_17x.g6")
    require(len(set(large)) == len(large) == 6, "order 23")
    require(len(set(small)) == len(small) == 1076, "order 22")
    for code in large:
        require(max(map(len, neighbors(graph(code, 23), 23))) == 10, "order-23 degree")
    selected = []
    for code in small:
        edges = graph(code, 22)
        deg = sorted(map(len, neighbors(edges, 22)))
        if len(edges) == 67 and deg[-1] <= 7:
            selected.append(deg)
    require(selected == [[6] * 20 + [7] * 2], "order-22 degree sequence")
    print("Catalogue: 6 at order 23, all maximum degree 10. Among 1076 at order 22,")
    print("one has 67 edges and maximum degree at most 7. Degrees: twenty 6 and two 7.")


def witness(adj):
    masks = [sum(1 << v for v in row) for row in adj]

    def visit(start, chosen, size, budget):
        if size == 0:
            return chosen
        for v in range(start, len(masks) - size + 1):
            left = budget - (masks[v] & chosen).bit_count()
            if left >= 0:
                found = visit(v + 1, chosen | (1 << v), size - 1, left)
                if found is not None:
                    return found
        return None

    found = visit(0, 0, 13, 13)
    require(found is not None, "unresolved graph")
    return {i for i in range(len(masks)) if found >> i & 1}


def terminal(line):
    f, s, *masks = line.split()
    cols = list(map(int, masks))
    require(len(cols) == 11 and all(0 < c < 2**15 for c in cols), "column range")
    large, small = graph(f, 15), graph(s, 11)
    require((len(large), len(small)) == (20, 6), "side edge counts")
    edges = large | {(15 + i, 15 + j) for i, j in small}
    edges.update((i, j) for j, c in enumerate(cols, 15) for i in range(15) if c >> i & 1)
    adj = neighbors(edges, 26)
    require(max(map(len, adj)) == 7, "maximum degree")
    for i, j in combinations(range(26), 2):
        require((i, j) in edges or adj[i] & adj[j], "unsaturated graph")
    chosen = witness(adj)
    cost = sum(i in chosen and j in chosen for i, j in edges)
    require(len(chosen) == 13 and cost <= 13, "recount failed")
    job = dict(vertices=26, edges=[list(e) for e in sorted(edges)], side=list(range(15)))
    return cost, job, sorted(chosen)


def audit(path):
    lines = Path(path).read_text().splitlines()
    require(len(lines) == len(set(lines)) == 5668, "terminal count")
    costs, scores = Counter(), Counter()
    example = json.loads(Path("example.json").read_text())
    seen = False
    for line in lines:
        cost, job, chosen = terminal(line)
        costs[cost] += 1
        result = cut_flips(**job)
        scores[result["new_loss"], result["new_imbalance"]] += 1
        if job == example:
            seen = True
            require(result["new_imbalance"] == 2, "example move")
            print("Example witness", chosen, "edges", cost)
    require(seen, "missing example")
    require(costs == {12: 24, 13: 5644}, "witness histogram")
    require(scores == {(26, 4): 5632, (26, 2): 36}, "cut scores")
    print("5668 terminal assignments on", len({s.split()[0] for s in lines}), "larger sides")
    print("First witnesses: 24 with 12 edges, 5644 with 13 edges")
    print("One-center moves: 36 balance improvements, 5632 local optima")


if __name__ == "__main__":
    catalogue(sys.argv[1])
    audit(sys.argv[2])
