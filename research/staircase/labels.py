"""Cyclic label rows. Each affine column is a triple (coefficient of m, constant, coefficient of t)."""
from collections import Counter

COEF=(0,9,18,2,11,14,4,7,16,1,10,16,5,8,14,3,6,18)
# Keys distinguish the number of cycles and whether one cycle has length six.
DATA={
 'even9': (
  [[(1,-1),(10,-1),(16,1),(6,0),(5,-1),(14,1),(7,0),(11,0),(14,0)],
   [(1,0),(10,0),(3,-1),(12,1),(4,-1),(5,0),(16,0),(8,0),(12,0)]],
  (0,0,-1,0,1,-2,0,1,-1,1,1,-2,1,1,-1,0,1,-2)),
 'even6': (
  [[(1,-1),(10,-2),(5,-1),(16,-2),(6,-1),(12,-2)],
   [(1,0),(8,-2),(12,-1),(4,-1),(14,-1),(9,-2),(2,0),(11,-2),(14,-2)]],
  (0,-1,-5,1,-1,-4,0,-1,-3,1,-1,-4,0,-1,-3,0,0,-4)),
 'odd6': (
  [[(1,-1),(10,2),(14,7),(6,1),(14,6),(8,3),(11,3),(2,0),(16,6)],
   [(1,0),(14,4),(11,5),(14,5),(10,3),(12,5)],
   [(3,0),(6,2),(7,2),(4,0),(7,3),(4,1),(11,4),(5,1),(16,7)]],
  (0,3,5,1,6,2,2,4,4,1,4,5,2,4,3,1,3,4))
}
def template(name):
    if name=='odd9':
        # k=2m-1. Split the cyclic digit rule into one fixed row and two runs.
        V=[0,5,1,6,2,7,3,8,4]
        def lift(digits):
            return [(2*v+a,b-v,d) for i,v in enumerate(V) for a,b,d in [digits[i%3]]]
        return [lift([(1,-1,0),(2,-2,0),(0,0,0)])],[
          lift([(0,0,1),(1,-1,1),(2,-2,-2)]),
          lift([(1,0,1),(0,0,1),(2,-3,-2)])]
    F,B=DATA[name]
    U=[(a,b,1 if i%3!=2 else -2) for i,(a,b) in enumerate(zip(COEF,B))]
    return [[(a,b,0) for a,b in row] for row in F],[U[:9],U[9:]]

def labels(k,mixed):
    if type(k)!=int or k<1:raise ValueError('Positive cycle count required')
    if mixed and k==1:return [[0,2,1,5,3,4]]
    name=('odd' if k%2 else 'even')+('6' if mixed else '9')
    m=k//2+int(name=='odd9')
    F,V=template(name)
    rows=[[a*m+b for a,b,d in row] for row in F]
    rows.extend([a*m+b+d*t for a,b,d in row] for t in range(m-1) for row in V)
    return sorted(rows,key=len,reverse=True)

def check_labels(k,mixed,rows):
    c=9*k-3*int(mixed)
    assert [len(r) for r in rows]==[9]*(k-1)+[6 if mixed else 9]
    assert sorted(v for r in rows for v in r)==list(range(c))
    edges=sorted(u+v for r in rows for u,v in zip(r,r[1:]+r[:1]))
    assert edges==[x for x in range((c-1)//2,3*c//2) if c%2 or x!=c-1]

if __name__=='__main__':
    for mixed in (False,True):
        for k in [*range(1,301),501,998,1001,5000,5001]:
            check_labels(k,mixed,labels(k,mixed))
    print('Cyclic labels and edge sums passed.')
