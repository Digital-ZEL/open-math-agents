"""Directly audit the exceptional configurations and the column table in the note."""

from itertools import combinations
from pathlib import Path
import json
from half_ranges import deletion_floors
from neighbor_floors import neighbor_floors


def require(condition):
    if not condition:
        raise ValueError("arithmetic or exception mismatch")


def check():
    # A nontrivial component has order s and the nonfull side has size f.
    for d in (8, 9):
        t = 28 - 2 * d
        for s in range(2, 2 * d):
            p = t + s
            f = 28 - p
            if p * f > 2 * (d - 1) * f:
                continue
            if p == 2 * (d - 1):
                require(f >= 11)
                continue
            require(d == 9 and s <= 5)
            if p >= 14:
                require(p * s // 4 < {14: 16, 15: 19}[p])
            else:
                require(19 + (t * s) // 4 - (f + 1) // 2 < 22)
    floors = deletion_floors(12, 15, 18)
    require([floors[k] for k in range(12, 19)] == [15, 18, 21, 26, 31, 36, 41])
    require(
        [x["floor"] for x in neighbor_floors(13, 16, 19)["rows"]] == [16, 19, 22, 28, 32, 36, 43]
    )
    for s in range(1, 9):
        r = min(s, 6)
        cap = 37 - floors[18 - r] + s - r
        require(cap <= 4 * r)
        if s < 8:
            require(43 - floors[19 - s] - 4 * s <= 7 - s)
    records = json.loads(Path(__file__).with_name("counts.json").read_text())["exceptions"]
    require(sorted(r["degree"] for r in records) == [8, 8, 9])
    for row in records:
        w = row["weights"]
        E = {tuple(edge) for edge in row["edges"]}
        if row["degree"] == 8:
            require(sorted(w) == [1] * 3 + [2] * 3 and row["count"] == 13)
            require(E == {(i, j) for i, j in combinations(range(6), 2) if w[i] != w[j]})
            require(3 * (8 - 1 - 3) < 13 and 11 * 12 + 36 + 11 * 5 < 4 * 66)
            continue
        require(w == [2, 2, 2, 3, 3, 3, 2] and row["count"] == 11)

        def possible(*supports):
            extra = len(supports)
            for group in combinations(range(7), 5 - extra):
                edges = sum(e in E for e in combinations(group, 2))
                hits = sum(len(set(group) & s) for s in supports)
                bonus = int(extra == 2 and supports[0].isdisjoint(supports[1]))
                if 4 * extra + sum(w[i] for i in group) + edges + hits + bonus < 16:
                    return False
            return True

        masks = [
            set(t)
            for size in range(8)
            for t in combinations(range(7), size)
            if E.isdisjoint(combinations(t, 2)) and possible(set(t))
        ]
        require(masks == [{0, 5}, {1, 4}, {2, 3}, {3, 4, 5, 6}])
        require(all(not possible(masks[-1], s) for s in masks))
        require(w[6] + sum(w[i] for i in range(6) if (i, 6) in E) == 8)
    print("Both column tables, two degree-eight exceptions and the degree-nine supports verified.")


if __name__ == "__main__":
    check()
