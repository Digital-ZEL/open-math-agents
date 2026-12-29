from pathlib import Path
import sys
import unittest
from copy import deepcopy
import random
scripts = Path(__file__).resolve().parents[1]/"scripts"
if scripts.is_dir():
    sys.path.insert(0,str(scripts))
from affine_fit import affine_fit, observe
from affine_identity import affine_identity
from endpoint_check import endpoint_check


def sample(t):
    return dict(at=[t],left=[dict(first=0,count=2*t,step=1)],
        right=[dict(first=0,count=t,step=2),dict(first=2*t-1,count=t,step=-2)])


class TestAffineFit(unittest.TestCase):
    def test_reverse_and_zero(self):
        got = affine_fit([sample(t) for t in (5,0,9)])
        self.assertTrue(got["decision"]["equal"])
        self.assertEqual(got["model"]["right"][1]["first"],[-1,2])
        self.assertTrue(endpoint_check(**got["model"])["equal"])
        self.assertEqual(sample(13),observe(got["model"],[13]))

    def test_agree_only_on_examples(self):
        # At t=0,1 the two singleton labels swap places. At t=2 they differ.
        samples = [dict(at=[t],left=[dict(first=x,count=1,step=1) for x in [0,1]],
            right=[dict(first=x,count=1,step=1) for x in [t,1-t]]) for t in [0,1]]
        result = affine_fit(samples)
        self.assertFalse(result["decision"]["equal"])
        self.assertFalse(endpoint_check(**result["model"])["equal"])
        self.assertGreaterEqual(result["decision"]["counterexample"]["parameters"][0],2)

    def test_bad_fit(self):
        for a in ([],[sample(1)],[sample(1),sample(1)]):
            with self.assertRaises(ValueError):
                affine_fit(a)
        for key,val,msg in (("step",3,"align"),("count",1,"fractional"),("first",True,"invalid")):
            a,b = sample(0),sample(2)
            b["left"][0][key] = val
            with self.assertRaisesRegex(ValueError,msg):
                affine_fit([a,b])
        a,b,c = [sample(x) for x in range(3)]
        c["left"][0]["first"] += 1
        with self.assertRaisesRegex(ValueError,"disagree"):
            affine_fit([a,b,c])
        b["left"][0]["count"] = 5
        with self.assertRaisesRegex(ValueError,"negative"):
            affine_fit([b,c])

    def test_endpoint_oracle(self):
        rng = random.Random(4488)
        for j in range(150):
            k = j%4
            left = [dict(first=[rng.randrange(-30,31) for _ in range(k+1)],
                         count=[rng.randrange(6) for _ in range(k+1)],
                         step=rng.choice([-8,-3,-1,1,2,5,11]),multiplicity=rng.randrange(1,10))
                    for _ in range(8)]
            right = deepcopy(left)
            if j%3:
                rng.choice(right)["first"][0] += 1
            self.assertEqual(affine_identity(k,left,right)["equal"],endpoint_check(k,left,right)["equal"])
        with self.assertRaisesRegex(ValueError,"limit"):
            endpoint_check(k,left,right,max_terms=1)


if __name__=="__main__":
    unittest.main()
