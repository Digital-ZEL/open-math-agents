"""Replay the high residual degree screen and light-row extension bounds at order 28."""

from collections import Counter
from itertools import combinations
import os, subprocess, json
from pathlib import Path
from light_extension import light_extension
from eleven import cost, groups


def graphs(n):
    # An independent five is impossible, hence max degree four and at most eight nonneighbors.
    args = [os.getenv("GENG", "nauty-geng"), "-qtD4", "-d" + str(max(0, n - 9)), str(n)]
    for line in subprocess.check_output(args).splitlines():
        if (
            line[0] != n + 63
            or len(line) != 1 + (n * (n - 1) // 2 + 5) // 6
            or any(c < 63 or c > 126 for c in line)
        ):
            raise ValueError("graph6")
        a = [0] * n
        for bit, (i, j) in enumerate((i, j) for j in range(n) for i in range(j)):
            if (line[1 + bit // 6] - 63) >> (5 - bit % 6) & 1:
                a[i] |= 1 << j
                a[j] |= 1 << i
        yield line.decode(), a


def high():
    small = groups(11, 5)
    big = groups(11, 6)
    survivors = []
    total = 0
    for code, a in graphs(11):
        total += 1
        tight = []
        for s in small:
            e = cost(a, s)
            if e == 0:
                break
            if e == 1:
                tight.append(s)
        else:
            if any(cost(a, s) < 3 for s in big):
                continue
            for mask in range(1 << 11):
                if all(mask & s for s in tight) and not cost(a, mask):
                    raise ValueError(("independent hitting set", code, mask))
            survivors.append([code, len(tight)])
    if total != 12994 or len(survivors) != 2:
        raise ValueError("catalogue counts")
    return dict(generated=total, graphs_and_critical_counts=survivors, possible_supports=0)


def weights(d, a, need):
    l = len(a)
    k, p = 14 - d, d - 5
    by_vertex = [[] for _ in a]
    for size, floor in ((k, 16), (k - 1, 11 if d == 8 else 9)):
        for group in combinations(range(l), size):
            cap = size * p - floor + cost(a, sum(1 << i for i in group))
            if cap < size:
                return
            for i in group:
                by_vertex[i].append((group, cap))

    # d_i = p-w_i. Every unassigned light vertex contributes at least one.
    def walk(deficits):
        i = len(deficits)
        if sum(deficits) > 12 or sum(deficits) + (l - i) * (p - 1) < need:
            return
        if i == l:
            yield [p - v for v in deficits]
            return
        for x in range(1, p):
            ds = deficits + [x]
            if all(sum(ds[j] if j <= i else 1 for j in g) <= cap for g, cap in by_vertex[i]):
                yield from walk(ds)

    yield from walk([])


def run():
    totals = {}
    last = []
    for d, limit in [(8, 48), (9, 61)]:
        n, p = 27 - d, d - 5
        for l in range(1, 13):
            if l * (p - 1) < p * n - limit:
                continue
            c = Counter()
            for code, a in graphs(l):
                c["generated"] += 1
                for w in weights(d, a, p * n - limit):
                    c["weighted"] += 1
                    extra = limit - sum(w) - (n - l) * p
                    if d == 9 and l >= 9:
                        if not (l >= 10 or (extra == 0 and sum(w) >= 25)):
                            raise ValueError(("large light set", code, w))
                        c["column"] += 1
                        continue
                    if l > 10:
                        raise ValueError(("unexpected light order", code))
                    edges = [[i, j] for i, j in combinations(range(l), 2) if a[i] >> j & 1]
                    job = dict(degree=d, weights=w, edges=edges, count=n - l - extra)
                    result = light_extension(**job)
                    if result["status"] == "inconclusive":
                        raise ValueError("cutoff")
                    if result["status"] == "retained":
                        if extra != 0:
                            raise ValueError("nonconstant tail")
                        last.append(job)
                        c["exception"] += 1
                    else:
                        c[result["reason"]] += 1
            totals[f"{d}/{l}"] = dict(c)
    if len(last) != 3:
        raise ValueError(last)
    return dict(eleven=high(), counts=totals, exceptions=last)


if __name__ == "__main__":
    result = run()
    if result != json.loads(Path(__file__).with_name("counts.json").read_text()):
        raise ValueError("unexpected counts or exceptional cases")
    print(
        "High vertices checked. Light assignments",
        sum(r.get("weighted", 0) for r in result["counts"].values()),
        "Exceptions",
        len(result["exceptions"]),
    )
