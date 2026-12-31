import sys, unittest
from pathlib import Path
from itertools import combinations

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from test_support_projection import example
from cycle_window import cycle_window


class Window(unittest.TestCase):
    def test_example(self):
        job = example("eight")
        r = cycle_window(**job, max_subsets=0)
        self.assertEqual((r["minimum"], r["maximum"]), (12, 22))
        self.assertTrue(r["saturated"])
        self.assertEqual(r["method"], "two_neighborhoods")
        self.assertEqual(len(set(r["subset"])), 14)
        self.assertEqual(sum(i in r["subset"] and j in r["subset"] for i, j in job["edges"]), 12)
        self.assertEqual(r["checked"], 0)
        adj = [set() for _ in range(28)]
        for i, j in job["edges"]:
            adj[i].add(j)
            adj[j].add(i)
        for i, t in enumerate(r["vertices"]):
            costs = [sum(b in adj[a] for a in adj[i] - {j} for b in adj[j] - {i}) for j in adj[i]]
            self.assertEqual(costs.count(17), t["incident_17"])
            self.assertEqual(t["squares"], sum(costs) - 109)
            self.assertEqual(sum(t["histogram"]), 19)

    def test_tie(self):
        job = example("tie")
        adj = [set() for _ in range(28)]
        for i, j in job["edges"]:
            adj[i].add(j)
            adj[j].add(i)
        self.assertIn(1, adj[0])
        self.assertEqual(sum(b in adj[a] for a in adj[0] - {1} for b in adj[1] - {0}), 19)
        for i in (0, 1):
            self.assertGreater(adj.count(adj[i]), 1)
            available = set(range(28)) - adj[i] - {i}
            self.assertEqual(
                min(
                    sum(b in adj[a] for a, b in combinations(group, 2))
                    for group in combinations(available, 13)
                ),
                16,
            )
        from cycle_half import cycle_half

        out = cycle_half(**job)
        self.assertEqual(out["anchors"], [2, 10])
        self.assertEqual(out["four_cycles"], 19)
        self.assertTrue(out["guaranteed_family"])
        self.assertEqual(out["edges"], 12)
        for x in out["anchors"]:
            self.assertEqual(adj.count(adj[x]), 1)

    def test_bipartite(self):
        edges = [[i, 14 + (i + j) % 14] for i in range(14) for j in range(8)]
        r = cycle_window(28, edges, 0)
        self.assertFalse(r["saturated"])
        self.assertGreater(r["minimum"], 15)
        self.assertFalse(r["guaranteed_family"])
        self.assertEqual(r["status"], "inconclusive")
        self.assertIsNone(r["subset"])
        self.assertEqual(cycle_window(28, edges)["status"], "witness")

    def test_invalid(self):
        for args in [(28, []), (27, []), (28, [], True), (28, [], 5021), (28, [[1, 1]])]:
            with self.assertRaises(ValueError):
                cycle_window(*args)
