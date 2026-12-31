from itertools import combinations_with_replacement
import unittest
from replay import quotient, CASES, parse, compare, saved, summarize


class Replay(unittest.TestCase):
    def test_orbit_arithmetic(self):
        self.assertEqual(CASES[:2], (31, 22))
        self.assertEqual(sorted(CASES[2:]), [10*r+k for r in range(6, 9) for k in range(9-r)])
        self.assertEqual(quotient(22, 117440618, 13998), 58727308)
        self.assertEqual(quotient(31, 58363198, 0), 58363198)
        for args in [(22, 3, 0), (31, 4, 2), (22, 4, 6), (22, -1, 0)]:
            with self.assertRaises(ValueError):
                quotient(*args)

    def test_saved(self):
        result = saved()
        self.assertEqual([len(rows) for rows in result.values()], [12172]*len(CASES))
        with self.assertRaises(ValueError):
            summarize(31, result[31][:-1])
        with self.assertRaises(ValueError):
            summarize(22, result[22][:-1] + [(3, 1, 4, 1)])

    def test_compare(self):
        orb = parse(b"O 0 7 1 4\n", 0, 1, b"O")
        a = parse(b"C 0 4 10 0\n", 0, 1, b"C")
        self.assertEqual(compare(22, orb, a, a), [(7, 1, 10, 0)])
        for data in [[(5, 10, 0)], [(4, 9, 0)], [(4, 10, 1)], []]:
            with self.assertRaises(ValueError):
                compare(22, orb, a, data)
        for data in [b"", b"C 1 0 0 0", b"R 0 1 2 3", b"C 0 -1 3 0",
                     b"C 0 1 0", b"C 0 1 2 0\nC 0 1 2 0"]:
            with self.assertRaises(ValueError):
                parse(data, 0, 1, b"C")

    def test_small_orbits(self):
        # Two classes of two equal-demand rows, with load sums 5 and 4.
        words = set()
        for a, b in combinations_with_replacement(range(1, 5), 2):
            for c, d in combinations_with_replacement(range(1, 4), 2):
                if a+b+c+d == 9:
                    words.add((a,b,c,d))
        rev = lambda w: (5-w[1],5-w[0],4-w[3],4-w[2])
        self.assertEqual({rev(w) for w in words}, words)
        fixed = sum(rev(w) == w for w in words)
        self.assertGreater(fixed, 0)
        reps = {min(w, rev(w)) for w in words}
        self.assertEqual(len(reps), quotient(22, len(words), fixed))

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
