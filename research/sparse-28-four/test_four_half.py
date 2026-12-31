from itertools import combinations
from pathlib import Path
import json
import random
import sys
import unittest

here = Path(__file__).resolve().parent
scripts = here.parent / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from four_half import four_half, _anchor, _trials
from edge_anchors import _adjacency


def example():
    path = here.parent / "examples/erdos128-four.json" if scripts.is_dir() else here / "four.json"
    return json.loads(path.read_text())


class FourHalf(unittest.TestCase):
    def verify(self, job):
        r = four_half(**job)
        self.assertEqual(r["status"], "witness")
        h = set(r["subset"])
        self.assertEqual(len(h), 14)
        self.assertEqual(r["edges"], sum(a in h and b in h for a, b in job["edges"]))
        self.assertLessEqual(r["edges"], 15)
        return r

    def test_exception(self):
        job = example()
        result = self.verify(job)
        self.assertEqual(result["placement"], [1, 1])
        self.assertEqual(result["neighborhood_trials"], 192)
        self.assertEqual(result["method"], "isolate_endpoint")
        self.assertEqual((result["checked"], result["edges"]), (960, 15))
        for n in (0, 959):
            r = four_half(**job, max_subsets=n)
            self.assertEqual((r["status"], r["subset"], r["checked"]), ("inconclusive", None, n))
        self.assertEqual(four_half(**job, max_subsets=960), result)

    def test_optimum(self):
        g = _adjacency(28, example()["edges"])
        trials = list(_trials(g, 26, 27))
        self.assertEqual(len(trials), 1276)
        def cost(h):
            return sum(j in g[i] for i, j in combinations(h, 2))
        for j, v in enumerate((26, 27)):
            self.assertTrue(all(len(set(h)) == 14 and v in h and not g[v].intersection(h)
                                for h in trials[j::2]))
            exhaustive = min(cost(h) for h in combinations(set(range(28)) - g[v] - {v}, 13))
            self.assertEqual(min(map(cost, trials[j::2])), exhaustive)

    def test_relabel(self):
        rng = random.Random(128)
        labels = list(range(28))
        for _ in range(5):
            rng.shuffle(labels)
            self.verify(dict(vertices=28, edges=[[labels[i], labels[j]] for i, j in example()["edges"]]))

    def test_bad_inputs(self):
        job = example()
        for change in [dict(vertices=28.0), dict(vertices=27), dict(edges=job["edges"][:-1]),
                       dict(edges=[[0, 0]]), dict(edges=[[0, 1], [1, 0]]), dict(max_subsets=True),
                       dict(max_subsets=1277), dict(max_subsets=-1)]:
            with self.assertRaises(ValueError):
                four_half(**dict(job, **change))
        with self.assertRaisesRegex(ValueError, "maximal"):
            four_half(28, [[i, 14 + (i + j) % 14] for i in range(14) for j in range(9)][:-2])
