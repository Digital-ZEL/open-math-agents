from pathlib import Path
import sys
import unittest

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from half_ranges import deletion_floors, half_ranges


class Ranges(unittest.TestCase):
    def test_explicit_integer_scan(self):
        # Check the closed forms against all edge counts without dividing.
        for n in range(4, 76, 2):
            k, b = n // 2, n * n // 50 + 1
            want = []
            for d in range(1, k):
                t, r = n - 1 - d, k - d
                if t > d * (d - 1):
                    continue
                e = b
                for j in range(k, t + 1):
                    e = (j * e + j - 3) // (j - 2)
                for m in range(e, t * (d - 1) // 2 + 1):
                    w = min(d * (d - 1), t * d - 2 * m)
                    if m * r * (r - 1) + r * (t - 1) * w >= b * t * (t - 1):
                        want.append((d, t, m))
            got = [
                (row["degree"], row["residual_order"], m)
                for row in half_ranges(n)["arithmetic_ranges"]
                for m in range(row["edge_min"], row["edge_max"] + 1)
            ]
            self.assertEqual(got, want)

    def test_frontier(self):
        r = half_ranges(24)
        self.assertEqual(r["counterexample_floor"], 12)
        self.assertEqual([x["degree"] for x in r["arithmetic_ranges"]], [6, 7, 8, 9, 10])
        self.assertEqual(
            r["prior_order_24_reduction"],
            [
                dict(degree=7, residual_order=16, edge_min=29, edge_max=40),
                dict(degree=8, residual_order=15, edge_min=25, edge_max=39),
            ],
        )
        for n in range(4, 26, 2):
            self.assertEqual(half_ranges(n)["remaining"], [])
        self.assertIsNone(half_ranges(26)["prior_order_24_reduction"])
        for n in range(28, 80, 2):
            data = half_ranges(n)
            f = {
                row["residual_order"]: row["edge_min"]
                for row in data["independent_deletion_floors"]
            }
            expected = [
                dict(r, edge_min=max(r["edge_min"], f[r["residual_order"]]))
                for r in data["arithmetic_ranges"]
                if f[r["residual_order"]] <= r["edge_max"]
            ]
            self.assertEqual(data["remaining"], expected)

    def test_order26(self):
        r = half_ranges(26)
        self.assertEqual([a["degree"] for a in r["arithmetic_ranges"]], list(range(6, 12)))
        self.assertEqual(
            [
                (a["degree"], a["residual_order"], a["edge_min"], a["edge_max"])
                for a in r["remaining"]
            ],
            [(8, 17, 36, 42), (9, 16, 34, 41)],
        )

    def test_minimum_pivot(self):
        rows = half_ranges(26)["minimum_pivot_ranges"]
        self.assertEqual([(x["degree"], x["edge_min"], x["edge_max"]) for x in rows],
                         [(8, 36, 40), (9, 34, 36)])
        self.assertEqual(sum(x["edge_max"]-x["edge_min"]+1 for x in rows), 8)
        self.assertIn("8-regular", half_ranges(26)["minimum_pivot_note"])
        for n in (22, 24, 28, 30):
            self.assertIsNone(half_ranges(n)["minimum_pivot_ranges"])

    def test_independent_deletions(self):
        self.assertEqual(
            deletion_floors(12, 14, 17), {12: 14, 13: 17, 14: 20, 15: 25, 16: 30, 17: 34}
        )
        for bad in [(1, 0, 4), (4, -1, 5), (3, 4, 5), (4, 2, 3), (2, True, 3)]:
            with self.assertRaises(ValueError):
                deletion_floors(*bad)

    def test_small_graphs(self):
        # Every labeled triangle-free graph on up to six vertices, via edge insertion.
        from itertools import combinations

        for n in range(3, 7):
            pairs = list(combinations(range(n), 2))
            triangles = [
                sum(1 << pairs.index(e) for e in combinations(triple, 2))
                for triple in combinations(range(n), 3)
            ]
            groups = {
                j: [
                    sum(1 << pairs.index(e) for e in combinations(group, 2))
                    for group in combinations(range(n), j)
                ]
                for j in range(2, n + 1)
            }
            for g in range(1 << len(pairs)):
                if any(g & triangle == triangle for triangle in triangles):
                    continue
                actual = {j: min((g & u).bit_count() for u in masks) for j, masks in groups.items()}
                for j, base in actual.items():
                    for t, floor in deletion_floors(j, base, n).items():
                        self.assertLessEqual(floor, actual[t])

    def test_input(self):
        for n in [True, 0, 2, 23, 24.0, "24"]:
            with self.assertRaises(ValueError):
                half_ranges(n)


if __name__ == "__main__":
    unittest.main()
