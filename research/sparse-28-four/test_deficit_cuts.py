from fractions import Fraction
from pathlib import Path
import sys, unittest

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from deficit_cuts import deficit_cuts, deficit_ranges, _fee_floor, _averages, _table


class DeficitCuts(unittest.TestCase):
    def test_inspect_four_vertex_cover(self):
        r = deficit_cuts(8, 47, 110, True)
        self.assertEqual(r["status"], "excluded")
        self.assertEqual(r["cuts"], [])
        self.assertEqual(
            [(x["lists"], x["survivors"]) for x in r["four_vertex_check"]],
            [(220, 0), (102, 0), (15, 0)],
        )
        self.assertEqual([v[2] for v in _table(8, 47) if v[0] == 110], [0, 1, 2])

    def test_one_short(self):
        rows = deficit_cuts(8, 47, details=True)
        self.assertEqual(rows["possible_totals"], [111])
        self.assertEqual(
            [
                (v["deficient_vertices"], v["deficient_edges"], v["cross_edges"])
                for v in rows["cuts"]
            ],
            [(1, 0, 6), (2, 0, 14), (2, 1, 12)],
        )

    def test_small_fees(self):
        self.assertEqual([_fee_floor(n, e) for n, e in [(10, 0), (11, 3), (12, 7)]], [68, 79, 78])
        self.assertEqual(deficit_cuts(8, 46, 105)["status"], "excluded")
        self.assertEqual(deficit_cuts(8, 46, 106)["status"], "retained")

    def test_average_against_fractions(self):
        for f in range(1, 28):
            p = 28 - f
            for b, c, a in [(1, 10, 80), (12, 59, 34), (0, 8, 104), (25, 40, 33), (95, 16, 0)]:

                def expected(i):
                    k = 14 - i
                    return (
                        Fraction(b * i * (i - 1), max(1, f * (f - 1)))
                        + Fraction(c * i * k, f * p)
                        + Fraction(a * k * (k - 1), max(1, p * (p - 1)))
                    )

                self.assertEqual(
                    _averages(f, p, b, c, a),
                    min(expected(i) for i in range(max(0, 14 - p), min(f, 14) + 1)) >= 16,
                )

    def test_all_pairs(self):
        for d, m, lo, hi in [
            (8, 44, 101, 108),
            (8, 45, 102, 109),
            (8, 46, 106, 110),
            (8, 47, 111, 111),
        ] + [(9, m, 71 + m, min(81 + m, 122 if m == 44 else 123)) for m in range(39, 45)]:
            r = deficit_cuts(d, m, details=True)
            self.assertEqual(r["possible_totals"], list(range(lo, hi + 1)))
            self.assertEqual(r["cut_count"], len(r["cuts"]))
            for cut in r["cuts"]:
                n = cut["deficient_vertices"]
                b, c, a = (cut[k] for k in ("deficient_edges", "cross_edges", "full_edges"))
                self.assertEqual(cut["edges"], a + b + c)
                self.assertEqual(2 * a + c, d * (28 - n))
                self.assertLessEqual(2 * b + c, (d - 1) * n)

    def test_nine_exclusion(self):
        self.assertTrue(any(r[0] == 125 for r in _table(9, 44)))
        self.assertEqual(deficit_cuts(9, 44, 125)["status"], "excluded")
        for m in (43, 44):
            self.assertTrue(any(r[0] == 124 for r in _table(9, m)))
            self.assertEqual(deficit_cuts(9, m, 124)["status"], "excluded")
        self.assertEqual(deficit_cuts(9, 43, 123)["status"], "retained")
        self.assertEqual(deficit_cuts(9, 44, 123)["status"], "excluded")
        self.assertEqual(deficit_cuts(9, 44, 122)["status"], "retained")

    def test_range_copies(self):
        a = deficit_ranges()
        self.assertEqual(len(a), 10)
        a[3]["possible_totals"].clear()
        self.assertEqual(deficit_ranges()[3]["possible_totals"], [111])
        if scripts.is_dir():
            from half_ranges import half_ranges

            self.assertEqual(half_ranges(28)["total_edge_ranges"], deficit_ranges())
            self.assertIsNone(half_ranges(30)["total_edge_ranges"])

    def test_bad_input(self):
        for args in [
            (9, 38),
            (9, 45),
            (8, 48),
            (8, 43),
            (True, 47),
            (8.0, 47),
            (8, 47.0, 110),
            (8, 47, True),
            (8, 47, 113),
            (9, 44, -1),
            (8, 47, None, 0),
        ]:
            with self.assertRaises(ValueError):
                deficit_cuts(*args)
