import json, sys, unittest
from itertools import combinations
from pathlib import Path

here = Path(__file__).resolve().parent
scripts = here.parent / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from deficit_half import deficit_half, _trials
from edge_anchors import _adjacency


def example(d):
    name = f"cover{d}.json"
    return json.loads(
        (
            (here.parent / "examples" / ("erdos128-" + name)) if scripts.is_dir() else here / name
        ).read_text()
    )


class DeficitHalf(unittest.TestCase):
    def test_examples(self):
        for d, n, score in [(8, 30, 14), (9, 40, 13)]:
            job = example(d)
            r = deficit_half(**job, max_subsets=0)
            self.assertEqual((r["status"], r["checked"], r["edges"]), ("witness", 0, score))
            self.assertEqual(r["covering_edges"], n)
            self.assertTrue(r["guaranteed_family"])
            h = set(r["subset"])
            self.assertEqual(len(h), 14)
            self.assertEqual(sum(u in h and v in h for u, v in job["edges"]), score)

    def test_endpoint_optima(self):
        for d, n in [(8, 5020), (9, 1276)]:
            adj = _adjacency(28, example(d)["edges"])

            def cost(group):
                return sum(j in adj[i] for i, j in combinations(group, 2))

            trials = list(_trials(adj, 26, 27))
            self.assertEqual(len(trials), n)
            self.assertTrue(all(len(x) == len(set(x)) == 14 for x in trials))
            for j, v in enumerate([26, 27]):
                best = min(cost(s) for s in combinations(set(range(28)) - adj[v] - {v}, 13))
                self.assertEqual(min(map(cost, trials[j::2])), best)
                self.assertTrue(all(v in s and adj[v].isdisjoint(s) for s in trials[j::2]))

    def test_relabel(self):
        for d in (8, 9):
            job = example(d)
            g = [[27 - j, 27 - i] for i, j in reversed(job["edges"])]
            r = deficit_half(28, g)
            self.assertLessEqual(r["edges"], 15)
            self.assertEqual(r["covering_edges"], deficit_half(**job)["covering_edges"])

    def test_invalid(self):
        for d, max_tries in [(8, 5020), (9, 1276)]:
            job = example(d)
            for o in [
                dict(vertices=28.0),
                dict(edges=[]),
                dict(edges=job["edges"][:-1]),
                dict(edges=[[0, 0]]),
                dict(max_subsets=True),
                dict(max_subsets=-1),
                dict(max_subsets=max_tries + 1),
            ]:
                with self.assertRaises(ValueError):
                    deficit_half(**dict(job, **o))
            edges = [[i, 14 + (i + j) % 14] for i in range(14) for j in range(d)]
            with self.assertRaisesRegex(ValueError, "maximal"):
                deficit_half(28, edges[:-1])
