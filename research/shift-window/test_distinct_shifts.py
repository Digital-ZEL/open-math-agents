"""Regression examples for the integer-label workflow."""
import itertools
import unittest
from unittest.mock import patch
from pathlib import Path
import sys

scripts = Path(__file__).resolve().parents[1]/"scripts"
if scripts.is_dir():
    sys.path.insert(0,str(scripts))
import distinct_shifts as ds


class TestDistinctShifts(unittest.TestCase):
    def test_exception(self):
        shifts = [-8]*3+[4]*3
        r = ds.distinct_shifts(36,25,shifts,99,1554)
        self.assertEqual(r["prefixes"][-1]["residue_gain"],4)
        self.assertEqual(r["minimum"],1558)
        self.assertEqual(r["theorem"],"DistinctShifts.modular")
        self.assertFalse(r["within_limit"])
        self.assertEqual(ds.check_assignment(36,25,shifts,r["witness"],99),1558)
        self.assertEqual([l["excess"] for l in r["excluded_levels"]],[2,3])

    def test_every_uniform_sign_pattern(self):
        k = 10**75
        for d in range(1,8):
            for m in range(7):
                h,b = divmod(m,d)
                for row in itertools.product((-d,d),repeat=m):
                    r = ds.distinct_shifts(k,-4,list(row))
                    self.assertEqual(r["minimum"],k*(k-9)//2+d*row.count(-d)+
                                     d*d*h*(h-1)//2+d*h*b)
                    self.assertEqual(r["states"],0)
                    self.assertLessEqual(len(r["witness"]["unpaired"]),m+1)

    def test_sign_change_and_translation(self):
        for d in (1,3,7):
            s = [d,-4,2]
            a = ds.distinct_shifts(5,-13,s,0)
            b = ds.distinct_shifts(5,7,[-d,-4,2],20)
            self.assertIsNotNone(a["minimum"])
            self.assertEqual(b["minimum"]-a["minimum"],100+d)

    def test_finite_fallback(self):
        self.assertEqual(ds.distinct_shifts(4,0,[2,2,2],6)["minimum"],8)
        self.assertEqual(ds.distinct_shifts(8,0,[4,8,10],10)["finite_states"],6)
        for args in [(2,0,[1,2],3),(1,-3,[0],2),(4,0,[1]*3,5),
                     (1,0,[5],4),(2,0,[1,2,3],8)]:
            r = ds.distinct_shifts(*args,sum_limit=99)
            self.assertEqual(r["status"],"infeasible")
            self.assertFalse(r["within_limit"])

    def test_supplied_solution(self):
        w = {"unpaired":[[1,2]],"pairs":[[4,3],[6,8]]}
        r = ds.distinct_shifts(4,1,[-1,2],witness=w)
        self.assertEqual(r["supplied_sum"],13)
        for bad in ({"unpaired":[[1,3]],"pairs":[[4,3],[6,8]]},
                    {"unpaired":[[1,2]],"pairs":[[4,3],[2,4]]},
                    {"unpaired":[[1,2]],"pairs":[[4,3],[6,7]]},
                    {"unpaired":[[1,True]],"pairs":[[4,3],[6,8]]}):
            with self.assertRaises(ValueError):
                ds.distinct_shifts(4,1,[-1,2],witness=bad)
        with self.assertRaises(ValueError):
            ds.distinct_shifts(4,1,[-1,2],upper=7,witness=w)

    def test_incomplete_search_is_only_a_bound(self):
        with patch.object(ds,"STATE_LIMIT",0):
            r = ds.distinct_shifts(36,25,[-8]*3+[4]*3,99,1557,window_states=0)
            self.assertEqual(r["status"],"bounds")
            self.assertEqual(r["lower_bound"],1556)
            self.assertIsNone(r["minimum"])
            self.assertIsNone(r["within_limit"])
            self.assertEqual(r["excluded_levels"],[])

    def test_invalid_types(self):
        for args in [(True,0,[]),(5,False,[2]),(-1,2,[]),(1,2,[True]),(1,2,[2.0]),
                     (1,2,(1,)),(0,2,[],1),(1,0,[1],True),(3,2,[],None,False)]:
            with self.assertRaises(ValueError):
                ds.distinct_shifts(*args)

    def test_uniform_finite_tight(self):
        for width in range(1,20):
            for step in range(1,width+1):
                capacity = sum((1+(width-1-j)//step)//2 for j in range(step))
                for count in range(width+1):
                    for m in range(1,min(count,width-count)+1):
                        r = ds.distinct_shifts(count,-3,[step]*m,width-4)
                        self.assertEqual(r["status"],"exact" if m<=capacity else "infeasible")
        d = 10**120
        r = ds.distinct_shifts(d+9,1,[d,-d],d+12)
        self.assertEqual(r["minimum"],(d+9)*(d+10)//2+d)

    def test_empty(self):
        r = ds.distinct_shifts(0,0,[],0,0)
        self.assertEqual(r["minimum"],0)
        self.assertTrue(r["within_limit"])
        self.assertEqual(ds.distinct_shifts(3,-2,[])["minimum"],-3)


if __name__ == "__main__":
    unittest.main()
