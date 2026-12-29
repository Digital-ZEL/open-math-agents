"""Check inverse endpoints, unbounded tails and the small exceptions."""
import sys
from pathlib import Path
import unittest
scripts = Path(__file__).resolve().parents[1]/"scripts"
if scripts.is_dir():
    sys.path.insert(0,str(scripts))
from odd_minimum import minimum,ranges,odd_minimum


class OddMinima(unittest.TestCase):
    def test_small(self):
        for n,base,points in [(3,14,[1]),(5,37,[1,26,40,53,67])]:
            for a in range(-201,201):
                t = max(a,1-3*n*n-a)
                s = base+sum(t>=j for j in points)
                self.assertEqual(minimum(n,a),s)
                self.assertTrue(any((x is None or x<=a) and (y is None or a<=y) for x,y in ranges(n,s)))

    def test_inverse(self):
        for n in [*range(7,62,2),71,99,10**150+1]:
            N = 3*n*n
            K = (5*n*n+2)//3
            w = N//2
            values = range(w-1,K+2) if n<100 else [w-1,w,w+1,w+2,w+13,K-1,K,K+1]
            for s in values:
                r = odd_minimum(n,support=s)
                self.assertEqual(r['attained'],w<=s<=K)
                for lo,hi in r['optimal_start_ranges']:
                    if lo is not None:
                        self.assertEqual(minimum(n,lo),s)
                        self.assertNotEqual(minimum(n,lo-1),s)
                    if hi is not None:
                        self.assertEqual(minimum(n,hi),s)
                        self.assertNotEqual(minimum(n,hi+1),s)

    def test_reject(self):
        for args in [(2,1),(True,1),(5,False),(9,1,3),(5,),(9,None,0.5)]:
            with self.assertRaises(ValueError):
                odd_minimum(*args)


if __name__=="__main__":
    unittest.main()
