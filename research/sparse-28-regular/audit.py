"""Reconstruct labeled graphs, check a better edge and a sparse half in each."""

from collections import Counter
from itertools import combinations
from pathlib import Path
from functools import lru_cache
from edge_anchors import edge_anchors

ROOT = Path(__file__).resolve().parent
CORES = (ROOT / "core10.txt").read_text().splitlines()


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


@lru_cache(None)
def core(index):
    require(0 <= index < len(CORES), "core index")
    text = CORES[index]
    require(len(text) == 9 and text[0] == "I" and all(63 <= ord(c) <= 126 for c in text), "graph6")
    bits = "".join(f"{ord(c)-63:06b}" for c in text[1:])
    require(bits[45:] == "000", "nonzero padding")
    graph = [set() for _ in range(10)]
    for (i, j), bit in zip(((i, j) for j in range(10) for i in range(j)), bits):
        if bit == "1":
            graph[i].add(j)
            graph[j].add(i)
    order = []
    todo = set(range(10))
    while todo:
        nxt = max(todo, key=lambda i: (len(graph[i].difference(todo)), len(graph[i]), -i))
        order.append(nxt)
        todo.remove(nxt)
    return [[i, j] for i, j in combinations(range(10), 2) if order[j] in graph[order[i]]]


def decode(line):
    key, hexrows, p, q, subset = line.split()
    i, x, y, h = int(key), int(p), int(q), int(subset, 16)
    require(len(hexrows) == 40 and all(c in "0123456789abcdef" for c in hexrows), "mask syntax")
    rows = [[int(hexrows[j : j + 2], 16), int(hexrows[j + 2 : j + 4], 16)] for j in range(0, 40, 4)]
    data = edge_anchors(8, 8, core(i), rows)
    require(data["status"] == "maximal" and data["residuals"] == [45, 45], "maximality or residual")
    graph = [set() for _ in range(28)]
    for a, b in data["edges"]:
        graph[a].add(b)
        graph[b].add(a)
    require(all(len(ns) == 9 for ns in graph), "regularity")
    require(0 <= x < y < 28 and y in graph[x], "alternative edge")

    def outside(a, b):
        z = set(range(28)).difference(graph[a], graph[b])
        require(len(z) == 10, "outside order")
        return sum(u in z and v in z for u, v in data["edges"])

    before = outside(26, 27)
    after = outside(x, y)
    require(after > before and before == len(core(i)), "strict improvement")
    require(0 <= h < 1 << 28 and h.bit_count() == 14, "subset")
    score = sum((h >> u & 1) and (h >> v & 1) for u, v in data["edges"])
    require(score <= 14, "supplied half exceeds fourteen edges")
    return i, tuple(sum(1 << v for v in ns) for ns in graph), x, y, h, before, after, score


def records():
    return [decode(line) for line in (ROOT / "terminal.txt").read_text().splitlines()]


def audit():
    items = records()
    require(len(CORES) == 12172 and len(items) == 1729, "counts")
    expected = Counter({9: 146, 10: 748, 11: 228, 12: 353, 13: 186, 14: 68})
    require(Counter(r[-1] for r in items) == expected, "witness distribution")
    require(max(r[-3] for r in items) == 16 and min(r[-2] for r in items) == 17, "outside extrema")
    return items


if __name__ == "__main__":
    data = audit()
    print(len(data), "regular assignments, strict edge improvements and recounted witnesses")
    print("Induced edges", sorted(Counter(r[-1] for r in data).items()))
