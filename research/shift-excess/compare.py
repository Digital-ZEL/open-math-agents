"""Reproduce the small-size excess fingerprints through unrestricted window search."""
from itertools import product
from collections import Counter
from distinct_shifts import check_assignment, _window_search
from pathlib import Path


def cases(m):
    for ds in product(range(1,m),*(range(m+3*i-3) for i in range(1,m))):
        row = []
        for x in ds:
            row.append(x+(row[-1] if row else 0))
        yield row


def verify(m):
    counts = Counter()
    digest = n = 0
    for ds in cases(m):
        scores = []
        for k in (m,5*m-4):
            base = k*(k-1)//2
            done,w,_ = _window_search(k,0,ds,None,base,None,None)
            assert done
            scores.append(check_assignment(k,0,ds,w)-base)
        assert scores[0]==scores[1],(m,ds,scores)
        value = scores[0]
        digest = (digest*1000003+value+1)%(2**64)
        counts[value] += 1
        n += 1
    entry = (Path(__file__).parent/'results.txt').read_text().splitlines()[m-2].split()
    assert [m,n,digest]==[int(entry[i]) for i in [0,1,5]]
    assert [counts[i] for i in range(m*(m-1)//2+1)]==list(map(int,entry[7:]))
    print('matched',m,n,digest,flush=True)


if __name__=='__main__':
    import sys
    size = int(sys.argv[1]) if len(sys.argv)==2 else 5
    if not 2<=size<=8:
        raise ValueError('maximum number of shifts must be from 2 to 8')
    for m in range(2,size+1):
        verify(m)
