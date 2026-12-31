"""Reconstruct the marked graphs and check the certificates without a generator."""

from collections import Counter
from itertools import combinations
from pathlib import Path
from edge_anchors import edge_anchors

ROOT = Path(__file__).resolve().parent


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def core(text):
    require(
        len(text) == 12 and text[0] == "K" and all(63 <= ord(c) <= 126 for c in text), "graph6"
    )
    data = "".join(f"{ord(c)-63:06b}" for c in text[1:])
    graph = [set() for _ in range(12)]
    for (i, j), flag in zip(((i, j) for j in range(12) for i in range(j)), data, strict=True):
        if flag == "1":
            graph[i].add(j)
            graph[j].add(i)
    order = []
    todo = set(range(12))
    while todo:
        v = max(todo, key=lambda i: (len(graph[i].difference(todo)), len(graph[i]), -i))
        todo.remove(v)
        order.append(v)
    return [[i, j] for i, j in combinations(range(12), 2) if order[i] in graph[order[j]]]


def inspect(delta, code, word):
    require(
        delta in (1, 2) and len(word) == 48 and all(c in "0123456789abcdef" for c in word),
        "record syntax",
    )
    rows = [[int(word[i : i + 2], 16), int(word[i + 2 : i + 4], 16)] for i in range(0, 48, 4)]
    z = core(code)
    result = edge_anchors(7, 7, z, rows)
    require(
        result["status"] == "maximal"
        and result["maximum_degree"] == 8
        and len(result["edges"]) == 111,
        "graph",
    )
    require(
        result["residuals"] == [49 - delta, 47 + delta]
        and result["cross_edges"] == len(z) >= 20 - delta,
        "marked edge",
    )
    g = [0] * 28
    for i, j in result["edges"]:
        g[i] |= 1 << j
        g[j] |= 1 << i
    require(all(g[i].bit_count() == 8 for i in [*range(12), 26, 27]), "outside degrees")
    costs = {}
    for i, j in result["edges"]:
        if g[i].bit_count() != 8 or g[j].bit_count() != 8:
            continue
        h = (g[i] | g[j]) ^ ((1 << i) | (1 << j))
        require(h.bit_count() == 14, "neighborhood half")
        costs[i, j] = sum((g[v] & h).bit_count() for v in range(28) if h >> v & 1) // 2
    x, y = min(costs, key=costs.get)
    h = (g[x] | g[y]) ^ ((1 << x) | (1 << y))
    require(costs[x, y] <= 13, "missing witness")
    return delta, code, tuple(g), h, len(z), costs[x, y]


def audit():
    records = []
    for line in (ROOT / "terminal.txt").read_text().splitlines():
        d, code, word, h = line.split()
        row = inspect(int(d), code, word)
        require(int(h, 16) == row[3], "half mismatch")
        records.append(row)
    require(Counter(r[0] for r in records) == {1: 154, 2: 7}, "terminal partition")
    return records
