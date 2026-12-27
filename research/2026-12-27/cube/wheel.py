"""Construct nonnegative cubes. Coordinates are zero based, and z is the last axis."""
import json
from pathlib import Path
from blocks import valid,support,construct
root=Path(__file__).parent
def load(file):return json.loads((root/file).read_text())
def rows(n):
    if n<3:raise ValueError(n)
    if n<6:return load('tiles.json')[str(n)]
    bank=load('sparse.json')
    out=[];left=n
    while left>=12:
        left-=6
        out.extend([[a+left,b+left,c+left] for a,b,c in bank['6']])
    return bank[str(left)]+out
def formula(n,L=None):
    if n<2:raise ValueError(n)
    if n==2:return construct(load('opt2.json'),n)
    if L is None:L=rows(n)
    C=[[[0]*n for _ in range(n)] for _ in range(n)]
    for x in range(n):
        for y in range(n):C[x][y][(x+y)%n]=3*(n*x+y)
    for a,b,c in L:
        for y in range(n): C[(y+b)%n][y][(2*y+c)%n]+=1
    return C
def small(n):
    if n%2==0:return construct(load(f'opt{n}.json'),n)
    C=[[[0]*n for _ in range(n)] for _ in range(n)]
    for (x,y,z),v in load(f'odd{n}.json'):C[x][y][z]=v
    return C
if __name__=='__main__':
 for n in range(2,50):
    C=formula(n)
    assert valid(C)
    if n>=6:assert support(C)==2*n*n-n*(n//3)-1
    if n<13:print(n,support(C))
