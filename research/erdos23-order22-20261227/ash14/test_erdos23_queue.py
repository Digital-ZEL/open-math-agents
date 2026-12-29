import sys,unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
from erdos23_queue import select
class Queue(unittest.TestCase):
    def test_filter_before_slice(self):
        ranked=[[1,[3,1,[]]],[2,[7,1,[]]],[2,[1,1,[]]]]
        self.assertEqual([r[1][0] for r in select(b'1\n7\n',ranked)[:2]],[1,7])
    def test_duplicate(self):
        with self.assertRaises(ValueError):select(b'1\n',[[1,[3,1,[]]]]*2)
    def test_inventory(self):
        with self.assertRaises(ValueError):select(b'7\n1\n',[])
    def test_bool(self):
        with self.assertRaises(ValueError):select(b'1\n',[[2,[True,1,[]]]])
if __name__=='__main__':unittest.main()
