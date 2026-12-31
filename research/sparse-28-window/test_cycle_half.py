from itertools import combinations
from pathlib import Path
import json, sys, unittest

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from cycle_half import cycle_half


def example():
    here = Path(__file__).resolve().parent
    return json.loads(
        (
            (here.parent / "examples/erdos128-cycle.json")
            if scripts.is_dir()
            else here / "cycle.json"
        ).read_text()
    )


class Cycles(unittest.TestCase):
    def test_example(self):
        job = example()
        result = cycle_half(**job)
        self.assertEqual(result["anchors"], [2, 11])
        self.assertEqual((result["outside_edges"], result["four_cycles"]), (19, 38))
        self.assertTrue(result["guaranteed_family"] and result["complete"])
        self.assertEqual((result["choices"], result["checked"]), (1276, 1276))
        self.assertEqual(result["status"], "witness")
        half = set(result["subset"])
        self.assertEqual(len(half), 14)
        self.assertEqual(result["edges"], 12)
        self.assertEqual(sum(i in half and j in half for i, j in job["edges"]), 12)

    def test_eight(self):
        here = Path(__file__).resolve().parent
        path = (
            here.parent / "examples/erdos128-eight.json"
            if scripts.is_dir()
            else here / "eight.json"
        )
        job = json.loads(path.read_text())
        result = cycle_half(**job)
        self.assertEqual(result["anchors"], [0, 4])
        self.assertTrue(result["guaranteed_family"])
        self.assertEqual(
            (result["four_cycles"], result["checked"], result["edges"]), (22, 5020, 12)
        )
        self.assertEqual(result["status"], "witness")
        limited = cycle_half(**job, max_subsets=0)
        self.assertTrue(limited["guaranteed_family"])
        self.assertEqual(limited["status"], "inconclusive")
        self.assertFalse(cycle_half(**job, pivot=26)["guaranteed_family"])

    def test_rooted(self):
        job = example()
        adj = [{j if i == v else i for i, j in job["edges"] if v in (i, j)} for v in range(28)]
        for root in range(28):
            result = cycle_half(**job, pivot=root)
            options = []
            for y in adj[root]:
                cycles = sum(b in adj[a] for a in adj[root] - {y} for b in adj[y] - {root})
                if cycles >= 24:
                    options.append((cycles, y))
            self.assertEqual((result["four_cycles"], result["anchors"][1]), min(options))
            self.assertEqual(result["anchors"][0], root)
            self.assertEqual(result["status"], "witness")
        for pivot in (False, -1, 28, "0"):
            with self.assertRaises(ValueError):
                cycle_half(**job, pivot=pivot)
        self.assertEqual(cycle_half(2, [[0, 1]], pivot=1)["edges"], 0)

    def test_limit(self):
        for stop in (0, 1, 2, 504, 1275):
            r = cycle_half(**example(), max_subsets=stop)
            self.assertFalse(r["complete"])
            self.assertEqual(r["checked"], stop)
            if not stop:
                self.assertEqual(r["status"], "inconclusive")
                self.assertIsNone(r["subset"])
            else:
                self.assertEqual(len(r["subset"]), 14)
                self.assertEqual(r["status"], "witness" if r["edges"] <= 15 else "inconclusive")

    def test_family_by_exhaustion(self):
        # Brute force on a collection of cycles, complete bipartite graphs and the Petersen graph.
        cases = [(n, [[i, (i + 1) % n] for i in range(n)]) for n in range(4, 14)]
        cases.extend((2 * d, [[i, j + d] for i in range(d) for j in range(d)]) for d in range(1, 7))
        cases.append(
            (
                10,
                [[i, (i + 1) % 5] for i in range(5)]
                + [[i + 5, 5 + (i + 2) % 5] for i in range(5)]
                + [[i, i + 5] for i in range(5)],
            )
        )
        for n, edges in cases:
            res = cycle_half(n, edges)
            V = set(range(n))
            ns = [{v if i == u else u for u, v in edges if i in (u, v)} for i in range(n)]

            def cost(subset):
                return sum(i in subset and j in subset for i, j in edges)

            def squares(i, j):
                return sum(b in ns[a] for a in ns[i] - {j} for b in ns[j] - {i})

            x, y = res["anchors"]
            self.assertEqual(squares(x, y), max(squares(i, j) for i, j in edges))
            self.assertEqual(cost(set(res["subset"])), res["edges"])
            outside = V - ns[x] - ns[y]
            self.assertEqual(res["outside"], sorted(outside))
            self.assertEqual(
                res["edges"],
                min(
                    cost(set(S) | {i})
                    for i, j in ((x, y), (y, x))
                    for S in combinations((ns[j] - {i}) | outside, n // 2 - 1)
                ),
            )
            self.assertFalse(res["guaranteed_family"])

    def test_validation(self):
        for n, edges in [
            (2, []),
            (4, [[0, 1]]),
            (3, [[0, 1], [1, 2], [0, 2]]),
            (6, [[0, 1], [1, 0]]),
            (True, []),
        ]:
            with self.assertRaises(ValueError):
                cycle_half(n, edges)
        for stop in (True, -1, 1000001, 0.5):
            with self.assertRaises(ValueError):
                cycle_half(**example(), max_subsets=stop)


if __name__ == "__main__":
    unittest.main()
