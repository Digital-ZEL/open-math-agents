"""Brute-force independent incidence checks and boundary controls."""

from itertools import combinations, product
from pathlib import Path
import sys
import unittest

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from column_overlap import column_overlap


def minimum(rows, m, h):
    return min(
        sum((row & side).bit_count() for row in chosen)
        for side in range(1 << m)
        if 0 <= h - side.bit_count() <= len(rows)
        for chosen in combinations(rows, h - side.bit_count())
    )


class Overlap(unittest.TestCase):
    def test_eight(self):
        weights = [3, 3] + [4] * 6
        result = column_overlap(9, 14, 16, weights, 4)
        self.assertEqual(result["upper_bound"], 3)
        self.assertEqual(result["status"], "excluded")
        self.assertEqual(result["trials"][4]["reason"], "one more omission")
        self.assertEqual(result["trials"][4]["after_one"], 15)
        self.assertEqual(result["trials"][4]["minimum_loss"], 7)
        self.assertEqual(
            column_overlap(9, 14, 16, weights, 3)["status"], "inconclusive"
        )
        # An actual incidence system on just these two independent sets.
        rows = [
            256 + sum(1 << ((i + j) % 8) for j in range(w - 1))
            for i, w in enumerate(weights)
        ]
        self.assertEqual(minimum(rows, 9, 14), 16)
        self.assertEqual(max(sum((r >> b) & 1 for r in rows) for b in range(8)), 3)

    def test_exhaustive(self):
        # Every incidence system with one common owner on these small parts.
        for m, n, h in [(3, 4, 5), (4, 3, 5), (4, 4, 6)]:
            for raw in product(range(1 << (m - 1)), repeat=n):
                rows = [r | (1 << (m - 1)) for r in raw]
                peak = max(sum((r >> b) & 1 for r in raw) for b in range(m - 1))
                goal = minimum(rows, m, h)
                result = column_overlap(m, h, goal, [r.bit_count() for r in rows])
                self.assertIn(peak, result["possible_peaks"])

    def test_two_omissions(self):
        result = column_overlap(7, 10, 9, [2, 3, 4, 4, 4, 4, 4], 4)
        self.assertEqual(result["upper_bound"], 3)
        self.assertEqual(result["trials"][4]["reason"], "all rows")
        self.assertEqual(result["trials"][4]["after_one"], 9)

    def test_order(self):
        self.assertEqual(
            column_overlap(5, 7, 4, [2, 2, 3, 1, 3]),
            column_overlap(5, 7, 4, [3, 2, 3, 2, 1]),
        )
        self.assertIsNone(column_overlap(9, 14, 16, [1] * 6)["upper_bound"])
        self.assertEqual(column_overlap(9, 14, 16, [1, 1])["upper_bound"], 0)

    def test_reject_bad_inputs(self):
        for vals in [
            (2, 3, 0, [1]),
            (4, 4, 2, [2]),
            (4, 6, -1, [3]),
            (4, 6, 2, []),
            (4, 6, 2, [0]),
            (4, 6, 2, [5]),
            (4, 6, 2, [True]),
            (4, 6, 2, [1], False),
            (4, 6, 2, [1], -1),
            (4, 6, 2, [2] * 7),
        ]:
            with self.assertRaises(ValueError):
                column_overlap(*vals)
