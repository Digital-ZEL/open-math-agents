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
    return Path(f"core{order}.txt").read_text().splitlines()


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
    require(tag == "T" and (n, m) == (10, 39) and len(data) == 4*n, "header")
    adj = [set() for _ in range(26)]

    def link(i, j):
        require(i != j and j not in adj[i], "duplicate or loop")
        adj[i].add(j)
        adj[j].add(i)

    for i, j in core(n, int(index)):
        link(i, j)
    p = 17
    left, right = range(n, p), range(p, 24)
    link(24, 25)
    for u in left:
        link(25, u)
    for u in right:
        link(24, u)
    raw = bytes.fromhex(data)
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
    full = {v for v, row in enumerate(adj) if len(row) == 8}
    require(max(map(len, adj)) == 8 and {24, 25} <= full and len(full) < 26, "degrees")
    edges = []
    for i, j in combinations(range(26), 2):
        if j in adj[i]:
            require(adj[i].isdisjoint(adj[j]), "triangle")
            edges.append([i, j])
        else:
            require(adj[i] & adj[j], "unsaturated")
    def induced(keep):
        return sum(i in keep and j in keep for i, j in edges)
    residual = {v: induced(set(range(26))-adj[v]-{v}) for v in full}
    require(residual[24] == 39 and min(residual.values()) == 39 and max(residual.values()) <= 41,
            "residual count")
    e = len(core(n, int(index)))
    require(8 <= e <= 11, "core domain")
    require(max(induced(set(range(26))-adj[24]-adj[v]) for v in adj[24] & full) == e,
            "marked neighbor")
    require(80 - sum(map(len, adj[:10])) == 41 - residual[25], "core deficit")
    cross = [len(adj[i] & set(other)) for side, other in ((left, right), (right, left))
             for i in side]
    for fees in (sorted(cross[:7]), sorted(cross[7:])):
        require(sum(fees[:5]) >= 9 and sum(fees[:6]) >= 14, "cross costs")
    mask = int(witness, 16)
    half = {i for i in range(26) if mask >> i & 1}
    require(0 < mask < 2**26 and len(half) == 13, "witness size")
    require(any(i not in half and adj[i] <= half for i in full), "neighborhood witness")
    cost = sum(i in half and j in half for i, j in edges)
    require(cost <= 13, "dense witness")
    return e, residual[25], edges, sorted(half), cost


def audit(raw):
    hist, counts = Counter(), Counter()
    for line in raw.decode("ascii").splitlines():
        e, other, _, _, cost = decode(line)
        hist[cost] += 1
        counts[e, other] += 1
    return dict(records=sum(hist.values()), sha256=hashlib.sha256(raw).hexdigest(),
                costs=[[k, v] for k, v in sorted(hist.items())],
                pivot_pairs=[[e, m, v] for (e, m), v in sorted(counts.items())])


if __name__ == "__main__":
    result = json.loads(Path("results.json").read_text())
    raw = Path("terminal.txt").read_bytes()
    checked = audit(raw)
    require(checked == result["audit"], "record audit")
    for case in result["cases"]:
        require(case["anchors"][6] == case["reverse"][6] ==
                sum(v for e, m, v in checked["pivot_pairs"] if e == case["edges"]), "case count")
    print(checked["records"], "maximal triangle-free assignments with recounted sparse halves")
    print("Edges and frequencies", checked["costs"])
    print("Core edges, opposite residual and multiplicities", checked["pivot_pairs"])
