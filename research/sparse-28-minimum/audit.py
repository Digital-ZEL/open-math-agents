"""Independent graph reconstruction, matching completions and half verification."""

from collections import Counter
from itertools import combinations
from math import comb
from pathlib import Path
import json

ROOT = Path(__file__).resolve().parent


def require(ok, message):
    if not ok:
        raise ValueError(message)


def graph6(code, n):
    require(len(code) == 1 + (n * (n - 1) // 2 + 5) // 6 and code[0] == 63 + n, "catalogue line")
    require(all(63 <= x <= 126 for x in code), "graph6 alphabet")
    g = [0] * n
    for k, (j, i) in enumerate((j, i) for i in range(n) for j in range(i)):
        if (code[1 + k // 6] - 63) >> (5 - k % 6) & 1:
            g[i] |= 1 << j
            g[j] |= 1 << i
    return g


def reconstruct(d, s):
    f = len(d)
    require(f + len(s) == 28 and all(0 < x < 1 << f for x in s), "support list")
    g = list(d) + list(s)
    for i, m in enumerate(s, f):
        for j in range(f):
            if m >> j & 1:
                g[j] |= 1 << i
        for j in range(f, i):
            if not m & s[j - f]:
                g[j] |= 1 << i
                g[i] |= 1 << j
    return g


def saturated(g):
    return (
        len(g) == 28
        and all(type(v) is int and 0 <= v < 1 << 28 and not v >> i & 1 for i, v in enumerate(g))
        and all(
            (g[i] >> j & 1) == (g[j] >> i & 1) == (not g[i] & g[j])
            for i, j in combinations(range(28), 2)
        )
    )


def fee(g, half):
    return sum(g[i] >> j & 1 for i, j in combinations(half, 2))


def witness(g):
    for i, v in enumerate(g):
        if v.bit_count() != 9:
            continue
        residual = [j for j in range(28) if i != j and not (v >> j & 1)]
        w = [(u & v).bit_count() for u in g]
        for added in combinations(residual, 5):
            if sum(w[j] for j in added) + fee(g, added) < 16:
                return sorted([j for j in range(28) if v >> j & 1] + list(added))
    raise ValueError("no neighborhood witness")


def validate(row):
    d, s, h = row["deficient"], row["supports"], row["half"]
    f = len(d)
    require(
        f in (16, 17, 18) and all(type(m) is int and 0 <= m < 1 << f for m in d), "deficient graph"
    )
    g = reconstruct(d, s)
    require(saturated(g), "not maximal triangle-free")
    deg = [v.bit_count() for v in g]
    require(all(x < 9 for x in deg[:f]) and all(x == 9 for x in deg[f:]), "degree split")
    e = sum(deg) // 2
    require((f, e) in {(16, 118), (17, 117), (18, 116), (18, 117)}, "wrong total")
    require(
        min(e - sum(deg[j] for j in range(28) if g[i] >> j & 1) for i in range(f, 28)) == 44,
        "wrong minimum",
    )
    require(
        len(h) == len(set(h)) == 14
        and all(type(v) is int and 0 <= v < 28 for v in h)
        and fee(g, h) <= 15,
        "half",
    )
    return g


def record(d, s):
    g = reconstruct(d, s)
    result = dict(deficient=list(d), supports=list(s), half=witness(g))
    validate(result)
    return result


def fill(s, forced, counts):
    """Complete the deficient graph using every compatible deficit placement."""
    require(
        len(s) == 10 and all(m.bit_count() == 8 and 0 < m < 1 << 18 for m in s), "matching sizes"
    )
    require(
        all((not s[i] & s[j]) == (i // 2 == j // 2) for i, j in combinations(range(10), 2)),
        "matching",
    )
    available = [set() for _ in range(18)]
    for i, j in combinations(range(18), 2):
        if not any(m >> i & 1 and m >> j & 1 for m in s):
            available[i].add(j)
            available[j].add(i)
    hits = [sum(m >> i & 1 for m in s) for i in range(18)]
    possible = [i for i, c in enumerate(hits) if c == 5]
    must = sum(1 << i for i in range(18) if len(available[i]) + hits[i] < 8)
    require(must == forced, "forced doubles")
    pairs = [(i, j) for i, j in combinations(possible, 2) if j in available[i]]
    for doubles in [()] + pairs:
        if forced & ~sum(1 << i for i in doubles):
            continue
        rem = [8 - int(i in doubles) - hits[i] for i in range(18)]
        g = [0] * 18

        def assign(todo):
            counts["nodes"] += 1
            if not todo:
                counts["filled"] += 1
                full = reconstruct(g, s)
                require(
                    [x.bit_count() for x in full]
                    == [8 - int(i in doubles) for i in range(18)] + [9] * 10,
                    "matching degrees",
                )
                if saturated(full):
                    counts["maximal"] += 1
                    yield record(g, s)
                return

            def options(i):
                return sorted(j for j in todo & available[i] if not g[i] & g[j])

            v = min(todo, key=lambda i: (comb(len(options(i)), rem[i]), i))
            for neighbors in combinations(options(v), rem[v]):
                todo2 = todo - {v}
                for j in neighbors:
                    g[v] |= 1 << j
                    g[j] |= 1 << v
                    rem[j] -= 1
                    if rem[j] == 0:
                        todo2.remove(j)
                yield from assign(todo2)
                for j in neighbors:
                    g[v] ^= 1 << j
                    g[j] ^= 1 << v
                    rem[j] += 1

        counts["placements"] += 1
        yield from assign(set(range(18)))


def large(catalogues, streams, matching):
    rows = []
    totals = {}
    for tag in (0, 1, 2, 3, 17):
        f = 17 if tag == 17 else 16
        codes = catalogues[f]
        lines = streams[tag].splitlines()
        last = lines.pop().split()
        require(last[0] == "C" and int(last[1]) == tag, "cycle summary")
        summary = list(map(int, last[2:]))
        require(summary[0] == len(codes) and summary[5] == len(lines), "cycle input or leaf count")
        totals[str(tag)] = summary
        for line in lines:
            label, *parts = line.split()
            idx, case, dd, *s = map(int, parts)
            require(label == "R" and case == tag and 0 <= idx < len(codes), "cycle index")
            d = graph6(codes[idx], f)
            row = record(d, s)
            g = validate(row)
            require(sum(1 << i for i in range(f) if g[i].bit_count() == 7) == dd, "double deficit")
            rows.append(row)
    counts = Counter()
    stats = []
    for line in matching.splitlines():
        label, *parts = line.split()
        values = list(map(int, parts))
        if label == "C":
            stats.append(values)
        else:
            require(label == "V" and not stats, "matching line")
            counts["support_lists"] += 1
            rows.extend(fill(values[:-1], values[-1], counts))
    require(
        [r[0] for r in stats] == [1, 2, 3, 4, 5] and stats[-1][-1] == counts["support_lists"],
        "matching totals",
    )
    return {"cycle_search": totals, "matching_search": stats, "completion": dict(counts)}, rows


def read_rows():
    rows = json.loads((ROOT / "terminal.json").read_text())
    for row in rows:
        validate(row)
    return rows
