"""Brute force both anchored minimizations, including nonmaximal and irregular graphs."""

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
from dual_half import dual_half


def example():
    path = here.parent / "examples/erdos128-dual.json" if scripts.is_dir() else here / "dual.json"
    return json.loads(path.read_text())


class DualHalf(unittest.TestCase):
    def direct(self, n, edges, anchors):
        got = dual_half(n, edges, anchors)
        self.assertTrue(got["exhaustive"])
        self.assertEqual(got["checked"], got["subsets"])
        vertices = set(range(n))

        def cost(h):
            return sum(i in h and j in h for i, j in edges)

        best = []
        self.assertEqual([d["endpoint"] for d in got["endpoints"]], anchors)
        for row in got["endpoints"]:
            x = row["endpoint"]
            avoid = {j if i == x else i for i, j in edges if x in (i, j)}
            sets = [{x, *s} for s in combinations(vertices - avoid - {x}, n // 2 - 1)]
            for key, choices in (("isolated", sets), ("opposite", [vertices - h for h in sets])):
                if not choices:
                    self.assertIsNone(row[key])
                    continue
                h = set(row[key]["subset"])
                self.assertIn(h, choices)
                self.assertEqual(cost(h), row[key]["edges"])
                self.assertEqual(cost(h), min(map(cost, choices)))
                best.append(cost(h))
        self.assertEqual(got["best"]["edges"], min(best))
        self.assertEqual(got["status"] == "witness", min(best) <= n * n // 50)

    def test_opposite_beats_both_isolations(self):
        job = example()
        self.direct(job["vertices"], job["edges"], job["anchors"])
        got = dual_half(**job)
        self.assertEqual([a["isolated"]["edges"] for a in got["endpoints"]], [2, 2])
        self.assertEqual(
            got["best"], dict(endpoint=4, mode="opposite", subset=[0, 1, 3, 5], edges=1)
        )
        for a in got["endpoints"]:
            h = set(a["isolated"]["subset"])
            self.assertGreater(sum(i not in h and j not in h for i, j in job["edges"]), 1)

    def test_labeled_graphs(self):
        for n in [2, 4, 6]:
            # One representative edge suffices because the whole labeled input space is used.
            pairs = list(combinations(range(n), 2))
            for mask in range(1 << (len(pairs) - 1)):
                edges = [list(pairs[0])] + [
                    list(e) for i, e in enumerate(pairs[1:]) if mask >> i & 1
                ]
                graph = set(map(tuple, edges))
                if any(
                    (i, j) in graph and (j, k) in graph and (i, k) in graph
                    for i, j, k in combinations(range(n), 3)
                ):
                    continue
                self.direct(n, edges, [0, 1])

    def test_random_larger(self):
        rng = random.Random(128)
        for n in (8, 10, 12, 14):
            for _ in range(8):
                g = [set() for _ in range(n)]
                edges = []
                pairs = list(combinations(range(n), 2))
                rng.shuffle(pairs)
                for i, j in pairs:
                    if (not edges or rng.random() < 0.45) and not g[i] & g[j]:
                        edges.append([i, j])
                        g[i].add(j)
                        g[j].add(i)
                self.direct(n, edges, edges[0])

    def test_limits_and_empty_family(self):
        job = example()
        for cut in range(7):
            a = dual_half(**job, max_subsets=cut)
            self.assertEqual(a["checked"], cut)
            self.assertEqual(a["exhaustive"], cut == 6)
            self.assertEqual(a["status"], "witness" if cut >= 3 else "inconclusive")
            self.assertEqual(a["best"] is None, cut == 0)
        self.direct(6, [[0, i] for i in range(1, 6)], [0, 1])

    def test_malformed(self):
        for patch in (
            dict(vertices=True),
            dict(vertices=7),
            dict(max_subsets=-1),
            dict(max_subsets=True),
            dict(anchors=[4, 4]),
            dict(anchors=[1, 5]),
            dict(anchors=[-1, 2]),
            dict(anchors=[4, False]),
            dict(edges=[[0, 1], [1, 0]]),
            dict(edges=[[0, 1], [0, 2], [1, 2]]),
        ):
            with self.assertRaises(ValueError):
                dual_half(**dict(example(), **patch))
