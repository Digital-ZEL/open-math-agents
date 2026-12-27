"""Cyclic arrangement of two by two by two blocks with exactly six occupied cells each."""
from pathlib import Path
import itertools,json
def construct(data,n):
    assert n>=2 and n%2==0 and len(data)==(n//2)**2
    out=[[[0 for _ in range(n)] for _ in range(n)] for _ in range(n)]
    for l,block in enumerate(data):
        i,j=divmod(l,n//2); k=(i+j)%(n//2)
        a,b,c,d,e,f=block
        # ordinary cube has a six-cell ring in order 001,011,010,110,100,101
        positions=[0,a,0,b,c,d,e,f] if l==0 else [0,a,c,b,e,f,d,0]
        for (x,y,z),v in zip(itertools.product(range(2),repeat=3),positions):
            out[2*i+x][2*j+y][2*k+z]=v
    return out
def sums(C):
    n=len(C);N=range(n)
    return {**{(0,y,z):sum(C[x][y][z] for x in N) for y in N for z in N},
            **{(1,x,z):sum(C[x][y][z] for y in N) for x in N for z in N},
            **{(2,x,y):sum(C[x][y][z] for z in N) for x in N for y in N}}
def valid(C):
    n=len(C)
    return (all(len(plane)==n and all(len(row)==n and all(type(i)==int and i>=0 for i in row) for row in plane) for plane in C)
            and sorted(sums(C).values())==list(range(3*n*n)))
def support(C):return sum(v!=0 for p in C for r in p for v in r)
if __name__=='__main__':
    for p in sorted(Path(__file__).parent.glob('opt[0-9]*.json')):
        n=int(p.stem[3:]);C=construct(json.loads(p.read_text()),n)
        assert valid(C) and support(C)==(6*n*n+1)//4
        print(n,support(C),len(sums(C)),max(sums(C).values()))
        C[0][0][0]+=1
        assert not valid(C)
