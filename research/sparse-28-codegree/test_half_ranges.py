from pathlib import Path
import sys
import unittest

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from half_ranges import deletion_floors, half_ranges, seed_bound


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
        for n in range(4, 28, 2):
            self.assertEqual(half_ranges(n)["remaining"], [])
        self.assertIsNone(half_ranges(26)["prior_order_24_reduction"])
        for n in range(30, 80, 2):
            data = half_ranges(n)
            f = {
                row["residual_order"]: row["edge_min"]
                for row in data["independent_deletion_floors"]
            }
            expected = [
                dict(r, edge_min=max(r["edge_min"], f[r["residual_order"]]))
                for r in data["arithmetic_ranges"]
                if f[r["residual_order"]] <= r["edge_max"]
                and r["degree"] < data["sufficient_independent_size"]
            ]
            self.assertEqual(data["remaining"], expected)

    def test_order26(self):
        r = half_ranges(26)
        self.assertEqual([a["degree"] for a in r["arithmetic_ranges"]], list(range(6, 12)))
        self.assertEqual(
            [
                (a["degree"], a["residual_order"], a["edge_min"], a["edge_max"])
                for a in r["prior_order_26_reduction"]
            ],
            [(8, 17, 39, 41)],
        )

    def test_minimum_pivot(self):
        rows = half_ranges(26)["minimum_pivot_ranges"]
        self.assertEqual(rows, [])
        self.assertIn("39", half_ranges(26)["minimum_pivot_note"])
        self.assertEqual(half_ranges(26)["remaining"], [])
        for n in (22, 24, 30):
            self.assertIsNone(half_ranges(n)["minimum_pivot_ranges"])
            self.assertIsNone(half_ranges(n)["prior_order_26_reduction"])

    def test_order28(self):
        r = half_ranges(28)
        self.assertEqual(
            [(x["degree"], x["edge_min"], x["edge_max"]) for x in r["remaining"]],
            [(8, 44, 51), (9, 39, 50)],
        )
        self.assertEqual(
            [(x["degree"], x["edge_min"], x["edge_max"]) for x in r["minimum_pivot_ranges"]],
            [(8, 44, 47), (9, 39, 44)],
        )
        self.assertEqual(
            [(x["degree"], x["edge_min"], x["edge_max"]) for x in r["after_degree_ten"]],
            [(8, 42, 48), (9, 36, 45)],
        )
        self.assertEqual(
            sum(x["edge_max"] - x["edge_min"] + 1 for x in r["minimum_pivot_ranges"]), 10
        )
        self.assertEqual(
            [x["floor"] for x in r["neighbor_deletion_floors"]], [16, 19, 22, 28, 32, 36, 43]
        )
        self.assertEqual(r["sufficient_independent_size"], 11)
        self.assertEqual(
            [(x["degree"], x["edge_min"], x["edge_max"]) for x in r["prior_order_28_reduction"]],
            [(8, 42, 48), (9, 36, 45), (10, 32, 44)],
        )
        self.assertEqual(
            [
                (
                    x["minimum_weight"],
                    max(x["independent_full_counts"]),
                    x["with_full_edge"],
                    x["without_full_edge"],
                )
                for x in r["pivot_caps"]
            ],
            [(49, 7, 48, 45), (62, 9, 45, 45), (71, 10, 40, 44)],
        )
        self.assertEqual(
            deletion_floors(14, 16, 27),
            dict(enumerate([16, 19, 22, 25, 30, 35, 39, 45, 50, 55, 60, 67, 74, 80], 14)),
        )
        self.assertIsNone(r["prior_order_26_reduction"])
        self.assertIn("catalogue", r["method"])
        self.assertEqual([x["degree"] for x in r["arithmetic_ranges"]], [6, 7, 8, 9, 10, 11, 12])

    def test_incidence_history(self):
        r = half_ranges(28)
        self.assertEqual(
            [(a["degree"], a["edge_min"], a["edge_max"]) for a in r["after_incidence"]],
            [(8, 44, 48), (9, 38, 45)],
        )
        self.assertEqual(sum(a["edge_max"] - a["edge_min"] + 1 for a in r["after_incidence"]), 13)
        self.assertIsNone(half_ranges(26)["after_incidence"])
        self.assertIsNone(half_ranges(30)["after_incidence"])
        self.assertIn("four-cycle", r["method"])

    def test_regular_endpoints(self):
        value = half_ranges(28)
        self.assertEqual(
            value["regular_pivot_cases"],
            [],
        )
        self.assertEqual(
            [(x["edge_min"], x["edge_max"]) for x in value["nonregular_pivot_ranges"]],
            [(44, 47), (39, 44)],
        )
        for order in (26, 30):
            self.assertIsNone(half_ranges(order)["regular_pivot_cases"])
            self.assertIsNone(half_ranges(order)["nonregular_pivot_ranges"])

    def test_pre_intersection_ranges(self):
        earlier = half_ranges(28)["after_regular_nine"]
        self.assertEqual([(a["edge_min"], a["edge_max"]) for a in earlier], [(44,48), (38,44)])
        self.assertIsNone(half_ranges(30)["after_regular_nine"])

    def test_residual_39_patterns(self):
        patterns = half_ranges(28)["residual_39_patterns"]
        self.assertEqual(len(set(map(tuple, patterns))), 10)
        for degrees in patterns:
            self.assertEqual((len(degrees),sum(degrees)), (18,78))
            self.assertIn(sum(x >= 5 for x in degrees), range(4,8))
        self.assertIn([5]*6 + [4]*12, patterns)
        self.assertNotIn([5]*8 + [4]*8 + [3]*2, patterns)
        self.assertIsNone(half_ranges(30)["residual_39_patterns"])

    def test_codegree_split(self):
        r = half_ranges(28)
        self.assertEqual([(a["edge_min"], a["edge_max"]) for a in r["before_codegree_split"]], [(44,48),(39,44)])
        self.assertEqual(r["minimum_pivot_ranges"], r["nonregular_pivot_ranges"])
        self.assertEqual(r["regular_pivot_cases"], [])
        self.assertIsNone(half_ranges(30)["before_codegree_split"])

    def test_cycle_bounds(self):
        bounds = half_ranges(28)["regular_cycle_bounds"]
        self.assertEqual([bounds["minimum"], bounds["maximum"]], [16, 18])
        self.assertEqual([bounds["core_minimum"], bounds["core_maximum"]], [15, 17])
        self.assertEqual(bounds["squared_deviation_from_three"], [8 * 16 - 109, 8 * 18 - 109])
        self.assertEqual(bounds["cycles_with_even_incidence"], 17)
        self.assertIsNone(half_ranges(26)["regular_cycle_bounds"])
        self.assertIsNone(half_ranges(30)["regular_cycle_bounds"])

    def test_independent_threshold(self):
        for n in range(4, 520, 2):
            threshold = half_ranges(n)["sufficient_independent_size"]
            self.assertLessEqual(threshold, (2 * n + 4) // 5)
            for a in range(n // 2 + 1):
                bound = seed_bound(n, a)
                self.assertEqual(a >= threshold, bound is not None and 50 * bound <= n * n)
        for t in range(1, 51):
            self.assertEqual(seed_bound(10 * t + 8, 4 * t + 3), (2 * t + 1) * (t + 1))
        self.assertEqual(half_ranges(48)["sufficient_independent_size"], 19)
        self.assertEqual(half_ranges(100)["sufficient_independent_size"], 40)

    def test_pivot_caps_by_exhaustion(self):
        floors = deletion_floors(14, 16, 27)
        for row in half_ranges(28)["pivot_caps"]:
            d = row["degree"]
            for p, bound in zip(
                row["independent_full_counts"], row["independent_upper_bounds"], strict=True
            ):
                possible = [
                    m
                    for m in range(90)
                    for w in range(row["independent_weight"], 91)
                    if 2 * m + w <= (d - 1) * (27 - d) + p - 1
                    and m + d + w >= d * p + floors[28 - p]
                ]
                self.assertEqual(max(possible), bound)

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
