import unittest,sys,tempfile
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
from erdos23_groups import costs,allocate,verify

class Groups(unittest.TestCase):
    def test_balanced(self):
        c={3:1,7:2,9:3}
        rows=list(allocate(c,2))
        self.assertEqual(rows,[(0,9,3),(1,7,2),(1,3,1)])
        self.assertEqual(verify(c,2,rows)['lightest'],3)
        for bad in (rows[:-1],rows+[rows[1]],[(0,9,2)]+rows[1:],[(2,9,3)]+rows[1:],
                    [(False,9,3)]+rows[1:],[(0,m,w) for _,m,w in rows]):
            with self.assertRaises(ValueError):verify(c,2,bad)
    def test_masks(self):
        with tempfile.TemporaryDirectory() as d:
            r=Path(d)/'roots'
            f=Path(d)/'children'
            r.write_text('3\n7\n')
            f.write_text('3\n4\n7\n'+str((1<<55)+7)+'\n')
            self.assertEqual(costs(r,f),{3:1,7:2})
            for bad in ('7\n3\n','3\n3\n','3\n8\n','03\n7\n','3\n7'):
                r.write_text(bad)
                with self.assertRaises(ValueError):costs(r,f)
if __name__=='__main__':unittest.main()
