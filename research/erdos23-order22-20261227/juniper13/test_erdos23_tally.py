import sys,unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
from erdos23_tally import validate
class Tally(unittest.TestCase):
    def setUp(self):
        self.rows=[[1,1,[[12,1,'01'],[11,1,None]]]]
        self.stats=dict(improved=1,descent=1,eligible=3,empty=1,range=0,subsets=6144,level12=1)
    def test_valid_out_of_order(self):
        self.assertEqual(validate(13,self.rows,self.stats),6144)
    def test_changed_count(self):
        for field in self.stats:
            with self.subTest(field=field),self.assertRaises(ValueError):
                validate(13,self.rows,dict(self.stats,**{field:self.stats[field]+1}))
    def test_orphan(self):
        self.rows[0][2][0][1]=2
        with self.assertRaisesRegex(ValueError,'orphan'):validate(13,self.rows,self.stats)
    def test_leaf(self):
        self.rows[0][2][0][2]=None
        with self.assertRaisesRegex(ValueError,'leaf'):validate(13,self.rows,self.stats)
    def test_duplicate(self):
        self.rows[0][2].append([11,1,None])
        with self.assertRaisesRegex(ValueError,'child'):validate(13,self.rows,self.stats)
if __name__=='__main__':unittest.main()
