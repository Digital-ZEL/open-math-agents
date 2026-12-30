from itertools import combinations, combinations_with_replacement
import json, sys, unittest
from pathlib import Path

root = Path(__file__).resolve().parents[1]
if (root / "scripts").is_dir():
    sys.path.insert(0, str(root / "scripts"))
from light_extension import light_extension


class Extension(unittest.TestCase):
    def test_example_and_limit(self):
        file = (
            (root / "examples/erdos128-extension.json")
            if (root / "scripts").is_dir()
            else Path(__file__).with_name("extension.json")
        )
        job = json.loads(file.read_text())
        result = light_extension(**job)
        self.assertEqual(
            (result["status"], result["reason"], result["choices"]), ("excluded", "pairs", 19)
        )
        self.assertEqual(light_extension(**job, max_nodes=0)["status"], "inconclusive")
        job["count"] = 1
        self.assertEqual(light_extension(**job)["status"], "retained")

    def test_bad_input(self):
        for e in [
            [[0, 0]],
            [[0, 1], [1, 0]],
            [[0, 1], [1, 2], [0, 2]],
            [[0, 3]],
            [[1, False]],
            ["01"],
        ]:
            with self.assertRaises(ValueError):
                light_extension(8, [1, 2, 2], e, 1)
        for args in [
            (7, [1], [], 2),
            (8, [3], [], 1),
            (9, [1] * 11, [], 1),
            (9, [2], [], 0),
            (9, [2], [], 18),
            (8, [2], [], True),
        ]:
            with self.assertRaises(ValueError):
                light_extension(*args)

    def test_capacity_and_core(self):
        self.assertEqual(light_extension(8, [1] * 6, [], 5)["reason"], "core")
        self.assertEqual(
            light_extension(9, [2] * 6, [[i, j] for i in range(3) for j in range(3, 6)], 12)[
                "status"
            ],
            "excluded",
        )

    def test_direct_pair_cost(self):
        # Enumerate small supports without the screening optimizations.
        for d in (8, 9):
            l = 14 - d
            edges = [[i, (i + 1) % l] for i in range(l)]
            for weights in combinations_with_replacement(range(1, d - 5), l):
                job = dict(degree=d, weights=list(weights), edges=edges, count=2)

                def possible():
                    masks = [set(i for i in range(l) if s >> i & 1) for s in range(1 << l)]
                    masks = [s for s in masks if not any(s.issuperset(e) for e in edges)]
                    for a, b in combinations_with_replacement(masks, 2):
                        E = (
                            edges
                            + [[i, l] for i in a]
                            + [[i, l + 1] for i in b]
                            + ([[l, l + 1]] if a.isdisjoint(b) else [])
                        )
                        w = list(weights) + [d - 5] * 2
                        if any(sum(i in e for e in E) + w[i] > d for i in range(l)):
                            continue

                        def fee(g):
                            return sum(w[i] for i in g) + sum(set(g).issuperset(e) for e in E)

                        if all(fee(g) >= 16 for g in combinations(range(l + 2), l)) and all(
                            fee(g) >= (11 if d == 8 else 9) for g in combinations(range(l), l - 1)
                        ):
                            return True
                    return False

                self.assertEqual(light_extension(**job)["status"] == "retained", possible())
