import json
from pathlib import Path
import sys
import unittest

here = Path(__file__).resolve().parent
scripts = here.parent / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from support_completion import support_completion


class SupportCompletion(unittest.TestCase):
    def test_branching(self):
        path = here.parent / "examples/erdos128-support.json" if scripts.is_dir() else here / "support.json"
        job = json.loads(path.read_text())
        r = support_completion(**job)
        self.assertEqual((r["status"], r["deficit"], r["minimum_weight"]), ("excluded", 6, 2))
        self.assertGreater(r["visited"], 1)
        for n in (0, r["visited"] - 1):
            stopped = support_completion(**job, max_nodes=n)
            self.assertEqual((stopped["status"], stopped["visited"]), ("inconclusive", n))
        self.assertFalse(r["disjointness_forced_by_weight"])

    def test_bipartite(self):
        r = support_completion(18, [], [list(range(18)) for _ in range(10)])
        self.assertTrue(r["disjointness_forced_by_weight"])
        self.assertEqual((r["status"], r["visited"], len(r["edges"])), ("completed", 1, 180))
        self.assertEqual(r["edges"], [[i, j] for i in range(18) for j in range(18, 28)])

    def test_five_cycle(self):
        sizes = [5, 6, 5, 6, 6]
        labels = sorted((v for v, n in enumerate(sizes) for _ in range(n)),
                        key=lambda v: sizes[v-1] + sizes[(v+1) % 5])
        deg = [sizes[v-1] + sizes[(v+1) % 5] for v in labels]
        f = deg.index(max(deg))
        def adjacent(i, j):
            return (labels[i] - labels[j]) % 5 in (1, 4)
        fixed = [[i, j] for i in range(f) for j in range(i+1, f) if adjacent(i, j)]
        supports = [[i for i in range(f) if adjacent(i, j)] for j in range(f, 28)]
        result = support_completion(max(deg), fixed, supports)
        self.assertEqual(result["status"], "completed")
        self.assertEqual(len(result["edges"]), sum(deg) // 2)

    def test_invalid(self):
        for args in [(True, [], [[0]]), (9, [], []), (9, [], [[0, 0]]), (9, [], [[27]]),
                     (9, [[0, 1]], [[0, 1]]), (1, [], [[0]]), (9, [], [[]], -1),
                     (9, [], [[]], False), (9, [], [[]], 1000001)]:
            with self.assertRaises(ValueError):
                support_completion(*args)
