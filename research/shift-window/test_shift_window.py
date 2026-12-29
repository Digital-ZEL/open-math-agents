"""Boundary, recovery and lift tests for mixed integer shifts."""
from pathlib import Path
import sys
import unittest

scripts = Path(__file__).resolve().parents[1]/"scripts"
if scripts.is_dir():
    sys.path.insert(0,str(scripts))
import distinct_shifts as ds


class ShiftWindows(unittest.TestCase):
    def test_exact_after_limits(self):
        args = (6,0,[1,2,21],21)
        for n in [0,1,2]:
            r = ds.distinct_shifts(*args,sum_limit=16,window_states=n)
            self.assertEqual(r["status"],"bounds")
            self.assertEqual(r["window_states"],n)
            self.assertFalse(r["window_complete"])
            self.assertIsNone(r["minimum"])
            self.assertIsNone(r["within_limit"])
        r = ds.distinct_shifts(*args,sum_limit=16,window_states=None)
        self.assertTrue(r["within_limit"])
        self.assertEqual(r["minimum"],16)
        self.assertTrue(r["window_complete"])
        self.assertEqual(r["starts_per_pair"],17)
        self.assertEqual(ds.check_assignment(6,0,[1,2,21],r["witness"],21),16)

    def test_only_one_place_for_the_longest_shift(self):
        for b in (21,10**180):
            r = ds.distinct_shifts(6,0,[b-1,b-1,b],b,0)
            self.assertEqual(r["status"],"infeasible")
            self.assertFalse(r["within_limit"])
            self.assertTrue(r["window_complete"])
            self.assertEqual(r["window_theorem"],"ShiftWindow.locality")
            t = ds.distinct_shifts(6,0,[1,1,b],b)
            self.assertEqual(t["minimum"],16)
            self.assertIn([0,b],t["witness"]["pairs"])

    def test_endpoints(self):
        self.assertEqual(list(ds._windows(19,-2,[5],None)),[(5,16,16)])
        self.assertEqual(list(ds._windows(19,-2,[5],8)),[(5,3,3)])
        self.assertEqual(list(ds._windows(19,-2,[2,5],None)),[(2,11,19),(5,11,19)])
        self.assertEqual(list(ds._windows(19,-2,[2,50],50)),[(2,11,19),(50,-2,0)])

    def test_stability_and_orientation(self):
        for k in [6,7,13,100,10**120]:
            for a in [-10**110,0,17]:
                z = ds.shift_kernel(k,a,[1,-2,8])
                self.assertEqual(z["model"],dict(count=6,lower=0,shifts=[1,2]))
                self.assertEqual(z["minimum"],k*(2*a+k-1)//2+3)
                self.assertEqual(z["cuts"],[dict(before=3,kept=2,gap=6,threshold=6)])
                self.assertEqual(z["minimum"],ds.check_assignment(k,a,[1,-2,8],z["witness"]))
                self.assertLessEqual(len(z["witness"]["unpaired"]),4)
        r = ds.shift_kernel(40,-3,[1,2,7],solve=False)
        self.assertEqual(r["model"]["count"],11)
        self.assertEqual(r["cuts"],[])
        self.assertEqual(r["status"],"reduced")
        self.assertNotIn("witness",r)

    def test_multiple_cuts(self):
        d = [1,-1,7,50]
        r = ds.shift_kernel(50,-5,d)
        self.assertEqual([x["kept"] for x in r["cuts"]],[3,2])
        self.assertEqual(r["model"],dict(count=6,lower=0,shifts=[1,1]))
        self.assertEqual(r["minimum"],977)
        self.assertEqual(r["offset"]+r["reduced_minimum"],977)
        self.assertEqual(ds.check_assignment(50,-5,d,r["witness"]),977)

    def test_long_input(self):
        k = 10**100
        shifts = [1,-2]+[i+10**130 for i in range(1000)]
        result = ds.shift_kernel(k,-1,shifts)
        self.assertEqual(result["model"],dict(count=6,lower=0,shifts=[1,2]))
        self.assertEqual(result["minimum"],k*(k-3)//2+3)
        self.assertEqual(ds.check_assignment(k,-1,shifts,result["witness"]),result["minimum"])

    def test_threshold_zero_and_repeated_lengths(self):
        for m in range(1,30):
            shifts = [-m]*m
            r = ds.shift_kernel(m,-m,shifts)
            self.assertEqual(r["model"],dict(count=0,lower=0,shifts=[]))
            self.assertEqual(r["minimum"],m*(m-1)//2)
        self.assertEqual(ds.shift_kernel(0,7,[])["minimum"],0)
        self.assertEqual(ds.shift_kernel(3,1,[])["minimum"],6)
        self.assertEqual(ds.shift_kernel(3,1,[0])["status"],"infeasible")
        self.assertEqual(ds.shift_kernel(0,1,[1])["status"],"infeasible")

    def test_type_errors(self):
        for x in [True,-1,2.5,"100"]:
            for f in [ds.shift_kernel,ds.distinct_shifts]:
                with self.assertRaises(ValueError):
                    f(20,-1,[1,10],window_states=x)
        with self.assertRaises(ValueError):
            ds.shift_kernel(3,0,[2],solve=1)
        with self.assertRaises(TypeError):
            ds.shift_kernel(3,0,[2],upper=6)


if __name__=="__main__":
    unittest.main()
