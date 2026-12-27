"""Support of a minimum sparse odd cube. Coordinates start at 0."""
from pathlib import Path
from itertools import product
import json
def cycles(n):
    if n<11 or n%2!=1:
        raise ValueError("requires odd n >= 11")
    q=(n-5)//2
    pairs=[(5+2*i,6+2*i) for i in range(q)]
    out=json.loads(Path(__file__).with_name('shape5.json').read_text())
    def tile(X,Y,Z):
        out.append([[X[i],Y[j],Z[k]] for i,j,k in [(0,0,1),(0,1,1),(0,1,0),(1,1,0),(1,0,0),(1,0,1)]])
    covered=[set(),set(),set()]
    for d in range(q-3):
        p=2*d if 2*d<q else 2*d-q+1-q%2
        for s,h in zip(covered,[(p-d)%q,p,d]):
            assert 0<=h<q and h not in s
            s.add(h)
        for i in range(q):
            tile(pairs[i],pairs[(i+d)%q],pairs[(i+p)%q])
    for axis,used in enumerate(covered):
        gaps=sorted(set(range(q))-used)
        assert len(gaps)==3
        for j,g in enumerate(gaps):
            for i in range(q):
                groups=[pairs[i],pairs[(i+g)%q]]
                if j<2:
                    groups.insert(axis,(2*j,2*j+1))
                    tile(*groups)
                else:
                    cap=[]
                    for b,c in ((0,0),(0,1),(1,1),(1,0)):
                        pos=[groups[0][b],groups[1][c]]
                        pos.insert(axis,4)
                        cap.append(pos)
                    out.append(cap)
    return out

def distinct(n):
    """Return a list of (cell,value) pairs, with all omitted values zero."""
    if n in (5,7,9):
        return json.loads(Path(__file__).with_name(f'odd{n}.json').read_text())
    out=[]
    for row in cycles(n):
        ids=list(range(len(out),len(out)+len(row)))
        if len(row)%2==0:
            ids[-2],ids[-1]=ids[-1],ids[-2]
        out.extend((p,2*i+1) for p,i in zip(row,ids))
    return out
if __name__=='__main__':
    import sys
    for arg in sys.argv[1:]:
        n=int(arg)
        cc=cycles(n)
        Path(f'shape{n}.json').write_text(json.dumps(cc)+'\n')
        print(n,sum(map(len,cc)),len(cc))
