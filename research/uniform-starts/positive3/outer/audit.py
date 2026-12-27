"""Check independent order-five certificates for larger positive starts."""
import json
from itertools import product
from pathlib import Path
HERE=Path(__file__).resolve().parent

def check(a,pairs):
    target=39 if a<=39 else 40 if a<=52 else 41
    if not 26<=a<=66 or len(pairs)!=target:
        raise ValueError(f'{a} has wrong support')
    cube=[[[0 for _ in range(5)] for _ in range(5)] for _ in range(5)]
    for p,v in pairs:
        if len(p)!=3 or any(type(c)!=int or c not in range(5) for c in p) or type(v)!=int or v<=0:
            raise ValueError(f'{a} has invalid entry')
        x,y,z=p
        if cube[x][y][z]:raise ValueError(f'{a} has a repeated position')
        cube[x][y][z]=v
    values=[]
    for i,j in product(range(5),repeat=2):
        values.extend([sum(cube[x][i][j] for x in range(5)),
                       sum(cube[i][x][j] for x in range(5)),sum(cube[i][j])])
    if sorted(values)!=list(range(a,a+75)):
        raise ValueError(f'{a} has invalid line sums')

def verify(table):
    for key,entries in table.items():
        a=int(key)
        check(a,entries)
        try:check(a,[[entries[0][0],entries[0][1]+1],*entries[1:]])
        except ValueError:pass
        else:raise RuntimeError(f'{a} accepted corruption')
    print('Starts',len(table),'sums',75*len(table),'missing',sorted(set(range(26,67))-set(map(int,table))))

if __name__=='__main__':
    table=json.loads((HERE.parents[1]/'five.json').read_text())
    if set(table)!=set(map(str,range(26,67))):
        raise ValueError('Expected every starting sum from 26 to 66')
    verify(table)
