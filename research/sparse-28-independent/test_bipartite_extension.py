from fractions import Fraction
from itertools import combinations, product
import json
from pathlib import Path
import sys
import unittest

here = Path(__file__).resolve().parent
scripts = here.parent / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from bipartite_extension import bipartite_extension as extend


class BipartiteExtension(unittest.TestCase):
    def test_boundary(self):
        src = here.parent / "examples/erdos128-extension-pool.json" if scripts.is_dir() else here / "extension.json"
        job = json.loads(src.read_text())
        answer = extend(**job)
        self.assertEqual((answer["upper_bound"], answer["status"]), (15, "guaranteed"))
        self.assertEqual(answer["expected_upper"], [78, 5])
        self.assertIsNone(answer["chosen"])
        self.assertEqual([r["probability"] for r in answer["mixture"]], [[2, 5], [3, 5]])
        self.assertEqual(extend(**dict(job, contacts=15))["status"], "inconclusive")
        tight = extend(**dict(job, contacts=15), fees=[[0, 0], [5, 5, 5]])
        self.assertEqual(tight["upper_bound"], 13)
        self.assertEqual(tight["chosen"], [[0, 1], [0]])

    def test_all_small_fees(self):
        for p, q in product(range(1, 4), repeat=2):
            for costs in product(range(3), repeat=p+q):
                fees = [list(costs[:p]), list(costs[p:])]
                for k in range(p+q+1):
                    result = extend([p, q], k, 2, sum(costs), 5, fees)
                    def price(s):
                        return 2 + sum(costs[v] for v in s) + sum(
                            a < p <= b for a, b in combinations(sorted(s), 2)
                        )
                    want = min(map(price, combinations(range(p+q), k)))
                    self.assertEqual(result["upper_bound"], want)
                    self.assertGreaterEqual(result["average_bound"], want)
                    x, y = result["chosen"]
                    self.assertEqual(len(set(x)) + len(set(y)), k)
                    self.assertEqual(price(x + [p + v for v in y]), want)
                    self.assertEqual(result["status"] == "guaranteed", want <= 5)

    def test_means(self):
        for p, q in [(1, 12), (5, 5), (11, 7), (3, 2)]:
            for k in range(p+q+1):
                rows = extend([p, q], k, 0, 24, 16)["mixture"]
                self.assertEqual(sum(Fraction(*r["probability"]) for r in rows), 1)
                for c, size in enumerate([p, q]):
                    self.assertEqual(sum(Fraction(*r["probability"])*r["counts"][c]
                                         for r in rows), Fraction(size*k, p+q))

    def test_bad_input(self):
        for parts, k, fees in [([0, 3], 2, None), ([True, 2], 2, None), ([1, 2], 4, None),
                               ([1, 2], 2, [[1], [1, 1]]), ([1, 2], -1, None),
                               ([1, 2], 1, [[True], [0, 0]]), ([1, 2], 2, [[1], []])]:
            with self.assertRaises(ValueError):
                extend(parts, k, 0, 1, 15, fees)
