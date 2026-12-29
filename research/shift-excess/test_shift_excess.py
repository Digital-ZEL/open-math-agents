from itertools import combinations_with_replacement
from pathlib import Path
import sys
import unittest
from unittest.mock import patch

scripts = Path(__file__).resolve().parents[1]/"scripts"
if scripts.is_dir():
    sys.path.insert(0,str(scripts))
from distinct_shifts import check_assignment,distinct_shifts
from shift_excess import shift_excess


class ShiftExcess(unittest.TestCase):
    def test_compact_six_pair_template(self):
        shifts = [-8]*3+[4]*3
        r = shift_excess(shifts,count=36,lower=25)
        self.assertEqual(r["excess"],28)
        self.assertEqual(r["minimum"],1558)
        self.assertEqual([r[x]["count"] for x in ("first","last")],[6,26])
        w = dict(pairs=[[13,5],[11,3],[9,1],[8,12],[2,6],[0,4]],unpaired=[])
        self.assertEqual(check_assignment(6,0,shifts,w,13),43)
        for k in range(6,51):
            pairs = [[x+k-6,y+k-6] for x,y in w["pairs"]]
            lifted = dict(pairs=pairs,unpaired=[[0,k-7]] if k>6 else [])
            self.assertEqual(check_assignment(k,0,shifts,lifted,k+7),k*(k-1)//2+28)

    def test_all_counts(self):
        for m in range(1,5):
            for row in combinations_with_replacement(range(1,7),m):
                ds = [(-1)**i*x for i,x in enumerate(row)]
                result = shift_excess(ds)
                self.assertEqual(result["status"],"constant")
                self.assertIsNone(result["minimum"])
                self.assertEqual(result["first"]["excess"],result["last"]["excess"])
                k,a = m+1,-4
                other = distinct_shifts(k,a,ds,window_states=None)
                self.assertEqual(result["excess"],other["minimum"]-k*(2*a+k-1)//2)

    def test_reuse(self):
        ds = [1,-1,7,50]
        for k in [4,5,50,10**100]:
            r = shift_excess(ds,count=k,lower=-5)
            self.assertEqual(r["stabilizes_by"],6)
            self.assertEqual(r["excess"],2)
            self.assertEqual(r["minimum"],k*(k-11)//2+2)
            self.assertEqual(check_assignment(k,-5,ds,r["witness"]),r["minimum"])
            self.assertEqual(r["witness"]["unpaired"],[] if k==4 else [[-5,k-10]])

    def test_unbounded_lengths(self):
        ds = [1,-2]+[10**130+i for i in range(1000)]
        r = shift_excess(ds,count=10**100,lower=-1)
        self.assertEqual(r["status"],"constant")
        self.assertEqual((r["retained_shifts"],r["stabilizes_by"],r["excess"]),(2,1002,3))
        self.assertEqual(len(r["template"]),1002)

    def test_empty_and_invalid(self):
        self.assertEqual(shift_excess([],4,-1)["minimum"],2)
        self.assertEqual(shift_excess([])["excess"],0)
        self.assertEqual(shift_excess([0])["status"],"infeasible")
        for ds,k in [([True],1),([2],False),([1,2],1),((1,),2)]:
            with self.assertRaises(ValueError):
                shift_excess(ds,count=k)
        with self.assertRaises(TypeError):
            shift_excess([1,2],upper=7)

    def test_no_unchecked_extrapolation(self):
        # Exercise both reporting branches, including a hypothetical decrease.
        def mock(k,v):
            x = None if v is None else k*(k-1)//2+v
            return dict(model={"shifts":[1,2]},minimum=x,lower_bound=k*(k-1)//2)
        for v,state in [(None,"inconclusive"),(0,"decreases")]:
            with patch("shift_excess.shift_kernel",side_effect=[mock(2,1),mock(6,v)]):
                r = shift_excess([1,2],10)
                self.assertEqual(r["status"],state)
                self.assertIsNone(r["minimum"])
                self.assertNotIn("witness",r)


if __name__=="__main__":
    unittest.main()
