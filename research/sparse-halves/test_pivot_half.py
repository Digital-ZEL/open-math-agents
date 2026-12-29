from itertools import combinations
from pathlib import Path
from math import comb
from random import Random
import json
import sys
import unittest

root = Path(__file__).resolve().parents[1]
if (root/"scripts").is_dir():
    sys.path.insert(0,str(root/"scripts"))
from pivot_half import pivot_half


def oracle(n,edges):
    best,ways = 10**9,0
    for choice in combinations(range(n),n//2):
        vertices = set(choice)
        cost = sum(x in vertices and y in vertices for x,y in edges)
        if cost<best:
            best,ways = cost,0
        ways += int(cost==best)
    return best,ways


class Pivot(unittest.TestCase):
    def compare(self,n,edges,pivot=None):
        r=pivot_half(n,edges,pivot=pivot)
        self.assertEqual((r["minimum_induced_edges"],r["optimal_subsets"]),oracle(n,edges))
        chosen = set(r["subset"])
        self.assertEqual(len(chosen),n//2)
        self.assertEqual(r["induced_edges"],[[x,y] for x,y in edges if x in chosen and y in chosen])

    def test_all_small(self):
        seen=0
        for n in range(1,6):
            pairs=list(combinations(range(n),2))
            for mask in range(1<<len(pairs)):
                edges=[list(p) for i,p in enumerate(pairs) if mask>>i&1]
                if any(all(list(p) in edges for p in combinations(t,2)) for t in combinations(range(n),3)):
                    with self.assertRaises(ValueError):
                        pivot_half(n,edges)
                else:
                    for v in range(n):
                        self.compare(n,edges,v)
                    seen+=1
        self.assertEqual(seen,439)

    def test_random(self):
        rng=Random(12822)
        for n in range(6,16):
            for _ in range(10):
                pairs=list(combinations(range(n),2))
                rng.shuffle(pairs)
                adj=[set() for _ in range(n)]
                edges=[]
                for x,y in pairs:
                    if rng.random()<0.42 and not adj[x]&adj[y]:
                        adj[x].add(y)
                        adj[y].add(x)
                        edges.append([x,y])
                self.compare(n,edges)

    def test_large_star_and_ties(self):
        r=pivot_half(100,[[0,i] for i in range(1,100)])
        self.assertEqual((r["residual_subsets"],r["minimum_induced_edges"],r["optimal_subsets"]),(1,0,comb(99,50)))
        self.assertEqual(pivot_half(6,[])["optimal_subsets"],20)
        self.assertEqual(pivot_half(10,[[i,j] for i in range(5) for j in range(5,10)])["optimal_subsets"],2)

    def test_doubled(self):
        p=Path(__file__).with_name("circulant.json")
        if not p.is_file():
            p=root/"examples/erdos23-circulant.json"
        graph=json.loads(p.read_text())
        r=pivot_half(**graph)
        self.assertEqual(r["minimum_induced_edges"],8)
        self.assertTrue(r["meets_bound"])
        self.assertEqual((r["minimum_induced_edges"],r["optimal_subsets"]),oracle(22,graph["edges"]))

    def test_budget(self):
        self.assertIsNone(pivot_half(22,[],max_subsets=4)["meets_bound"])
        self.assertEqual(pivot_half(6,[],max_subsets=None)["optimal_subsets"],20)
        for n,e in [(0,[]),(True,[]),(3,[[1,1]]),(3,[[0,1],[1,0]]),(3,[[1,3]]),(3,[[0,False]])]:
            with self.assertRaises(ValueError):
                pivot_half(n,e)
        with self.assertRaises(ValueError):
            pivot_half(5,[],pivot=True)


if __name__=="__main__":
    unittest.main()
