from itertools import combinations
import json
from pathlib import Path
import sys
import unittest

here = Path(__file__).resolve().parent
scripts = here.parent / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from codegree_half import codegree_half, _local
from edge_anchors import _adjacency


def example(n):
    name = f"path{n}.json"
    return json.loads(
        (
            here.parent / "examples" / ("erdos128-" + name) if scripts.is_dir() else here / name
        ).read_text()
    )


class Codegrees(unittest.TestCase):
    def test_cutoffs(self):
        for n, steps in [(1, 272), (2, 2024)]:
            job = example(n)
            r = codegree_half(**job, max_subsets=steps)
            self.assertEqual((r["codegree"], r["checked"], r["edges"]), (n, steps, 15))
            self.assertFalse(r["guaranteed_family"])
            self.assertEqual(len(set(r["subset"])), 14)
            self.assertEqual(
                sum(u in r["subset"] and v in r["subset"] for u, v in job["edges"]), 15
            )
            for cap in [0, steps - 1]:
                q = codegree_half(**job, max_subsets=cap)
                self.assertEqual(
                    (q["checked"], q["status"], q["subset"]), (cap, "inconclusive", None)
                )

    def test_cycle_shortcut(self):
        for n in [1, 2]:
            job = example(n)
            job["local_only"] = False
            r = codegree_half(**job, max_subsets=0)
            self.assertEqual(r["method"], "two_neighborhoods")
            self.assertEqual(r["minimum"], r["edges"])
            self.assertTrue(r["guaranteed_family"])

    def test_exhaustive_endpoint_costs(self):
        for n in [1, 2]:
            job = example(n)
            adj = _adjacency(28, job["edges"])
            x, y, z = codegree_half(**job)["marked_path"]
            halves = list(_local(adj, x, y, z, n))
            self.assertEqual(len(halves), 5034 if n == 1 else 5020)

            def count(group):
                return sum(j in adj[i] for i, j in combinations(group, 2))

            self.assertTrue(all(len(set(h)) == len(h) == 14 for h, _ in halves))
            actual = min(count(h) for h, kind in halves if kind == "isolate_endpoint")
            want = min(
                count(u)
                for v in ([x, z] if n == 1 else [y, z])
                for u in combinations(set(range(28)) - adj[v] - {v}, 13)
            )
            self.assertEqual(actual, want)

    def test_input(self):
        for field, bad in [
            ("max_subsets", True),
            ("max_subsets", 5035),
            ("max_subsets", -1),
            ("local_only", 1),
            ("vertices", 27),
            ("edges", []),
            ("edges", [[0, 0]]),
        ]:
            with self.assertRaises(ValueError):
                codegree_half(**dict(example(1), **{field: bad}))
        edges = [[i, 14 + (i + j) % 14] for i in range(14) for j in range(8)]
        with self.assertRaisesRegex(ValueError, "maximal"):
            codegree_half(28, edges)
