import sys, unittest
from itertools import combinations
from pathlib import Path

scripts = Path(__file__).resolve().parents[1] / "scripts"
if scripts.is_dir():
    sys.path.insert(0, str(scripts))
from neighbor_floors import neighbor_floors


class Floors(unittest.TestCase):
    def test_trial(self):
        r = neighbor_floors(13, 16, 19)
        self.assertEqual([x["floor"] for x in r["rows"]], [16, 19, 22, 28, 32, 36, 43])
        self.assertEqual(
            r["rows"][3]["rejected"][-1],
            dict(edges=27, by_degree={"4": "independent_maxima", "5": "independent_neighbors"}),
        )
        self.assertEqual(
            [x["floor"] for x in neighbor_floors(12, 15, 17)["rows"]], [15, 18, 21, 27, 31, 37]
        )

    def test_empty_and_impossible(self):
        self.assertEqual(neighbor_floors(2, 1, 9)["first_impossible"], 3)
        self.assertEqual([x["floor"] for x in neighbor_floors(3, 0, 12)["rows"]], [0] * 10)
        self.assertEqual(neighbor_floors(7, 9, 7)["status"], "bounds")

    def test_bad_input(self):
        for args in [(1, 1, 3), (2, 2, 4), (4, 2, 3), (3, True, 4), (5, -1, 8), (5, 0, 129)]:
            with self.assertRaises(ValueError):
                neighbor_floors(*args)

    def test_all_small_graphs(self):
        # Cross-check every initial bound on every labeled triangle-free graph up to order six.
        for n in range(3, 7):
            pairs = list(combinations(range(n), 2))
            masks = {
                k: [
                    sum(1 << pairs.index(e) for e in combinations(g, 2))
                    for g in combinations(range(n), k)
                ]
                for k in range(2, n + 1)
            }
            candidates = {}
            for bits in range(1 << len(pairs)):
                if any(bits & t == t for t in masks[3]):
                    continue
                for k, subsets in masks.items():
                    floor = min((bits & s).bit_count() for s in subsets)
                    for b in range(floor + 1):
                        candidates[k, b] = min(candidates.get((k, b), 100), bits.bit_count())
            for (k, b), size in candidates.items():
                r = neighbor_floors(k, b, n)
                self.assertEqual(r["status"], "bounds")
                self.assertLessEqual(r["rows"][-1]["floor"], size)
