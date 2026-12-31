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
    require(len(text) == 12 and text[0] == "K" and all(63 <= ord(c) <= 126 for c in text), "graph6")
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


def check_graph(code, word):
    require(len(word) == 48 and all(c in "0123456789abcdef" for c in word), "attachment syntax")
    rows = [[int(word[i : i + 2], 16), int(word[i + 2 : i + 4], 16)] for i in range(0, 48, 4)]
    z = core(code)
    data = edge_anchors(7, 7, z, rows)
    require(data["status"] == "maximal" and data["residuals"] == [48, 48], "maximality or residual")
    graph = [set() for _ in range(28)]
    for i, j in data["edges"]:
        graph[i].add(j)
        graph[j].add(i)
    require(all(len(ns) == 8 for ns in graph), "degrees")
    cycles = {}
    for i, j in data["edges"]:
        outside = set(range(28)) - graph[i] - graph[j]
        e = sum(a in outside and b in outside for a, b in data["edges"])
        c = sum(v in graph[u] for u in graph[i] - {j} for v in graph[j] - {i})
        require(c == e + 1, "four-cycle identity")
        cycles[i, j] = c
    require(cycles[26, 27] == 1 + len(z) and len(z) >= 18, "marked count")
    return tuple(sum(1 << i for i in ns) for ns in graph), cycles


def rank(adj, cycles, e):
    # Break ties in favor of an edge whose two endpoints have unique neighborhoods.
    return cycles[e], all(adj.count(adj[v]) == 1 for v in e)


def decode(line):
    code, word, p, q, mask = line.split()
    adj, cycles = check_graph(code, word)
    x, y, h = int(p), int(q), int(mask, 16)
    require((x, y) in cycles, "alternative edge")
    require(0 <= h < 1 << 28 and h.bit_count() == 14, "subset")
    score = sum(h >> i & 1 and h >> j & 1 for i, j in cycles)
    require(score <= 15, "witness")
    if (x, y) == (26, 27):
        require(any(h >> i & 1 and not h & adj[i] for i in (26, 27)), "isolated endpoint")
    else:
        require(rank(adj, cycles, (x, y)) > rank(adj, cycles, (26, 27)), "strict rank improvement")
        require(score == min(cycles.values()) <= 14, "low cycle witness")
    return code, adj, x, y, h, cycles[26, 27], cycles[x, y], score


def audit():
    records = [decode(line) for line in (ROOT / "terminal.txt").read_text().splitlines()]
    require(bool(records), "empty terminal file")
    return records


if __name__ == "__main__":
    data = audit()
    print(len(data), "maximal regular assignments with endpoint certificates and sparse halves")
    print("Marked, replacement, half cost", sorted(Counter(t[-3:] for t in data).items()))
