from itertools import product
from collections import Counter,defaultdict
def pair(p):return tuple((d,)+p[:d]+p[d+1:] for d in range(3))
def low():
    S=[(i,j,k) for i,j,k in product(range(3),repeat=3) if i!=j and i!=k and (j-k)%3!=1]
    C=Counter(e for p in S for e in pair(p))
    assert len(S)==9 and len(C)==18
    assert all(sorted(C[e] for e in pair(p))==[1,2,2] for p in S)
    seq=[S.pop()]
    while S:
        p=next(x for x in S if set(pair(x))&set(pair(seq[-1])))
        seq.append(p)
        S.remove(p)
    assert set(pair(seq[-1]))&set(pair(seq[0]))
    A=dict(zip(seq,[0,5,1,6,2,7,3,8,4]))
    assert {sum(v for p,v in A.items() if e in pair(p)) for e,t in C.items() if t==2}==set(range(4,13))
    return A
if __name__=='__main__':print(low())
