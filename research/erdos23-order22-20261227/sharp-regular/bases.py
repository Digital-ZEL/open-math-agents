"""Generate all triangle-free bases on eight vertices up to isomorphism by adding one vertex."""
from itertools import permutations,product
from collections import Counter,defaultdict
from pathlib import Path
def pop(x):return x.bit_count()
def independent(t,S):return all(not S>>i&1 or not S&v for i,v in enumerate(t))
def canonical(t):
    n=len(t)
    deg=[pop(v) for v in t]
    buckets=defaultdict(list)
    for i,v in enumerate(t):
        buckets[deg[i],tuple(sorted(deg[j] for j in range(n) if v>>j&1))].append(i)
    def relabel(p):
        order=sum(p,())
        return tuple(sum(1<<k for k,j in enumerate(order) if t[i]>>j&1) for i in order)
    return min(map(relabel,product(*(permutations(buckets[b]) for b in sorted(buckets)))))
def generate():
    layer={()}
    for n in range(8):
        layer={canonical(tuple(v+((S>>i&1)<<n) for i,v in enumerate(t))+(S,)) for t in layer for S in range(1<<n) if independent(t,S)}
        print(n+1,len(layer),flush=True)
    return sorted(layer)
if __name__=='__main__':
    b=generate()
    print(Counter(sum(map(pop,t))//2 for t in b))
    Path('bases.txt').write_text(''.join(' '.join(map(str,t))+'\n' for t in b))
