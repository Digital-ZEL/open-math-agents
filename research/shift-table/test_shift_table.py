from itertools import combinations_with_replacement
from pathlib import Path
import sys
import unittest
from unittest.mock import patch

scripts = Path(__file__).resolve().parents[1]/"scripts"
if scripts.is_dir():
    sys.path.insert(0,str(scripts))
from shift_table import shift_table, _table


class ShiftTable(unittest.TestCase):
    def check(self, ds, k, a):
        r = shift_table(ds,k,a,True)
        self.assertEqual(r["status"],"constant")
        w = r["witness"]
        self.assertEqual([y-x for x,y in w["pairs"]],ds)
        self.assertEqual(w["unpaired"],[[a,a+k-len(ds)-1]] if k>len(ds) else [])
        labels = {x for p in w["pairs"] for x in p}
        self.assertEqual(len(labels),2*len(ds))
        self.assertTrue(all(x>=a+k-len(ds) for x in labels))
        self.assertEqual(sum(x for x,y in w["pairs"])+sum((b+c)*(c-b+1)//2 for b,c in w["unpaired"]),r["minimum"])
        return r

    def test_table(self):
        self.assertEqual(len(_table()),31828)
        self.assertEqual(self.check([8]*9+[-16],40,-2)["minimum"],732)
        self.assertEqual(self.check([-8]*3+[4]*3,36,25)["minimum"],1558)
        self.assertEqual(self.check([1,3,3],3,0)["excess"],2)
        self.assertEqual(shift_table([1,3,3])["prefix_steps"][-1]["bound"],1)
        self.assertIsNone(shift_table([1,3,3])["minimum"])

    def test_integrity(self):
        _table.cache_clear()
        with patch("shift_table.DIGEST","bad"), self.assertRaisesRegex(ValueError,"digest"):
            shift_table([1,2])

    def test_small_oracle(self):
        # Enumerate disjoint pairs within the greedy cap, with one extra single.
        def brute(ds):
            n = len(ds)
            def visit(i,used,total):
                if i==n:
                    return total+min(x for x in range(2*n+1) if x not in used)
                return min((visit(i+1,used|{x,x+ds[i]},total+x)
                            for x in range(n*n+1-total) if x not in used and x+ds[i] not in used),
                           default=10**6)
            return visit(0,set(),0)
        for n in range(1,5):
            for ds in combinations_with_replacement(range(1,6),n):
                r = self.check(list(ds),n+1,0)
                self.assertEqual(r["minimum"],brute(ds))

    def test_large(self):
        k = 10**100
        self.assertEqual(self.check([1,-2]+[10**130+i for i in range(1000)],k,-1)["minimum"],k*(k-3)//2+3)
        self.check([1,-2,3]+[100]*7+[300]*5+[500]*10,56,-4)
        self.check([-10**50,4,4,12,7,3,1,10**90],12,-10**40)
        self.assertEqual(shift_table([1]*11)["status"],"inconclusive")

    def test_boundary(self):
        self.assertEqual(self.check([],4,-1)["minimum"],2)
        self.assertEqual(self.check([],0,-1)["minimum"],0)
        self.assertEqual(shift_table([0])["status"],"infeasible")
        for ds,k in [([True],1),([1],False),([1,2],1),((1,),2)]:
            with self.assertRaises(ValueError):
                shift_table(ds,k)
        with self.assertRaises(TypeError):
            shift_table([1,2],upper=4)


if __name__ == "__main__":
    unittest.main()
