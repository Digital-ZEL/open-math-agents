"""Check the gap and count reductions against unreduced exact searches."""
from collections import Counter
from itertools import combinations_with_replacement
from random import Random
from distinct_shifts import shift_kernel, check_assignment, _window_search


def check(k,a,ds):
    r = shift_kernel(k,a,ds,window_states=None)
    assert r['status']=='exact'
    m = len(r['model']['shifts'])
    assert r['model']['count']<=max(0,5*m-4)
    if m:
        assert m>1 and max(r['model']['shifts'])<=(m-1)*(5*m-6)//2
    assert r['minimum']==r['offset']+r['reduced_minimum']
    assert check_assignment(k,a,ds,r['witness'])==r['minimum']
    initial = k*(2*a+k-1)//2+sum(-d for d in ds if d<0)
    done,w,_ = _window_search(k,a,ds,None,initial,None,None)
    assert done and w is not None
    assert check_assignment(k,a,ds,w)==r['minimum'], (k,a,ds,r,w)
    return (bool(r['cuts']),r['prefix']>0)


if __name__=='__main__':
    counts = Counter()
    for m in range(1,5):
        for row in combinations_with_replacement([1,2,3,4,5,6,7,8,9,13,21,50],m):
            for k in (m,max(m,5*m-5),5*m-4,5*m-3,10**85):
                ds = [(-1)**(d+k+i)*d for i,d in enumerate(row)]
                counts[check(k,12-m*m,ds)] += 1
    print('Structured half-line comparisons',sum(counts.values()),dict(counts),flush=True)
    rng = Random(2512)
    for i in range(250):
        m = rng.randint(2,6)
        ds = [rng.choice([-1,1])*rng.choice([1,2,3,4,11,12,39,10**121+rng.randrange(3)]) for j in range(m)]
        check(rng.choice([m,100,10**123]),rng.randint(-20,50),ds)
    print('Additional signed comparisons',250)
