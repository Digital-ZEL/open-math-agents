from itertools import combinations, combinations_with_replacement
from pathlib import Path
from collections import Counter
import json
import sys
import unittest

root = Path(__file__).resolve().parents[1]
if (root/"scripts").is_dir():
    sys.path.insert(0, str(root/"scripts"))
from paired_loads import paired_loads, _fees
from edge_anchors import split_edge


def example():
    f = Path(__file__).with_name("paired.json")
    if not f.exists():
        f = root/"examples/erdos128-paired.json"
    return json.loads(f.read_text())


class PairedLoads(unittest.TestCase):
    def test_fees(self):
        for n in range(1, 8):
            all_fees = list(combinations_with_replacement(range(6), n))
            for k in range(1, n+1):
                best = {}
                for fees in all_fees:
                    total = sum(fees)
                    target = sum(fees[:k])
                    best[target] = min(best.get(target, total), total)
                for target in range(5*k+1):
                    self.assertEqual(_fees(n, k, target), best[target])

    def test_real_graphs(self):
        # The eight-cycle with opposite chords, Petersen graph and
        # the Clebsch graph. Each has diameter two and is triangle-free.
        sets = list(combinations(range(5), 2))
        for n in (8, 10, 16):
            def adjacent(i, j):
                if n == 8:
                    return j-i in (1, 4, 7)
                if n == 10:
                    return set(sets[i]).isdisjoint(sets[j])
                return (i ^ j).bit_count() in (1, 4)
            edges = [[i, j] for i, j in combinations(range(n), 2) if adjacent(i, j)]
            d = 2*len(edges)//n
            best = min(sum(i in half and j in half for i, j in edges)
                       for half in combinations(range(n), n//2))
            for x, y in edges:
                for pair in ([x, y], [y, x]):
                    job, _ = split_edge(n, edges, pair)
                    loads = [[m.bit_count() for m in side] for side in zip(*job["rows"])]
                    first = len(job["core_edges"])+sum(loads[0])
                    out = paired_loads(n, d, job["core_edges"], loads[0], first, best)
                    self.assertEqual(out["status"], "retained")
                    self.assertIn(dict(loads=loads[1], residual=first, deficit=0), out["profiles"])

    def test_example(self):
        r = paired_loads(**example())
        self.assertEqual((r["first_residual"], r["minimum_other"], r["maximum_other"]),
                         (39, 39, 41))
        self.assertEqual((r["minimum_cross"], r["core_deficit_limit"],
                          r["first_side_deficit_limit"]), (17, 2, 4))
        self.assertEqual(Counter(row["residual"] for row in r["profiles"]),
                         {39: 18, 40: 10, 41: 1})
        self.assertIn(dict(loads=[2, 3, 2, 3, 3, 3, 4, 3, 3, 3],
                           residual=40, deficit=1), r["profiles"])
        for row in r["profiles"]:
            self.assertEqual(row["residual"]+row["deficit"], 41)

    def test_limits(self):
        job = example()
        r = paired_loads(**job)
        for budget in (0, 1, r["nodes"]-1):
            q = paired_loads(**job, max_nodes=budget)
            self.assertEqual((q["status"], q["nodes"]), ("inconclusive", budget))
            self.assertEqual(q["profiles"], r["profiles"][:len(q["profiles"])])
        self.assertEqual(paired_loads(**job, max_nodes=r["nodes"]), r)
        self.assertEqual(paired_loads(**dict(job, minimum_other=42))["status"], "excluded")
        self.assertEqual(paired_loads(**dict(job, loads=[7]*10))["status"], "excluded")
        self.assertEqual(paired_loads(**dict(job, loads=[1]*10))["status"], "excluded")

    def test_validation(self):
        for change in (dict(vertices=25), dict(degree=12), dict(loads=[1, 2]),
                       dict(loads=[True]*10), dict(core_edges=[[0, 0]]),
                       dict(core_edges=[[0, 1], [1, 2], [2, 0]]), dict(floor=-1),
                       dict(max_nodes=False), dict(minimum_other=-1), dict(degree=1)):
            with self.assertRaises(ValueError):
                paired_loads(**dict(example(), **change))
