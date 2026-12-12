import sys, unittest, random
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[1]/'scripts'))
from workflows import execute,suggest

def fixture(width):
    # A matching in the first ten. Each remaining block induces K(width,width).
    # The two sides select opposite endpoints in all five matching edges.
    edges=[[2*i,2*i+1] for i in range(5)]
    for b in range(6//width):
        start=10+2*b*width
        for i in range(width):
            for j in range(width):
                edges.append([start+i,start+width+j])
            for j in range(5):
                a=(b>>j)&1
                edges.extend([[start+i,2*j+a],[start+width+i,2*j+1-a]])
    return dict(vertices=22,edges=edges,seed=list(range(10)))

class TenTests(unittest.TestCase):
    def check(self,g):
        r=execute('ten-to-half',g)['result']
        S=set(r['subset'])
        self.assertTrue(len(S)==11 and S<=set(range(22)))
        inside=[[i,j] for i,j in g['edges'] if i in S and j in S]
        self.assertEqual(inside,r['induced_edges'])
        self.assertLessEqual(len(inside),9)
        return r['method']
    def test_fail_direct(self):
        for width,method in [(1,'delete from complement'),(2,'alternating sides'),
                              (3,'replace then extend'),(6,'independent nine')]:
            g=fixture(width)
            for v in range(10,22):
                S=set(g['seed']+[v])
                self.assertEqual(sum(i in S and j in S for i,j in g['edges']),10)
            self.assertEqual(self.check(g),method)
    def test_relabel(self):
        rng=random.Random(105)
        for _ in range(120):
            x=list(range(22));rng.shuffle(x)
            g=fixture(rng.choice([1,2,3,6]))
            g['edges']=[[x[i],x[j]] for i,j in g['edges']]
            g['seed']=x[:10]
            self.check(g)
    def test_majority(self):
        g=fixture(4)
        # The four unused B vertices also see the pivot's five neighbors.
        g['edges'] += [[v,2*i] for v in range(18,22) for i in range(5)]
        self.assertEqual(self.check(g),'majority neighbors')
    def test_extend(self):
        g=fixture(3)
        g['edges'].pop()
        self.assertEqual(self.check(g),'extend')
    def test_mixed(self):
        rng=random.Random(10522)
        for _ in range(400):
            words=[rng.randrange(32) for _ in range(rng.randrange(1,6))]
            codes=[rng.choice(words)^rng.choice([0,31]) for _ in range(12)]
            edges=[[2*i,2*i+1] for i in range(5)]
            edges += [[v+10,2*i+((c>>i)&1)] for v,c in enumerate(codes) for i in range(5)]
            edges += [[i+10,j+10] for i in range(12) for j in range(i)
                      if codes[i]^codes[j]==31 and rng.random()<0.85]
            self.check(dict(vertices=22,edges=edges,seed=list(range(10))))
    def test_bad(self):
        self.assertIn('ten-to-half',suggest('ten-to-half'))
        g=fixture(2)
        for change in [dict(vertices=21),dict(seed=[0]*10),dict(seed=[True]+list(range(1,10))),
                       dict(seed=list(range(9))),dict(seed=list(range(9))+[10]),
                       dict(edges=[[0,1],[1,2],[2,0]])]:
            with self.assertRaises(ValueError):
                execute('ten-to-half',{**g,**change})
