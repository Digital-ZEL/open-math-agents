"""An optimal consecutive-sum cube of every positive even order."""
from blocks import construct,valid,support

def tiles(n):
    if type(n)!=int or n<2 or n%2:raise ValueError("expected an even integer >= 2")
    q=(n//2)**2-1
    yield [1,6*q+6,2*q+2,3*q+2,7*q+8,2*q+3]
    for t in range(q):
        a=2*(q-t)
        yield [a,2*q+3+t,8*q+10+t,a+1,4*q+4+t,6*q+8+t]

def build(n):
    return construct(list(tiles(n)),n)
if __name__=='__main__':
    for n in range(2,82,2):
        cube=build(n)
        assert valid(cube) and support(cube)==6*(n//2)**2
        cube[0][0][0]+=1
        assert not valid(cube)
    print('40 even orders validated through 80 and 40 corruptions rejected')
