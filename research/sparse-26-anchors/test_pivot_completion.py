"""Compare the residual search to direct graph construction on small orders."""
from itertools import combinations, combinations_with_replacement
import json
from pathlib import Path
import sys
import unittest

root = Path(__file__).resolve().parents[1]
if (root / "scripts").is_dir():
    sys.path.insert(0, str(root / "scripts"))
from pivot_completion import pivot_completion


def build(n, d, edges, cols):
    t = n-1-d
    return (edges + [[t+j, n-1] for j in range(d)] +
            [[i, t+j] for j, mask in enumerate(cols) for i in range(t) if mask >> i & 1])


def check_graph(n, d, edges):
    adj = [set() for i in range(n)]
    for i, j in edges:
        adj[i].add(j)
        adj[j].add(i)
    if max(map(len, adj)) != d:
        return False
    return all((j in adj[i]) == adj[i].isdisjoint(adj[j]) for i, j in combinations(range(n), 2))


def minimum(n, edges):
    return min(sum(i in group and j in group for i, j in edges)
               for group in combinations(range(n), n//2))


def brute(n, d, edges):
    # No maximal-column, deletion or coverage pruning. Test the whole graph.
    t = n-1-d
    masks = [m for m in range(1, 1 << t) if m.bit_count() < d]
    best = -1
    for cols in combinations_with_replacement(masks, d):
        graph = build(n, d, edges, cols)
        if check_graph(n, d, graph):
            best = max(best, minimum(n, graph))
    return best


def example():
    p = Path(__file__).with_name("example.json")
    if not p.is_file():
        p = root / "examples/erdos128-completion.json"
    return json.loads(p.read_text())


class Completion(unittest.TestCase):
    def test_all_small_residuals(self):
        for n, d in [(4, 1), (6, 2), (8, 3)]:
            t = n-1-d
            pairs = list(combinations(range(t), 2))
            for m in range(1 << len(pairs)):
                edges = [list(p) for k, p in enumerate(pairs) if m >> k & 1]
                if any([i, j] in edges and [i, k] in edges and [j, k] in edges
                       for i, j, k in combinations(range(t), 3)):
                    continue
                best = brute(n, d, edges)
                for b in range(4):
                    r = pivot_completion(n, d, edges, b)
                    self.assertEqual(r["status"], "extension" if best >= b else "excluded")
                    if r["extension"]:
                        graph = build(n, d, edges, r["extension"]["column_masks"])
                        self.assertTrue(check_graph(n, d, graph))
                        self.assertGreaterEqual(minimum(n, graph), b)

    def test_example(self):
        job = example()
        r = pivot_completion(**job)
        self.assertEqual(r["status"], "excluded")
        self.assertEqual((r["columns"], r["terminals"]), (6, 70))
        witness = r["example"]
        graph = build(26, 9, job["edges"], witness["column_masks"])
        self.assertTrue(check_graph(26, 9, graph))
        selected = set(witness["subset"])
        self.assertEqual(len(selected), 13)
        self.assertEqual(sum(i in selected and j in selected for i, j in graph), witness["edges"])
        self.assertLessEqual(witness["edges"], 13)

    def test_budget(self):
        for limit in ["max_nodes", "max_checks"]:
            r = pivot_completion(**example(), **{limit: 0})
            self.assertEqual(r["status"], "inconclusive")
            self.assertIsNone(r["extension"])
        self.assertEqual(pivot_completion(8, 3, [], 1, max_nodes=0)["status"], "excluded")

    def test_seventeen(self):
        path = Path(__file__).with_name("seventeen.json")
        if not path.is_file():
            path = root / "examples/erdos128-seventeen.json"
        args = json.loads(path.read_text())
        r = pivot_completion(**args)
        self.assertEqual((r["residual_order"], r["status"]), (17, "excluded"))
        mask = r["example"]["residual_mask"]
        self.assertEqual(mask.bit_count(), 12)
        self.assertEqual(sum((mask >> i & 1) * (mask >> j & 1) for i, j in args["edges"]), 13)
        self.assertEqual(pivot_completion(**args, floor=12, max_nodes=0)["status"], "inconclusive")
        with self.assertRaises(ValueError):
            pivot_completion(26, 7, [])

    def test_bad_input(self):
        for args in [(8, 3, [[0, 0]]), (8, 3, [[1, 0], [0, 1]]),
                     (8, 3, [[0, 1], [1, 2], [0, 2]]), (8, 3, [[0, 4]]),
                     (8, 3, [[0, False]]), (9, 3, []), (8, True, []), (8, 4, []),
                     (8, 3, [], -1), (8, 3, [], 2, -1), (8, 3, [], 0, 10, True), (36, 14, [])]:
            with self.assertRaises(ValueError):
                pivot_completion(*args)


if __name__ == "__main__":
    unittest.main()
