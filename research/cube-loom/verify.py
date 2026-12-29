"""Finite checks and a symbolic certificate for the centered residual sets."""
from collections import Counter
from itertools import product

S=(3,3,-6,3,3,-6)
SHAPES={7:((0,3,6,0,3,6),(0,1,2,1,3,5)),
        8:((0,3,6,3,0,6),(0,1,2,0,4,5))}
def pairs(v):
    return tuple(x+y for x,y in zip(v,v[1:]+v[:1]))

def marks(v,T):
    return v+tuple(T+z for z in pairs(v))

def stripes(q):
    m=q-1
    yield (0,1,3*m+6,6*m+2,3*m+4,6*m+5)
    for i in range(m):
        yield (3+3*i,3*m+7+3*i,6*m-4-6*i,3*m+9+3*i,4+3*i,6*m-1-6*i)

def test_cover(q,d):
    labels=[x for v in stripes(q) for x in marks(v,3*q-d)]
    return sorted(labels)==list(range(12*q))

def uncovered(k,q):
    a,r=SHAPES[k]
    H=set(range(12*q))
    for i in range(60,q-60):
        v=tuple(u*q+t*i+b for u,t,b in zip(a,S,r))
        for x in marks(v,3*q-54):
            H.remove(x)
    return H

def decompose(k):
    q=676
    holes=uncovered(k,q)
    groups=[]
    for h in sorted(holes):
        j=(h+3*q//2)//(3*q)
        groups.append((j,h-3*q*j))
    assert len(groups)==1440
    assert min(c for j,c in groups)==-413 and max(c for j,c in groups)==365
    assert sum(j for j,c in groups)%3==1
    # Compare differences of multiplicities at x and x-6 as affine forms in q.
    diff=Counter()
    for u in range(6):
        diff[0,u]-=1
        diff[12,u]+=1
    for j,c in groups:
        diff[3*j,c]+=1
        diff[3*j,c+6]-=1
    A,R=SHAPES[k]
    for a,b,s in zip(marks(A,3),marks(R,-54),marks(S,0)):
        # Index starts at 60 with q-120 terms. Orient each progression upwards.
        if s<0:
            a,b,s=a+s,b-61*s,-s
        else:b+=60*s
        assert s in (3,6)
        for u in range(0,6,s):
            diff[a,b+u]+=1
            diff[a+s,b-120*s+u]-=1
    assert not any(diff.values())
    return groups

def obstruction(H,q,d,n):
    # Test whether a partition into n six-cycles is excluded by rounding.
    if len(H)!=12*n or q<=0:raise ValueError
    J=[(x+3*q//2)//(3*q) for x in H]
    E=[x-3*q*j for x,j in zip(H,J)]
    L,U=min(E),max(E)
    return max(2*U-L-d,U-2*L+d)<3*q and sum(J)%3!=0

def main():
    if not __debug__:raise ValueError('enable assertions')
    for q in [*range(1,257),416,676,10000]:
        assert test_cover(q,1)
    assert not test_cover(676,54)
    for k,(a,r) in SHAPES.items():
        groups=decompose(k)
        for q in (416,441,676,1000,10000):
            H=uncovered(k,q)
            assert H=={3*q*j+c for j,c in groups}
            assert obstruction(sorted(H),q,54,120)
        assert not obstruction(sorted(uncovered(k,415)),415,54,120)
        # Test the residue condition on the four step-three and two step-six vertices.
        checked=0
        for b in product(range(6),repeat=6):
            bands=[set() for _ in range(2)]
            for x,s,c in zip(a,S,b):
                for t in range(min(x,x+s)//3,max(x,x+s)//3):
                    bands[t].update(range(c%abs(s),6,abs(s)))
            if all(len(band)==6 for band in bands):
                assert sum(b)%3==0
                checked+=1
        assert checked==384
        print(k,checked,sorted(Counter(j for j,c in groups).items()),sum(j for j,c in groups))
    print('PASS 259 covers, symbolic residuals and rounding controls')
if __name__=='__main__':main()
