from itertools import combinations, product
import json
import unittest

from audit import ROOT, read_rows, validate
from cases import cuts, words
from isolated import forced
from replay import weighted
from support_fill import support_fill


class Replay(unittest.TestCase):
    def test_separate_word_construction(self):
        # Generate the two sides and omissions directly by ordered partitions.
        def partitions(n, least=1):
            if n == 0:
                yield ()
            for a in range(least, n + 1):
                for rest in partitions(n - a, a):
                    yield (a,) + rest

        for t in range(4, 8):
            expect = set()
            floors = {}
            for f, b, _ in cuts(t):
                floors.setdefault(f, b)
            for r in range(t - 1, t + 2):
                for k in range(t - 1, min(r, 2 * t - r) + 1):
                    for a, b, d in product(partitions(r), partitions(k), partitions(2 * t - r - k)):
                        s = a + b + d
                        if len(s) not in floors or len(a) > 8 or len(b) > 8 or (r == k and a > b):
                            continue
                        if (
                            sum(v * (9 - v) for v in s)
                            < (26 - len(s)) * (t - 1) + r + k + 2 * floors[len(s)]
                        ):
                            continue
                        expect.add("-".join("".join(map(str, x)) for x in (a, b, d)))
            self.assertEqual(sorted(words(t)), sorted(expect))

    def test_bad_record(self):
        row = read_rows()[0]
        with self.assertRaises(ValueError):
            validate(dict(row, half=[0] * 14))
        d = row["deficient"][:]
        d[0] ^= 1
        with self.assertRaises(ValueError):
            validate(dict(row, deficient=d))
        s = row["supports"][:]
        s[0] ^= 1
        with self.assertRaises(ValueError):
            validate(dict(row, supports=s))

    def test_bad_run(self):
        word = next(words(4))
        with self.assertRaises(ValueError):
            weighted("C " + word + " 1 2", word)
        with self.assertRaises(ValueError):
            weighted("R 1", word)

    def test_bounded_count(self):
        job = json.loads((ROOT / "fill.json").read_text())
        answer = support_fill(**job, max_nodes=4)
        self.assertTrue(answer["cutoff"])
        self.assertEqual(answer["found"], 1)
        self.assertIsNone(answer["count"])
        self.assertIsNotNone(answer["edges"])
        self.assertEqual(support_fill(**job)["count"], 2)

    def test_isolated_exception(self):
        w = (1, 1, 3, 3, 3, 3, 3)
        h = (5, 5)
        g = (60, 120, 65, 3, 3, 3, 6)
        masks = (1,) * 4 + (2,) * 4 + (60,)
        self.assertEqual(forced(w, h, g, masks), 22)
        with self.assertRaises(ValueError):
            forced(w, h, g, masks[:-1] + (3,))
