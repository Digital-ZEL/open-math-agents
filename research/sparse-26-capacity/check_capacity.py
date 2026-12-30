"""Check all 38-edge records. The --direct pass uses plain subset enumeration."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
import json
from pathlib import Path
import sys
from column_capacity import column_capacity


def require(ok, message):
    if not ok:
        raise ValueError(message)


@lru_cache(None)
def codes():
    return Path("core10.txt").read_text().splitlines()


@lru_cache(None)
def core(index):
    require(0 <= index < len(codes()), "index")
    text = codes()[index]
    require(text[0] == "I" and len(text) == 9, "core order")
    bits = "".join(f"{ord(c)-63:06b}" for c in text[1:])
    pairs = [(i, j) for j in range(10) for i in range(j)]
    raw = [set() for _ in range(10)]
    for (i, j), bit in zip(pairs, bits):
        if bit == "1":
            raw[i].add(j)
            raw[j].add(i)
    seq = []
    while len(seq) < 10:
        seq.append(max(set(range(10))-set(seq),
                       key=lambda i: (len(raw[i].intersection(seq)), len(raw[i]), -i)))
    return {(i, j) for i, j in pairs if seq[i] in raw[seq[j]]}


def parse(line, m=38):
    index, *fields = map(int, line.split())
    graph, size, cols = fields[:17], fields[17], fields[18:]
    require(len(cols) == size and sorted(set(cols)) == cols, "columns")
    require(all(0 <= v < 1 << 17 for v in graph), "row mask")
    adj = [{i for i in range(17) if row >> i & 1} for row in graph]
    for i, row in enumerate(adj):
        require(i not in row and len(row) <= 7, "degree or loop")
        for j in row:
            require(i in adj[j] and not row & adj[j], "asymmetry or triangle")
    edges = [[i, j] for i, j in combinations(range(17), 2) if i in adj[j]]
    require(len(edges) == m and not any(i >= 10 for i, j in edges), "residual")
    require({(i, j) for i, j in edges if j < 10} == core(index), "core labeling")
    job = dict(vertices=26, degree=8, marked=list(range(10, 17)), edges=edges, maximize_outside=True)
    return job, adj, cols


def verify_cut(r):
    """Recalculate each obstruction from its returned capacities and column list."""
    ob = r["obstruction"]
    require(r["status"] == "excluded" and ob, "surviving residual")
    reason = ob["reason"]
    if r["stage"] == "coverage":
        require(reason in ("too many compulsory columns", "insufficient total column size",
                           "compulsory columns exceed degree capacity"), "unexpected failure")
        return reason
    slots, room, group = r["slots"], r["room"], set(ob["rows"])
    require(len(group) <= 3, "large cut")
    options = [{i for i in range(17) if c >> i & 1} for c in r["columns"]]
    free = [c for c in options if all(room[i] > 0 for i in c)]
    cap = sum(room[i] for i in group)
    if reason == "no available column":
        require(not free and slots > 0, "empty list")
    elif reason == "too many required hits":
        require(slots*min(len(c & group) for c in free) > cap, "hit cut")
    else:
        require(reason == "insufficient total size", "unknown obstruction")
        require(r["paid"]+cap+slots*max((len(c-group) for c in free), default=0) < 51, "size cut")
    return f"{reason} ({len(group)} rows)"


def direct(job, adj, cols):
    """Rebuild columns without using the harness's recursion or its cut bounds."""
    all_rows, core_rows, side = set(range(17)), set(range(10)), set(range(10, 17))
    e = sum(j < 10 for i, j in job["edges"])
    candidates = []
    for mask in range(1024):
        z = {i for i in core_rows if mask >> i & 1}
        if e+2+len(z) < 14 or any(z & adj[i] for i in z):
            continue
        c = z | {i for i in side if not z & adj[i]}
        if len(c) > 7 or any(not adj[i] & c for i in all_rows-c):
            continue
        if len(c) == 7 and sum(i not in c and j not in c for i, j in job["edges"]) > e:
            continue
        candidates.append(c)
    # Count induced edges on the retained eleven vertices from scratch.
    rows = [sum(1 << j for j in row) for row in adj]
    possible = [sum(1 << j for j in c) for c in candidates]
    for group in combinations(range(17), 11):
        keep = sum(1 << j for j in group)
        cost = sum((rows[i] & keep).bit_count() for i in group)//2
        if cost < 13:
            possible = [c for c in possible if cost+1+(keep & c).bit_count() >= 14]
    require(sorted(possible) == cols, "column list disagrees with direct subsets")
    must = set()
    for i in core_rows:
        for j in range(i, 17):
            if i != j and (j in adj[i] or adj[i] & adj[j]):
                continue
            options = [c for c in cols if c >> i & c >> j & 1]
            require(options, "coverage")
            if len(options) == 1:
                must.add(options[0])
    fixed = [127 << 10, *sorted(must)]
    def fits(chosen):
        return all(len(adj[i])+sum(c >> i & 1 for c in chosen) <= 8 for i in all_rows)
    if len(fixed) > 8 or not fits(fixed):
        return 0
    total = 0
    for extra in combinations_with_replacement(cols, 8-len(fixed)):
        total += 1
        choice = fixed+list(extra)
        require(sum(c.bit_count() for c in choice) < 51 or not fits(choice), "packing survived")
    return total


def audit(lines, exhaustive=False):
    counts = Counter()
    multisets = 0
    for line in lines:
        job, adj, cols = parse(line)
        r = column_capacity(**job)
        require(r["columns"] == cols, "harness column list")
        counts[verify_cut(r)] += 1
        if exhaustive:
            multisets += direct(job, adj, cols)
    return dict(records=sum(counts.values()), rejections=dict(sorted(counts.items())),
                extra_multisets=multisets if exhaustive else None)


if __name__ == "__main__":
    require(sys.argv[1:] in ([], ["--direct"]), "usage: check_capacity.py [--direct]")
    lines = Path("terminal.txt").read_text().splitlines()
    data = audit(lines, len(sys.argv) > 1)
    expected = json.loads(Path("audit.json").read_text())
    if len(sys.argv) == 1:
        expected["extra_multisets"] = None
    require(data == expected, "audit disagreement")
    print(json.dumps(data, indent=2))
