from itertools import combinations_with_replacement
import json
import unittest
from replay import ROOT, CASES, parse, compare, saved, summarize


class Replay(unittest.TestCase):
    def test_all_cases(self):
        expected = {(r, k) for r in range(4, 7) for k in range(7 - r)}
        actual = {divmod(code, 10) for code in CASES}
        self.assertEqual({p for p in actual if p[0] >= 4}, expected)
        self.assertEqual(
            {p for p in actual if p[0] < 4},
            {(3, 3), (3, 2), (3, 0)},
        )
        self.assertEqual(len(actual), len(CASES))

    def test_saved(self):
        result = saved()
        self.assertEqual(sum(r[0] for k, rows in result.items() if k >= 40 for r in rows), 27124550)
        for rows in result.values():
            self.assertEqual(len(rows), 12172)
            self.assertTrue(all(row[-1] == 0 for row in rows))
        with self.assertRaises(ValueError):
            summarize(result[60][:-1])
        with self.assertRaises(ValueError):
            summarize(result[60][:-1] + [(3, 4, 2, 1)])

    def test_compare(self):
        a = parse(b"C 0 3 10 0\n", 0, 1)
        b = parse(b"C 0 3 13 0\n", 0, 1)
        self.assertEqual(compare(a, b), [(3, 10, 13, 0)])
        with self.assertRaises(ValueError):
            compare(a, parse(b"C 0 4 10 0\n", 0, 1))
        with self.assertRaises(ValueError):
            compare(a, [])
        for data in [
            b"",
            b"C 1 0 0 0\n",
            b"C 0 2 2 1\n",
            b"R 0 1 2 3\n",
            b"C 0 -1 0 0\n",
            b"C 0 1 0 0\n",
            b"C 0 1 2 0\nC 0 1 2 0\n",
        ]:
            with self.assertRaises(ValueError):
                parse(data, 0, 1)

    def test_small_lean_graph(self):
        data = json.loads((ROOT / "dual.json").read_text())
        g = [0] * 8
        for i, j in data["edges"]:
            g[i] |= 1 << j
            g[j] |= 1 << i
        self.assertIn("def sampleGraph : List Nat := " + str(g), (ROOT / "Six.lean").read_text())
        self.assertEqual(data["anchors"], [4, 5])

    def test_forbidden_ranks(self):
        caps = [[0] * 8 for _ in range(43)]
        for v in combinations_with_replacement(range(9), 8):
            if sum(v[2:]) <= 32:
                for j, x in enumerate(reversed(v)):
                    caps[sum(v)][j] = max(caps[sum(v)][j], x)
        for m in range(43):
            for j in range(1, 9):
                high = 0
                for h in range(9):
                    if h * j > m:
                        break
                    left, fees = m, []
                    for k in range(8):
                        v = max(h if k < j else 0, -(-left // (8 - k)))
                        fees.append(v)
                        left -= v
                    if sum(fees[:6]) <= 32:
                        high = h
                self.assertEqual(high, caps[m][j - 1])
