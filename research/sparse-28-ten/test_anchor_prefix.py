from pathlib import Path
import json
import sys
import unittest
from itertools import combinations, product

root = Path(__file__).resolve().parents[1]
if (root / "scripts").is_dir():
    sys.path.insert(0, str(root / "scripts"))
from anchor_prefix import anchor_prefix
from edge_anchors import edge_anchors


class Prefix(unittest.TestCase):
    def test_assignment(self):
        f = Path(__file__).with_name("prefix.json")
        if not f.is_file():
            f = root / "examples/erdos128-prefix.json"
        job = json.loads(f.read_text())
        g = edge_anchors(**{k: v for k, v in job.items() if k != "vertices"})
        self.assertEqual(g["status"], "maximal")
        for all_sets in (True, False):
            for size in range(4, 9):
                r = anchor_prefix(**dict(job, rows=job["rows"][:size]), all_subsets=all_sets)
                if size == 4:
                    self.assertEqual(r["status"], "retained")
                    continue
                self.assertEqual(r["status"], "excluded")
                self.assertEqual(len(set(r["subset"])), 14)
                induced = [p for p in g["edges"] if set(p) <= set(r["subset"])]
                self.assertEqual(sorted(r["induced"]), sorted(induced))
                self.assertEqual(len(induced), 15)
                self.assertEqual(sum(r["fees"]), 15)

    def test_all_subsets(self):
        # Direct enumeration of every side selection, on two unequal sides.
        for masks in product(range(8), repeat=3):
            rows = [[x, 1 << i] for i, x in enumerate(masks)]
            for k in (1, 2, 3):
                r = anchor_prefix(12, 3, 4, [], rows, k, True)
                possible = []
                for s in (0, 1):
                    for j in range(1, 4):
                        for items in combinations(range(3), j):
                            for columns in combinations(range(3+s), 5-j):
                                possible.append(sum((rows[t][s] >> c) & 1
                                                    for t in items for c in columns))
                self.assertEqual(r["status"] == "excluded", min(possible) < k)

    def test_invalid(self):
        for args in [(6, 2, 3, [], []), (8, 2, 2, [[0, 1]], [[1, 2], [1, 1]]),
                     (9, 3, 2, [], [[8, 1]]), (8, 2, 2, [], [[0, True]]),
                     (8, 2, 2, [], [], -1), (21, 2, 2, [], [[0, 0]]*15, None, True)]:
            with self.assertRaises(ValueError):
                anchor_prefix(*args)
