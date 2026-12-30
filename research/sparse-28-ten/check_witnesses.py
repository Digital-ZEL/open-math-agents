"""Decode the anchor records using ordinary sets and count the induced edges."""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import hashlib
import json


def require(ok, message):
    if not ok:
        raise ValueError(message)


@lru_cache(None)
def stream(order):
    return Path(__file__).with_name(f"core{order}.txt").read_text().splitlines()


@lru_cache(None)
def core(order, index):
    codes = stream(order)
    require(0 <= index < len(codes), "core index")
    code = codes[index]
    require(ord(code[0])-63 == order and all(63 <= ord(c) <= 126 for c in code), "graph6")
    bits = "".join(f"{ord(c)-63:06b}" for c in code[1:])
    pairs = [(i, j) for j in range(order) for i in range(j)]
    require(len(bits) == 6*((len(pairs)+5)//6) and "1" not in bits[len(pairs):], "graph6 size")
    adj = [set() for _ in range(order)]
    for (i, j), bit in zip(pairs, bits):
        if bit == "1":
            adj[i].add(j)
            adj[j].add(i)
    labels = []
    remaining = set(range(order))
    while remaining:
        i = max(remaining, key=lambda u: (len(adj[u].intersection(labels)), len(adj[u]), -u))
        labels.append(i)
        remaining.remove(i)
    return [(i, j) for i, j in pairs if labels[j] in adj[labels[i]]]


def decode(line):
    tag, order, target, index, data, witness = line.split()
    n, m = int(order), int(target)
    require(tag == "T" and n in (8, 9) and 32 <= m <= (40 if n == 8 else 44) and len(data) == 6*n, "header")
    adj = [set() for _ in range(28)]

    def link(i, j):
        require(i != j and j not in adj[i], "duplicate or loop")
        adj[i].add(j)
        adj[j].add(i)

    for i, j in core(n, int(index)):
        link(i, j)
    p = 17
    left, right = range(n, p), range(p, 26)
    link(26, 27)
    for u in left:
        link(27, u)
    for u in right:
        link(26, u)
    raw = [int(data[j:j+3], 16) for j in range(0, len(data), 3)]
    require(len(raw) == 2*n, "mask count")
    for i in range(n):
        for side, mask in zip((left, right), raw[2*i:2*i+2]):
            require(0 < mask < 2**len(side), "mask width")
            for j, u in enumerate(side):
                if mask >> j & 1:
                    link(i, u)
    for a in left:
        for b in right:
            if adj[a].isdisjoint(adj[b]):
                link(a, b)
    full = {v for v, row in enumerate(adj) if len(row) == 10}
    require(max(map(len, adj)) == 10 and 26 in full and len(adj[27]) == 18-n, "degrees")
    edges = []
    for i, j in combinations(range(28), 2):
        if j in adj[i]:
            require(adj[i].isdisjoint(adj[j]), "triangle")
            edges.append([i, j])
        else:
            require(adj[i] & adj[j], "unsaturated")
    def induced(keep):
        return sum(i in keep and j in keep for i, j in edges)
    residual = {v: induced(set(range(28))-adj[v]-{v}) for v in full | {27}}
    require(residual[26] == m and min(residual[v] for v in full) >= 32, "residual")
    require(residual[26]+residual[27] == sum(map(len, adj[:n])), "pair identity")
    if n == 8:
        require(27 in full and residual[27] >= m, "full pair")
    else:
        require(all(not adj[v] & full for v in full) and len(full) <= 10, "independent fulls")
        require(residual[27] >= 36 and min(residual[v] for v in full) == m, "mixed pair")
        choices = [induced(set(range(28))-adj[26]-adj[v]) for v in adj[26] if len(adj[v]) == 9]
        require(max(choices) == len(core(n, int(index))), "maximizing neighbor")
    for v in full:
        require(sum(len(adj[i]) for i in adj[v]) >= (81 if n == 8 else 82), "degree sum")
    mask = int(witness, 16)
    half = {i for i in range(28) if mask >> i & 1}
    require(0 < mask < 2**28 and len(half) == 14, "witness size")
    cost = induced(half)
    require(cost <= 15, "dense witness")
    return n, m, edges, sorted(half), cost


def audit(raw):
    hist, counts = Counter(), Counter()
    for line in raw.decode("ascii").splitlines():
        n, m, _, _, cost = decode(line)
        hist[cost] += 1
        counts[n, m] += 1
    return dict(records=sum(hist.values()), sha256=hashlib.sha256(raw).hexdigest(),
                costs=[[k, v] for k, v in sorted(hist.items())],
                cases=[[n, m, v] for (n, m), v in sorted(counts.items())])


if __name__ == "__main__":
    result = json.loads(Path("results.json").read_text())
    checked = audit(Path("terminal.txt").read_bytes())
    require(checked == result["audit"], "record audit")
    require(checked["cases"] == [[c["core"], c["residual"], c["counts"][6]]
                                 for c in result["cases"] if c["counts"][6]], "case counts")
    print(checked["records"], "recounted witnesses, frequencies by edge count", checked["costs"])
