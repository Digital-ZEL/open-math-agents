import sys,unittest,itertools,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
from erdos23_links import check,relabel,transport,unique

def sample():
    return dict(order=3,targets=['1','2'],representatives=['2'],
                links=[['1','2',[1,2,0]],['2','2',[0,1,2]]])

class Links(unittest.TestCase):
    def test_orientation(self):
        d=sample()
        self.assertTrue(check(d)['inside'])
        d['links'][0][2]=[2,0,1]
        with self.assertRaisesRegex(ValueError,'permutation mismatch'):check(d)
    def test_external(self):
        d=sample()
        d['targets'].pop()
        d['links'].pop()
        self.assertFalse(check(d)['inside'])
    def test_invalid(self):
        for bad in [[1,1,0],[True,2,0],[0,1,3],[0,1],None]:
            d=sample()
            d['links'][0][2]=bad
            with self.assertRaises(ValueError):check(d)
        for x in [True,1,'01','8','-1',' 1','１']:
            d=sample()
            d['targets'][0]=x
            with self.assertRaises(ValueError):check(d)
        with self.assertRaises(ValueError):json.loads('{"order":3,"order":4}',object_pairs_hook=unique)
        d=sample()
        d['links'][1]=d['links'][0]
        with self.assertRaises(ValueError):check(d)
        d=sample()
        d['links'].pop()
        with self.assertRaises(ValueError):check(d)
    def test_transport(self):
        n=4
        edges=[(j,i) for i in range(n) for j in range(i)]
        perms=list(map(list,itertools.permutations(range(n))))
        for m in range(1<<len(edges)):
            original={e for i,e in enumerate(edges) if m>>i&1}
            for p in perms:
                f=relabel(n,m,p)
                self.assertEqual({e for i,e in enumerate(edges) if f>>i&1},
                    {(i,j) for i,j in edges if tuple(sorted((p[i],p[j]))) in original})
                for q in perms:
                    self.assertEqual(relabel(n,f,q),relabel(n,m,transport(n,p,q)))
if __name__=='__main__':unittest.main()
