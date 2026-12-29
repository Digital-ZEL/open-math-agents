from itertools import combinations, combinations_with_replacement
from pathlib import Path
import sys
import unittest

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from column_bounds import column_bounds


class ColumnBounds(unittest.TestCase):
    def test_regular_and_limits(self):
        for c in [6, 7]:
            self.assertEqual(column_bounds(26, 8, 34, [4] * c)["status"], "excluded")
        r = column_bounds(26, 8, 35)
        self.assertEqual(r["status"], "bounds_only")
        self.assertEqual([x["degree_sum_cap"] for x in r["bounds"]], [-4, 1, 6, 11, 16, 19, 22, 23])
        self.assertEqual(column_bounds(26, 8, 35, [3, 4, 4, 3, 4, 4, 4])["status"], "survives")
        self.assertEqual(column_bounds(26, 8, 35, [3, 4, 4, 4, 4, 4, 4])["status"], "excluded")

    def test_all_column_charges(self):
        # Independent of the stronger simultaneous-deletion floors for sizes below four.
        for s in range(8):
            for col in combinations_with_replacement(range(1, 6), s):
                m = sum(col)
                if (
                    s <= 4
                    and m > 4 * s
                    or s == 5
                    and m > 19
                    or s == 6
                    and m > 22
                    or s == 7
                    and m - min(col) > 23
                ):
                    continue
                x, y, z, a, b = (col.count(i) for i in range(1, 6))
                if not x and not y:
                    self.assertLessEqual(2 * a + 5 * b, 8 + z)
                if not x and y <= 1:
                    self.assertLessEqual(a + 2 * b, 5)
                if not x and not z and y <= 2:
                    self.assertLessEqual(a + 2 * b, 4 + y)
                if x <= 1 and not y and z <= 1:
                    self.assertLessEqual(a + 2 * b, 4 + 2 * x)

    def test_largest_subset(self):
        for n, d, m in [(26, 8, 35), (26, 9, 30), (20, 7, 18), (12, 5, 6)]:
            for row in column_bounds(n, d, m)["bounds"]:
                c, r = row["size"], row["largest"]
                data = [(2 * i + 3) % min(d, n - 1 - d) for i in range(c)]
                got = column_bounds(n, d, m, data)
                self.assertEqual(got["largest_degree_sum"], max(map(sum, combinations(data, r))))

    def test_bad_input(self):
        for args in [
            (7, 2, 1),
            (9, 3, 7),
            (10, 5, 0),
            (10, True, 1),
            (12, 2, -1),
            (12, 2, 25),
            (26, 8, 35, [8]),
            (26, 8, 35, [1] * 8),
            (26, 8, 35, [False]),
            (26, 8, 35, "3"),
        ]:
            with self.assertRaises(ValueError):
                column_bounds(*args)


if __name__ == "__main__":
    unittest.main()
