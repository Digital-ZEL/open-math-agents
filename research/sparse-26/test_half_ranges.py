from pathlib import Path
import sys
import unittest

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from half_ranges import half_ranges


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
        self.assertEqual(half_ranges(28)["remaining"], half_ranges(28)["arithmetic_ranges"])

    def test_order26(self):
        r = half_ranges(26)
        self.assertEqual([a["degree"] for a in r["arithmetic_ranges"]], list(range(6, 12)))
        self.assertEqual(
            [
                (a["degree"], a["residual_order"], a["edge_min"], a["edge_max"])
                for a in r["remaining"]
            ],
            [(7, 18, 36, 48), (8, 17, 32, 47), (9, 16, 28, 44)],
        )

    def test_input(self):
        for n in [True, 0, 2, 23, 24.0, "24"]:
            with self.assertRaises(ValueError):
                half_ranges(n)


if __name__ == "__main__":
    unittest.main()
