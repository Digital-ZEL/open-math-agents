"""Second light-row replay. Decode with sets and choose mask multiplicities."""

from collections import Counter
from itertools import combinations, product
import json, os, subprocess
from pathlib import Path


def read(code, n):
    bits = "".join(format(x - 63, "06b") for x in code[1:])
    pairs = ((i, j) for j in range(n) for i in range(j))
    return {p for p, b in zip(pairs, bits) if b == "1"}


def assignments(d, n, E, slack):
    p = d - 5
    tests = []
    for k, minimum in ((14 - d, 16), (13 - d, 11 if d == 8 else 9)):
        for group in combinations(range(n), k):
            bonus = sum(e in E for e in combinations(group, 2))
            if (p - 1) * k + bonus < minimum:
                return
            tests.append((group, minimum - bonus))
    # List the rows below p-1 first. Distribute at most 12-n further units.
    for r in range(min(12 - n, n) + 1):
        for chosen in combinations(range(n), r):
            for drops in product(range(1, p - 1), repeat=r):
                if not slack <= n + sum(drops) <= 12:
                    continue
                w = [p - 1] * n
                for j, x in zip(chosen, drops):
                    w[j] -= x
                if all(sum(w[i] for i in group) >= floor for group, floor in tests):
                    yield w


def feasible(d, w, E, amount):
    n = len(w)
    free = [d - w[i] - sum(i in e for e in E) for i in range(n)]
    if min(free) < 0:
        return False

    def constraints(t):
        for g in combinations(range(n), 14 - d - t):
            delta = (
                16 - sum(w[i] for i in g) - t * (d - 5) - sum(e in E for e in combinations(g, 2))
            )
            if delta > 0:
                yield set(g), delta

    single, pair = list(constraints(1)), list(constraints(2))

    def compatible(s, t):
        return all(len(g & s) + len(g & t) + int(s.isdisjoint(t)) >= x for g, x in pair)

    pool = []
    for k in range(min(n, 5) + 1):
        for indices in combinations(range(n), k):
            if not E.isdisjoint(combinations(indices, 2)):
                continue
            s = set(indices)
            if any(len(g & s) < x for g, x in single):
                continue
            pool.append((s, amount if compatible(s, s) else 1))

    def fit(pool, left, room):
        if left == 0:
            return True
        possible = [(s, min([m, left] + [room[i] for i in s])) for s, m in pool]
        if sum(x for s, x in possible) < left:
            return False
        if min(len(s) for s, x in possible) * left > sum(room):
            return False
        while possible:
            s, b = possible.pop()
            if b:
                after = [(t, h) for t, h in possible if compatible(s, t)]
                for k in range(b, 0, -1):
                    if fit(after, left - k, [r - k * (j in s) for j, r in enumerate(room)]):
                        return True
        return False

    return fit(pool, amount, free)


def main():
    record = json.loads(Path(__file__).with_name("counts.json").read_text())
    found = []
    for key, stats in record["counts"].items():
        d, n = map(int, key.split("/"))
        p = d - 5
        slack = 9 if d == 8 else 11
        lines = subprocess.check_output(
            [os.getenv("GENG", "nauty-geng"), "-qtD4", f"-d{max(n-9,0)}", str(n)]
        ).splitlines()
        num = 0
        for code in lines:
            E = read(code, n)
            for w in assignments(d, n, E, slack):
                num += 1
                surplus = p * n - sum(w) - slack
                if d == 9 and n >= 9:
                    # Enumerate the sizes of all nine columns, allowing total 60 or 61.
                    if sum(w) <= column_cap(p * n - sum(w), surplus):
                        raise ValueError("large light set")
                    continue
                need = 27 - d - n - surplus
                if feasible(d, w, E, need):
                    found.append(
                        dict(degree=d, weights=w, edges=list(map(list, sorted(E))), count=need)
                    )
        if (len(lines), num) != (stats["generated"], stats.get("weighted", 0)):
            raise ValueError((key, num))
    if sorted(found, key=str) != sorted(record["exceptions"], key=str):
        raise ValueError(found)
    print("Reproduced all weighted counts and three exceptions by multiplicities.")


def column_cap(deficit, surplus):
    # Minimum total size is 72-deficit. Six cheapest fees must total at least 22.
    best = [0] * (deficit + 1)
    for _ in range(9):
        best = [
            max(
                best[b - i] + (2 if i <= 1 else 2 + surplus if i == 2 else 4)
                for i in range(min(8, b) + 1)
            )
            for b in range(deficit + 1)
        ]
    return best[-1]


if __name__ == "__main__":
    main()
