"""Check the explicit minimum witnesses and the general construction separately."""
from blocks import valid,support,sums
from wheel import small,formula,rows
from itertools import product
from collections import Counter
def check(C):
    n=len(C)
    assert valid(C)
    # Independent line calculation by cycling the axes.
    out=[]
    for i,j in product(range(n),repeat=2):
        out.extend((sum(C[i][j][t] for t in range(n)),sum(C[t][i][j] for t in range(n)),
            sum(C[j][t][i] for t in range(n))))
    assert sorted(out)==list(range(3*n*n))
    assert 6*n*n<=4*support(C)+2
    assert 3*sum(sum(r) for layer in C for r in layer)==sum(out)
def test():
    assert __debug__
    for n in range(2,13):
        C=small(n)
        check(C)
        expect=14 if n==3 else (6*n*n+1)//4
        assert support(C)==expect
        values=[v for plane in C for row in plane for v in row if v!=0]
        if 4*expect+2==6*n*n:
            assert len(set(values))==len(values)
            assert set(values)<=set(sums(C).values())
            for x,y,z in product(range(n),repeat=3):
                if not C[x][y][z]:continue
                counts=[sum(C[i][y][z]!=0 for i in range(n)),
                        sum(C[x][i][z]!=0 for i in range(n)),
                        sum(C[x][y][i]!=0 for i in range(n))]
                assert sorted(counts)==[1,2,2]
        elif n in (2,3):
            assert len(set(values))<len(values)
        print(f'n={n:2d}  support={expect:3d}  sums=0..{3*n*n-1}')
        C[0][0][0]+=1
        assert not valid(C)
    for n in range(2,50):
        C=formula(n)
        check(C)
        if n>=3:
            L=rows(n)
            assert len(L)==n and all((a+c-2*b)%n==0 for a,b,c in L)
            counters=[Counter(col) for col in zip(*L)]
            assert all(sorted(c[i] for c in counters)==[0,1,2] for i in range(n))
        if n>=6:assert support(C)==2*n*n-n*(n//3)-1
    print('General formula checked through n=49. Eleven altered minimum witnesses rejected.')
if __name__=='__main__':test()
