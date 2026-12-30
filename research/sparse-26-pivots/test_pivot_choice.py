from itertools import combinations
from pathlib import Path
import json
import sys
import unittest

root = Path(__file__).resolve().parents[1]
if (root / "scripts").is_dir():
    sys.path.insert(0, str(root / "scripts"))
from pivot_choice import pivot_choice


class Choice(unittest.TestCase):
    def test_triangle_free_through_six(self):
        count = 0
        for n in range(1, 7):
            pairs = list(combinations(range(n), 2))
            for mask in range(1 << len(pairs)):
                adj = [set() for _ in range(n)]
                edges = []
                for j, (x, y) in enumerate(pairs):
                    if mask >> j & 1:
                        if adj[x] & adj[y]:
                            break
                        edges.append([x, y])
                        adj[x].add(y)
                        adj[y].add(x)
                else:
                    count += 1
                    r = pivot_choice(n, edges)
                    d = max(map(len, adj))
                    direct = {}
                    for i in range(n):
                        if len(adj[i]) == d:
                            keep = set(range(n)) - adj[i] - {i}
                            direct[i] = sum(x in keep and y in keep for x, y in edges)
                    self.assertEqual(r["costs"], [list(item) for item in direct.items()])
                    self.assertEqual(r["pivot"], min(direct, key=direct.get))
                    self.assertEqual(len(r["residual"]), min(direct.values()))
                    self.assertEqual(r["weights"], [len(adj[i] & adj[r["pivot"]])
                                                    for i in r["residual_labels"]])
                    sums = []
                    for x, y in edges:
                        if x in direct and y in direct:
                            total = direct[x]+direct[y]
                            sums.append(total)
                            other = set(range(n))-adj[x]-adj[y]
                            self.assertEqual(total, sum(len(adj[i]) for i in other))
                            self.assertLessEqual(total, (n-2*d)*d)
                            self.assertEqual(total == (n-2*d)*d, all(i in direct for i in other))
                    self.assertEqual(r["max_pairs"], len(sums))
                    if sums:
                        self.assertEqual(r["pair"]["residual_sum"], min(sums))
                    else:
                        self.assertIsNone(r["pair"])
        self.assertEqual(count, 1+2+7+41+388+5789)

    def test_example(self):
        path = Path(__file__).with_name("choice.json")
        if not path.exists():
            path = root / "examples/erdos128-choice.json"
        r = pivot_choice(**json.loads(path.read_text()))
        self.assertEqual((r["degree"], r["pivot"], r["residual_edges"]), (9, 18, 30))
        self.assertIn([25, 33], r["costs"])
        self.assertEqual(r["pair"]["deficit"], 9)

    def test_errors(self):
        for edges in [[[1, 0], [0, 1]], [[1, 1]], [[1, 3]], [[1, True]],
                      [[0, 1], [1, 2], [2, 0]], [[1]], None]:
            with self.assertRaises(ValueError):
                pivot_choice(3, edges)
        with self.assertRaises(ValueError):
            pivot_choice(True, [])


if __name__ == "__main__":
    unittest.main()
