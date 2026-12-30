from itertools import combinations
from pathlib import Path
import json
import sys
import unittest

root = Path(__file__).resolve().parents[1]
if (root / "scripts").is_dir():
    sys.path.insert(0, str(root / "scripts"))
from residual_cover import _maximal, _witness, residual_cover
from anchor_bounds import anchor_bounds


def example(name):
    p = Path(__file__).with_name(name+".json")
    if not p.exists():
        p = root / ("examples/erdos128-"+name+".json")
    return json.loads(p.read_text())


def small():
    for n in range(1, 6):
        pairs = list(combinations(range(n), 2))
        for g in range(1 << len(pairs)):
            adj = [0]*n
            for j, (x, y) in enumerate(pairs):
                if g >> j & 1:
                    if adj[x] & adj[y]:
                        break
                    adj[x] |= 1 << y
                    adj[y] |= 1 << x
            else:
                yield adj, [pair for j, pair in enumerate(pairs) if g >> j & 1]


class ResidualCover(unittest.TestCase):
    def test_all_small_columns(self):
        total = 0
        for graph, edges in small():
            n = len(graph)
            valid = []
            for c in range(1 << n):
                if any(c >> i & c >> j & 1 for i, j in edges):
                    continue
                if all(c >> i & 1 or a & c for i, a in enumerate(graph)):
                    valid.append(c)
            for mark in valid:
                total += 1
                found = list(_maximal(graph, mark, mark.bit_count()))
                self.assertEqual(sorted(found), [c for c in valid if c.bit_count() <= mark.bit_count()])
        self.assertGreater(total, 1000)

    def test_direct_counts(self):
        for graph, edges in small():
            n = len(graph)
            for owner in (None, 0, 1, (1 << n)-1):
                for size in range(n+1):
                    def count(group):
                        base = sum(i in group and j in group for i, j in edges)
                        return base if owner is None else base+1+sum(owner >> i & 1 for i in group)
                    best = min(map(count, combinations(range(n), size)))
                    self.assertIsNone(_witness(graph, len(edges), size, best, owner))
                    hit = _witness(graph, len(edges), size, best+1, owner)
                    self.assertEqual(hit["edges"], best)
                    self.assertEqual(count(hit["residual"]), best)

    def test_real_extensions(self):
        # All marked edges of the Petersen graph and Wagner graph at their actual half floors.
        for n in [8, 10]:
            if n == 8:
                adj = [{(i+j) % 8 for j in (-1, 1, 4)} for i in range(8)]
            else:
                labels = list(map(set, combinations(range(5), 2)))
                adj = [{j for j, y in enumerate(labels) if x.isdisjoint(y)} for x in labels]
            def count(group):
                return sum(j in adj[i] for i, j in combinations(group, 2))
            best = min(map(count, combinations(range(n), n//2)))
            for x in range(n):
                residual = sorted(set(range(n))-adj[x]-{x})
                edges = [[i, j] for i, j in combinations(range(len(residual)), 2)
                         if residual[i] in adj[residual[j]]]
                for y in adj[x]:
                    mark = [i for i, j in enumerate(residual) if j in adj[y]]
                    outside = count(set(residual)-adj[y])
                    is_best = outside == max(count(set(residual)-adj[z]) for z in adj[x])
                    r = residual_cover(n, 3, edges, mark, best, is_best)
                    self.assertEqual(r["status"], "retained")
                    self.assertEqual(r["outside_edges"], outside)

    def test_obstruction(self):
        r = residual_cover(**example("cover"))
        self.assertEqual(r["status"], "excluded")
        self.assertEqual(r["obstruction"]["reason"], "uncovered requirement")
        self.assertTrue(any("witness" in c for c in r["obstruction"]["rejected"]))

    def test_forced(self):
        r = residual_cover(**example("forced"))
        self.assertEqual(r["status"], "excluded")
        self.assertEqual(r["obstruction"]["upper_bound"], 48)
        self.assertEqual(r["obstruction"]["minimum"], 51)

    def test_revised_bounds(self):
        self.assertEqual(anchor_bounds(**example("bounds"))["residuals"], [38, 39])
        r = anchor_bounds([[i, j] for i in range(2) for j in range(2, 6)])
        self.assertFalse(set(r["residuals"]) & {36, 37})

    def test_bad_input(self):
        for values in [(8, 3, [[0, 1]], [0, 1]), (8, 3, [], [1, 1]), (8, 3, [], [0, True]),
                       (26, 7, [], []), (5, 2, [], [0]), (8, 3, [], [2, 3], -1),
                       (8, 3, [], [0, 1], None, 1), (8, 3, [[0, 5]], [0, 1])]:
            with self.assertRaises(ValueError):
                residual_cover(*values)
        self.assertEqual(residual_cover(8, 3, [], [0, 1])["status"], "excluded")


if __name__ == "__main__":
    unittest.main()
