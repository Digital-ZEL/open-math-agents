"""Reconstruct the four exceptional records, their marked isomorphisms and sparse halves."""

from itertools import combinations
from pathlib import Path
import json
from edge_anchors import edge_anchors

ROOT = Path(__file__).resolve().parent
CORES = (ROOT / "core10.txt").read_text().splitlines()
CASES = (11, 20, 21, 22, 30, 31, 40)


def require(ok, reason):
    if not ok:
        raise ValueError(reason)


def core(index):
    require(0 <= index < len(CORES), "index")
    s = CORES[index]
    require(len(s) == 9 and s[0] == "I" and all(63 <= ord(ch) <= 126 for ch in s), "graph6")
    bits = "".join(f"{ord(ch)-63:06b}" for ch in s[1:])
    require(bits[45:] == "000", "padding")
    g = [set() for _ in range(10)]
    for j in range(10):
        for i in range(j):
            if bits[j * (j - 1) // 2 + i] == "1":
                g[i].add(j)
                g[j].add(i)
    order = []
    while len(order) < 10:
        def priority(i):
            before = bool(order and len(g[order[0]]) >= 5 and i not in g[order[0]])
            return before, len(g[i].intersection(order)), len(g[i]), -i
        order.append(max(set(range(10)) - set(order), key=priority))
    return [[i, j] for i, j in combinations(range(10), 2) if order[i] in g[order[j]]]


def edges(g):
    return [[i, j] for i, j in combinations(range(28), 2) if g[i] >> j & 1]


def decode(row):
    index = row["core"]
    data = edge_anchors(8, 8, core(index), row["rows"])
    require(data["status"] == "maximal" and data["maximum_degree"] == 9
            and len(data["edges"]) == 124 and data["residuals"] == [44, 44], "graph")
    g = [0] * 28
    for i, j in data["edges"]:
        g[i] |= 1 << j
        g[j] |= 1 << i
    perm = row["to_example"]
    reference = json.loads((ROOT / "four.json").read_text())
    require(sorted(perm) == list(range(28)) and perm[26:] == [26, 27], "permutation")
    mapped = sorted(sorted([perm[i], perm[j]]) for i, j in data["edges"])
    require(mapped == reference["edges"], "marked isomorphism")
    h = set(row["half"])
    require(len(h) == 14 and h <= set(range(28)), "half")
    require(any(v in h and not any(g[v] >> i & 1 for i in h) for v in (26, 27)), "isolation")
    require(sum(i in h and j in h for i, j in data["edges"]) == 14, "witness")
    return index, tuple(g)


def records():
    rows = json.loads((ROOT / "terminal.json").read_text())
    data = [decode(r) for r in rows]
    require(len(set(data)) == len(data) == 4 and data == sorted(data), "assignment order")
    # Check every six-set, without sorting by its fees.
    g = data[0][1]
    full = [i for i, m in enumerate(g) if m.bit_count() == 9]
    scores = []
    for x in full:
        for y in full:
            if not g[x] >> y & 1:
                continue
            a = g[x] ^ (1 << y)
            b = [v for v in range(28) if v != x and g[y] >> v & 1]
            scores.extend(sum((a & g[v]).bit_count() for v in take)
                          for take in combinations(b, 6))
    require(len(scores) == 192 * 28 and min(scores) >= 16, "neighborhood obstruction")
    return data
