"""Independent reconstruction and witness verification for the degree-nine search."""

from functools import lru_cache
from itertools import combinations
from audit import ROOT, require
from edge_anchors import edge_anchors

CORES = (ROOT / "core10.txt").read_text().splitlines()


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


def nodes(s):
    while s:
        t = s & -s
        yield t.bit_length() - 1
        s -= t


def witness(g):
    """Keep eight neighbors at one end, then the cheapest six at the other."""
    full = sum(1 << k for k, x in enumerate(g) if x.bit_count() == 9)
    for i in nodes(full):
        for j in nodes(g[i] & full & ((1 << i) - 1)):
            a = g[i] ^ (1 << j)
            b = g[j] ^ (1 << i)
            costs = sorted(((g[z] & a).bit_count(), z) for z in nodes(b))
            if sum(x for x, _ in costs[:6]) <= 15:
                return a + sum(1 << z for _, z in costs[:6])
    raise ValueError("no eight-plus-six witness")


def decode(line):
    key, ix, word, mask = line.split()
    d, i, h = int(key), int(ix), int(mask, 16)
    require(
        d in (1, 2) and len(word) == 40 and all(c in "0123456789abcdef" for c in word),
        "record syntax",
    )
    rows = [[int(word[k : k + 2], 16), int(word[k + 2 : k + 4], 16)] for k in range(0, 40, 4)]
    z = core(i)
    r = edge_anchors(8, 8, z, rows)
    require(
        r["status"] == "maximal" and r["maximum_degree"] == 9 and len(r["edges"]) == 125, "graph"
    )
    require(
        r["residuals"] == [46 - d, 44 + d] and r["cross_edges"] == 18 + len(z) >= 22, "marked edge"
    )
    g = [0] * 28
    for a, b in r["edges"]:
        g[a] |= 1 << b
        g[b] |= 1 << a
    require(all(g[k].bit_count() == 9 for k in [*range(10), 26, 27]), "outside degrees")
    require(0 <= h < 1 << 28 and h.bit_count() == 14 and h == witness(g), "half mask")
    score = sum(1 for a, b in r["edges"] if h >> a & 1 and h >> b & 1)
    require(score <= 15, "induced edges")
    return d, i, tuple(g), h, len(z), score


def records():
    for line in (ROOT / "terminal9.txt").read_text().splitlines():
        yield decode(line)
