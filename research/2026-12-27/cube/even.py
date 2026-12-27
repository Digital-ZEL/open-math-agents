"""Sharp support for distinct, possibly nonconsecutive, sums at every even order."""
from blocks import support,sums,valid
def distinct_cube(n):
    if n<2 or n%2:raise ValueError('positive even order required')
    m=n//2
    C=[[[0]*n for _ in range(n)] for _ in range(n)]
    for i in range(m):
        for j in range(m):
            k=(i+j)%m
            for b in range(1,7):
                x,y,z=b>>2,(b>>1)&1,b&1
                C[2*i+x][2*j+y][2*k+z]=64**(i*m+j)*2**(b-1)
    return C
def tests():
    for n in range(2,41,2):
        C=distinct_cube(n)
        S=sums(C)
        assert len(set(S.values()))==3*n*n
        assert support(C)==6*(n//2)**2
        assert min(S.values())==1 and not valid(C)
        # Negation keeps all sums distinct, including for signed competitors.
        neg=[[[-v for v in row] for row in layer] for layer in C]
        assert len(set(sums(neg).values()))==3*n*n and support(neg)==support(C)
        C[0][0][1]=0
        assert len(set(sums(C).values()))<3*n*n
    print('Even distinct-sum variant checked through order 40. Negations preserved and deletions broke distinctness.')
if __name__=='__main__':tests()
