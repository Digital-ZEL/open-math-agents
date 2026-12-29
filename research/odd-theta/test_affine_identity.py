"""Regression tests and exact small-instance comparisons for affine identities."""
from collections import Counter
from copy import deepcopy
from pathlib import Path
import random
import sys
import unittest

scripts = Path(__file__).resolve().parents[1]/"scripts"
if scripts.is_dir():
    sys.path.insert(0,str(scripts))
import affine_identity as ai


def row(x,n,d=1,m=1):
    return dict(first=list(x),count=list(n),step=d,multiplicity=m)


def brute(rows,v):
    def evaluate(f):
        return f[0]+sum(a*b for a,b in zip(f[1:],v,strict=True))
    bag = Counter()
    for r in rows:
        a = evaluate(r["first"])
        for i in range(evaluate(r["count"])):
            bag[a+i*r["step"]] += r.get("multiplicity",1)
    return bag


def split(r,k):
    """Split a progression with count k*n by residues, reversing the odd ones."""
    x,n,d,m = (r[a] for a in ("first","count","step","multiplicity"))
    part = []
    for i in range(k):
        a = [c+(j==0)*d*i for j,c in enumerate(x)]
        if i%2:
            a = [c+k*d*(s-int(j==0)) for j,(c,s) in enumerate(zip(a,n))]
        part.append(row(a,n,-k*d if i%2 else k*d,m))
    return row(x,[k*a for a in n],d,m),part


class TestAffineIdentity(unittest.TestCase):
    def test_two_parameters(self):
        a = [row([0,0,0],[0,2,1])]
        b = [row([0,0,0],[0,1,0],2),row([-1,2,0],[0,1,0],-2),
             row([0,2,0],[0,0,1])]
        r = ai.affine_identity(2,a,b)
        self.assertTrue(r["equal"])
        self.assertTrue(ai.verify(2,a,b,r))
        bad = deepcopy(r)
        bad["probe"]["parameters"] = [0,0]
        with self.assertRaises(ValueError):
            ai.verify(2,a,b,bad)
        b[1]["first"][0] += 1
        r = ai.affine_identity(2,a,b)
        self.assertFalse(r["equal"])
        self.assertTrue(ai.verify(2,a,b,r))
        r["counterexample"]["right"] += 3
        with self.assertRaises(ValueError):
            ai.verify(2,a,b,r)

    def test_bad_sample_and_huge(self):
        a,b = [row([0,1],[1,0])],[row([0,5],[1,0])]
        self.assertEqual(brute(a,[0]),brute(b,[0]))
        self.assertFalse(ai.affine_identity(1,a,b)["equal"])
        z = 10**85
        whole,parts = split(row([z,-z,2],[z,4,z],-z-3,11),7)
        self.assertTrue(ai.affine_identity(2,[whole],parts)["equal"])
        parts[-1]["count"][0] -= 1
        r = ai.affine_identity(2,[whole],parts)
        self.assertEqual(r["squared_error"],121)
        self.assertTrue(ai.verify(2,[whole],parts,r))

    def test_constant_and_empty(self):
        self.assertTrue(ai.affine_identity(0,[],[row([-3],[0])])["equal"])
        self.assertTrue(ai.affine_identity(0,[row([2],[1],7,3)],[row([2],[1])]*3)["equal"])
        self.assertTrue(ai.affine_identity(0,[row([4],[3],-2)],[row([0],[3],2)])["equal"])
        self.assertEqual(ai.affine_identity(0,[row([3],[1])],[])["squared_error"],1)

    def test_bad_domain(self):
        for n in [-1,1.0,True]:
            with self.assertRaises(ValueError):
                ai.affine_identity(n,[],[])
        for r in [row([0],[-1]),row([0],[1],0),row([0],[True]),row([1],[1],2,0),
                  row([0,2],[1]),{"first":[1],"count":[2],"step":1,"extra":5}]:
            with self.assertRaises(ValueError):
                ai.affine_identity(0,[r],[])

    def test_repeated_labels(self):
        a = [row([0,1],[1,1],2,2),row([0,1],[1,1],2)]
        b = [row([0,1],[1,1],2,3)]
        self.assertTrue(ai.affine_identity(1,a,b)["equal"])
        b[0]["multiplicity"] = 2
        q = ai.affine_identity(1,a,b)
        self.assertFalse(q["equal"])
        self.assertEqual(q["counterexample"]["left"],3)
        self.assertEqual(q["counterexample"]["right"],2)

    def test_random_finite_counts(self):
        rng = random.Random(691)
        for _ in range(100):
            def family():
                return [row([rng.randint(-20,20)],[rng.randint(0,12)],rng.choice([-7,-4,-1,2,3,8]),
                            rng.randint(1,3)) for j in range(rng.randint(1,5))]
            a,b = family(),family()
            x,y = brute(a,[]),brute(b,[])
            r = ai.affine_identity(0,a,b)
            self.assertEqual(r["squared_error"],sum((x[t]-y[t])**2 for t in set(x)|set(y)))
            if x!=y:
                self.assertEqual(r["counterexample"]["value"],min(t for t in set(x)|set(y) if x[t]!=y[t]))


if __name__=="__main__":
    unittest.main()
