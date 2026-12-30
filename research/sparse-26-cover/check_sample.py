"""Audit the saved obstructions with sets and direct edge counts."""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from pathlib import Path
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


from residual_cover import residual_cover


def job(line):
    m, pos, idx, hexrows = line.split()
    rows = bytes.fromhex(hexrows)
    require(int(m) in [36, 37] and len(rows) == 10 and all(0 < x < 128 for x in rows), "input")
    edges = [list(p) for p in core(10, int(idx))]
    edges += [[i, 10+j] for i, mask in enumerate(rows) for j in range(7) if mask >> j & 1]
    require(len(edges) == int(m), "residual total")
    return dict(vertices=26, degree=8, edges=edges, marked=list(range(10, 17)),
                maximize_outside=True)


def check(line):
    data = job(line)
    out = residual_cover(**data)
    require(out["status"] == "excluded", "unexpected retention")
    reason = out["obstruction"]
    require(reason["reason"] == "uncovered requirement", "unexpected obstruction")
    req, adj = set(reason["required"]), [set() for _ in range(17)]
    for i, j in data["edges"]:
        adj[i].add(j)
        adj[j].add(i)
    need = sorted(req)
    require(len(req) in (1, 2) and min(req) < 10, "requirement")
    if len(req) == 2:
        i, j = need
        require(j not in adj[i] and not adj[i] & adj[j], "pair already covered")
    rejected = {r["mask"]: r for r in reason["rejected"]}
    # Enumerate every possible core intersection directly, including the empty one.
    total = Counter()
    all_rows, side = set(range(17)), set(data["marked"])
    for mask in range(1024):
        if any(i < 10 and not mask >> i & 1 for i in req):
            continue
        chosen = {i for i in range(10) if mask >> i & 1}
        if any(adj[i] & chosen for i in chosen):
            continue
        chosen |= {a for a in side if not adj[a] & chosen}
        if len(chosen) > 7 or not req <= chosen:
            continue
        if any(not adj[i] & chosen for i in all_rows-chosen):
            continue
        entry = rejected.pop(sum(1 << j for j in chosen))
        if "witness" not in entry:
            alt = sum(i not in chosen and j not in chosen for i, j in data["edges"])
            require(len(chosen) == 7 and alt == entry["outside_edges"] > len(core(10, int(line.split()[2]))),
                    "maximizing full neighbor")
            total["outside"] += 1
            continue
        w = entry["witness"]
        group = set(w["residual"])
        double = int(w.get("marked_owner", False))
        require(w["pivot"] and w["owner"] and group <= all_rows and len(group)+2+double == 13,
                "half size")
        count = 1+len(group & chosen)+double*(1+len(group & side))
        count += sum(i in group and j in group for i, j in data["edges"])
        require(count == w["edges"] <= 13, "direct count")
        total["halves"] += 1
    require(not rejected, "unexpected rejection")
    return total


def main():
    rows = Path("sample.txt").read_text().splitlines()
    report = json.loads(Path("results.json").read_text())
    for m in [36, 37]:
        group = [line for line in rows if int(line.split()[0]) == m]
        positions = [int(line.split()[1]) for line in group]
        n = report[str(m)]["covered"]
        require(positions == sorted(set(positions)) and positions[0] == 0 and positions[-1] == n-1,
                "sample positions")
        if m == 36:
            require(len(group) == n, "incomplete small layer")
        else:
            require(set(range(0, n, 4096)) <= set(positions), "missing checkpoints")
        counts = Counter()
        for line in group:
            counts.update(check(line))
        print(m, len(group), "uncovered requirements,", counts["halves"], "direct sparse halves,",
              counts["outside"], "larger outside counts")
    require(len(rows) == sum(int(line.split()[0]) in (36, 37) for line in rows), "unknown case")


if __name__ == "__main__":
    main()
