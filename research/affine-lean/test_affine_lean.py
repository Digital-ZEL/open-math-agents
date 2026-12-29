"""Ensure the source emitter never labels a generated candidate as kernel checked."""
import sys,unittest,json,hashlib
from pathlib import Path
scripts = Path(__file__).resolve().parents[1]/"scripts"
if scripts.is_dir():
    sys.path.insert(0,str(scripts))
from affine_lean import affine_lean


class LeanExport(unittest.TestCase):
    def test_two_strides(self):
        job = dict(parameters=2,left=[dict(first=[0,0,0],count=[0,2,1],step=1)],
            right=[dict(first=[0,0,0],count=[0,1,0],step=2),
                   dict(first=[-1,2,0],count=[0,1,0],step=-2),dict(first=[0,2,0],count=[0,0,1],step=1)])
        r = affine_lean(**job)
        self.assertEqual(r['status'],'candidate')
        self.assertEqual(r['source_sha256'],hashlib.sha256(r['source'].encode()).hexdigest())
        self.assertIn('theorem affineLaw (x0 x1 : ℕ) (f : ℤ → ℤ)',r['source'])
        self.assertIn('seq ((-1) + 2*(x0:ℤ)) (x0) (-2) f',r['source'])
        for token in ('sorry','admit','axiom ','native_decide','unsafe '):
            self.assertNotIn(token,r['source'])
        job['right'][1]['first'][0] += 1
        bad = affine_lean(**job)
        self.assertEqual(bad['status'],'counterexample')
        self.assertNotIn('source',bad)
        self.assertNotEqual(bad['decision']['counterexample']['left'],bad['decision']['counterexample']['right'])

    def test_reject_non_integer(self):
        for invalid in (False,3.0,'some code',None):
            with self.assertRaises(ValueError):
                affine_lean(0,[dict(first=[invalid],count=[0],step=7)],[])

    def test_empty_equal_and_multiplicity(self):
        self.assertIn('  rfl',affine_lean(0,[],[])['source'])
        row = dict(first=[0],count=[9],step=3)
        self.assertIn('  rfl',affine_lean(0,[row],[row])['source'].split('theorem affineLaw')[-1])
        r=affine_lean(0,[dict(row,multiplicity=3)],[row]*3)
        self.assertIn('3 * seq',r['source'])


if __name__=="__main__":
    unittest.main()
