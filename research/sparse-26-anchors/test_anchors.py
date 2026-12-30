from itertools import combinations
from pathlib import Path
import json
import sys
import unittest

root = Path(__file__).resolve().parents[1]
if (root / "scripts").is_dir():
    sys.path.insert(0, str(root / "scripts"))
from edge_anchors import edge_anchors, split_edge
from anchor_bounds import anchor_bounds
from neighborhood_half import neighborhood_half


def sample(name):
    file = Path(__file__).with_name(name+".json")
    if not file.exists():
        file = root / ("examples/erdos128-"+name+".json")
    return json.loads(file.read_text())


def graphs(n):
    pairs = list(combinations(range(n), 2))
    for mask in range(1 << len(pairs)):
        adj = [set() for i in range(n)]
        edges = []
        for k, (i, j) in enumerate(pairs):
            if mask >> k & 1:
                if adj[i] & adj[j]:
                    break
                adj[i].add(j)
                adj[j].add(i)
                edges.append([i, j])
        else:
            yield edges, adj


class Anchors(unittest.TestCase):
    def test_roundtrip(self):
        total = 0
        for n in range(2, 7):
            for edges, adj in graphs(n):
                if any(not adj[i] & adj[j] and j not in adj[i] for i, j in combinations(range(n), 2)):
                    continue
                for x, y in edges:
                    for pair in [[x, y], [y, x]]:
                        total += 1
                        data, labels = split_edge(n, edges, pair)
                        r = edge_anchors(**data)
                        self.assertEqual(r["status"], "maximal")
                        got = sorted(sorted([labels[i], labels[j]]) for i, j in r["edges"])
                        self.assertEqual(got, edges)
                        for p, m in zip(pair, r["residuals"]):
                            remaining = set(range(n))-adj[p]-{p}
                            self.assertEqual(m, sum(i in remaining and j in remaining for i, j in edges))
                        self.assertEqual(sum(r["residuals"]), r["core_degree_sum"])
        self.assertGreater(total, 2000)

    def test_all_small_halves(self):
        count = 0
        for n in (2, 4, 6):
            groups = list(map(set, combinations(range(n), n//2)))
            for edges, adj in graphs(n):
                count += 1
                d = max(map(len, adj))
                best = min(sum(i in g and j in g for i, j in edges) for g in groups
                           if any(len(row) == d and i not in g and (row <= g or g <= row)
                                  for i, row in enumerate(adj)))
                for b in range(best+1):
                    r = neighborhood_half(n, edges, b)
                    if b < best:
                        self.assertEqual(r["status"], "no_neighborhood_witness")
                    else:
                        self.assertEqual(r["status"], "witness")
                        half = set(r["subset"])
                        self.assertEqual(len(half), n//2)
                        self.assertEqual(sum(i in half and j in half for i, j in edges), best)
        self.assertEqual(count, 2+41+5789)

    def test_example(self):
        data = sample("anchors")
        graph = edge_anchors(**data)
        self.assertEqual(graph["edges"], sample("neighborhood")["edges"])
        self.assertEqual(graph["residuals"], [40, 40])
        self.assertEqual(graph["cross_edges"], 19)
        self.assertEqual(split_edge(26, graph["edges"], [24, 25]), (data, list(range(26))))
        r = neighborhood_half(**sample("neighborhood"))
        self.assertEqual((r["status"], r["edges"], len(r["subset"])), ("witness", 13, 13))
        self.assertEqual(neighborhood_half(**sample("neighborhood"), max_checks=0)["status"],
                         "inconclusive")

    def test_screen(self):
        r = anchor_bounds(**sample("bounds"))
        self.assertEqual((r["status"], r["residuals"], r["minimum_incidence"]),
                         ("retained", [38, 39], 28))
        empty = anchor_bounds([])
        self.assertEqual(empty["status"], "excluded")
        self.assertEqual(empty["obstruction"]["per_side"], 49)
        star = anchor_bounds([[0, j] for j in range(1, 8)])
        self.assertEqual(star["obstruction"]["rows"], [0])

    def test_uncovered(self):
        r = edge_anchors(1, 1, [], [[1, 0]])
        self.assertEqual(r["status"], "infeasible")
        self.assertIsNotNone(r["uncovered_pair"])
        with self.assertRaises(ValueError):
            split_edge(3, [[0, 1]], [0, 1])

    def test_validation(self):
        for masks in ([[True, 1]], [[2, 1]], [[1]], [[-1, 0]], "bad"):
            with self.assertRaises(ValueError):
                edge_anchors(1, 1, [], masks)
        with self.assertRaises(ValueError):
            edge_anchors(1, 1, [[0, 1]], [[1, 1], [1, 1]])
        for args in [(5, []), (0, []), (4, [[1, 1]]), (4, [[1, 0], [0, 1]]),
                     (6, [[0, 1], [1, 2], [0, 2]]), (4, [], True), (4, [], 0, -1)]:
            with self.assertRaises(ValueError):
                neighborhood_half(*args)
        with self.assertRaises(ValueError):
            anchor_bounds([[0, 10]])


if __name__ == "__main__":
    unittest.main()
