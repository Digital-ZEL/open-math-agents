from itertools import combinations, product
from pathlib import Path
import sys
import unittest

root = Path(__file__).resolve().parents[1]
if (root / "scripts").is_dir():
    sys.path.insert(0, str(root / "scripts"))
from pivot_weights import pivot_weights, column_types


def direct(d, w, width):
    k = 13-d
    groups = sorted(set(w))
    counts = [w.count(x) for x in groups]
    options = set()
    for c in product(*(range(f+1) for f in counts)):
        if not 2 <= sum(c) <= width:
            continue
        values = [i for i, freq in zip(groups, c) for _ in range(freq)]
        if sum(d-i for i in values) < len(w)-len(values):
            continue
        if all(sum(sub) >= b for s, b in [(k-1, 17-d), (k, 14), (k+1, 15+k)]
               for sub in combinations(values, s)):
            options.add(c)
    # Forward sums with no largest-column or suffix-capacity pruning.
    target = tuple(i*c for i, c in zip(groups, counts))
    states = {(0,)*len(groups)}
    for _ in range(d):
        states = {tuple(x+y for x, y in zip(state, option))
                  for state in states for option in options}
    return options, target in states


class Packing(unittest.TestCase):
    def test_forward_sums(self):
        for d, x, y in [(8, 2, 4), (8, 3, 4), (9, 3, 4), (9, 4, 5)]:
            for m in (1, 3, 7, 11):
                w = [x]*m + [y]*(25-d-m)
                for width in (d-2, d-1):
                    opts, result = direct(d, w, width)
                    self.assertEqual(set(column_types(d, w, width)[2]), opts)
                    r = pivot_weights(d, w, width)
                    self.assertEqual(r["status"], "packed" if result else "excluded")
                    if result:
                        self.assertEqual(len(r["columns"]), d)
                        self.assertTrue(all(tuple(c) in opts for c in r["columns"]))
                        self.assertEqual(list(map(sum, zip(*r["columns"]))), r["demand"])

    def test_boundary(self):
        w = [1, 3]+[4]*14
        self.assertEqual(pivot_weights(9, w, 7)["status"], "excluded")
        self.assertEqual(pivot_weights(9, w, 8)["status"], "packed")
        self.assertEqual(pivot_weights(9, [3]*3+[4]*13, 7)["status"], "packed")
        self.assertEqual(pivot_weights(9, w, 7, 0)["status"], "inconclusive")
        self.assertEqual(pivot_weights(9, w, 7, 2)["status"], "inconclusive")

    def test_inputs(self):
        w = [4]*16
        for args in [(9, w[:-1]), (9, w, 9), (9, w, 0), (9, w, 7, -1),
                     (9, [True]+w[1:]), (7, w), (9, w, False), (9, w, 7, True)]:
            with self.assertRaises(ValueError):
                pivot_weights(*args)


if __name__ == "__main__":
    unittest.main()
