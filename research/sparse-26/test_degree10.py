"""Cross-check the component reduction, label orbits and all graph witnesses."""

from itertools import combinations, product
import unittest

from degree10 import A, masks, search, shapes, value


def partitions(left, first=(1, 1)):
    yield (), left
    for a in range(1, 6):
        for b in range(1, a + 1):
            if (a, b) < first or a + b > left:
                continue
            for tail, z in partitions(left - a - b, (a, b)):
                yield ((a, b),) + tail, z


def direct(components, z, fees):
    # Count selected vertices in both parts of each component independently.
    best = 100
    choices = [list(product(range(a + 1), range(b + 1))) for a, b in components]
    for counts in product(*choices):
        left = 8 - sum(a + b for a, b in counts)
        if 0 <= left <= z:
            cost = 5 * left + sum(i * j + i * f + j * (5 - f) for (i, j), f in zip(counts, fees))
            best = min(best, cost)
    return best


class DegreeTen(unittest.TestCase):
    def test_shapes(self):
        initial, final = 0, set()
        floors = {12: 14, 13: 17, 14: 20, 15: 24}
        for l in range(3):
            n = 15 - l
            for C, z in partitions(n):
                m = sum(a * b for a, b in C)
                if z + sum(max(t) for t in C) > 9 or m < floors[n]:
                    continue
                if m - max(max(t) for t in C) < floors[n - 1]:
                    continue
                initial += 1
                allowed = set()
                for fees in product(range(6), repeat=len(C)):
                    if 0 not in fees and 5 not in fees:
                        continue
                    v = direct(C, z, fees)
                    self.assertEqual(v, value(C, z, fees))
                    if v >= 14:
                        allowed.add(fees)
                if all(
                    any(f[i] == 0 and tuple(5 - x for x in f) in allowed for f in allowed)
                    for i in range(len(C))
                ):
                    final.add((l, C, z))
        self.assertEqual((initial, len(final)), (64, 7))
        self.assertEqual(final, set(shapes()))

    def test_label_classes(self):
        all_sets = [sum(1 << j for j in u) for u in combinations(range(10), 5)]
        for l, k in {(l, len(C)) for l, C, z in shapes()}:
            lows = [15, 240][:l]
            groups = lows + [A ^ sum(lows)]

            def key(seq):
                # Multiset of membership vectors, separately within each initial cell.
                return tuple(
                    tuple(
                        sorted(
                            sum(1 << j for j, t in enumerate(seq) if t >> i & 1)
                            for i in range(10)
                            if g >> i & 1
                        )
                    )
                    for g in groups
                )

            want = {key(seq) for seq in product(all_sets, repeat=k)}
            reps = list(masks(groups, k))
            self.assertEqual(len(reps), len(want))
            self.assertEqual({key(seq) for seq in reps}, want)

    def test_witnesses(self):
        n = 0
        for W, E, U in search():
            graph = [set() for _ in range(26)]

            def add(i, j):
                self.assertNotIn(i, graph[j])
                graph[i].add(j)
                graph[j].add(i)

            for i, j in E:
                add(i, j)
            for j in range(10):
                add(15 + j, 25)
                for i, w in enumerate(W):
                    if w >> j & 1:
                        add(i, 15 + j)
            self.assertEqual(max(map(len, graph)), 10)
            self.assertTrue(
                all(
                    bool(graph[i] & graph[j]) == (j not in graph[i])
                    for i, j in combinations(range(26), 2)
                )
            )
            self.assertEqual(len(set(U)), 13)
            self.assertLessEqual(sum(len(graph[i] & set(U)) for i in U), 26)
            n += 1
        self.assertEqual(n, 562)


if __name__ == "__main__":
    unittest.main()
