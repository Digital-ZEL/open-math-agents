from itertools import combinations_with_replacement
import json
import unittest
from audit import ROOT, decode, records, require
from replay import parse, compare
from six_supports import check_orbits


class Replay(unittest.TestCase):
    def test_records(self):
        self.assertEqual(len(records()), 4)
        self.assertEqual(len(check_orbits()), 73)

    def test_bad_record(self):
        for name, x in [("core", 0), ("core", -1), ("half", [0] * 14),
                        ("to_example", [0] * 28), ("rows", [[0, 0]] * 10)]:
            row = json.loads((ROOT / "terminal.json").read_text())[0]
            row[name] = x
            with self.assertRaises(ValueError):
                decode(row)

    def test_compare(self):
        a = parse(b"C 0 3 10 0\n", 0, 1)
        b = parse(b"C 0 3 13 0\n", 0, 1)
        self.assertEqual(compare(a, b), ([(3, 10, 13, 0)], []))
        with self.assertRaises(ValueError):
            compare(a, parse(b"C 0 4 10 0\n", 0, 1))
        for data in [b"", b"C 1 0 0 0\n", b"C 0 2 2 1\n", b"R 0 1 2 3\n", b"C 0 -1 0 0\n"]:
            with self.assertRaises(ValueError):
                parse(data, 0, 1)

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
                        continue
                    left, fees = m, []
                    for k in range(8):
                        v = max(h if k < j else 0, -(-left // (8 - k)))
                        fees.append(v)
                        left -= v
                    if sum(fees[:6]) <= 32:
                        high = h
                self.assertEqual(high, caps[m][j - 1])
