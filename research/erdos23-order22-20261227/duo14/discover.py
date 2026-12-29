"""Reproduce a targeted search among order-14 prefixes with two vertices left."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'yew14'))
from erdos23_preflight import neighbors
from erdos23_budget import evaluate

def candidates(roots,children):
    for m in children:
        if m%(1<<55) not in roots or m.bit_count()>=18:continue
        opts=list(neighbors(m,12,6))
        need=18-m.bit_count()
        if 2*max(map(int.bit_count,opts))+1<=need:continue
        degree=[0]*12
        for i in range(12):
            for j in range(i):
                if m>>(i*(i-1)//2+j)&1:
                    degree[i]+=1
                    degree[j]+=1
        d=degree[0]
        one=sum(1<<i for i,x in enumerate(degree) if x+1==d)
        # Both neighborhoods cannot use the same last slot. A tail edge
        # requires disjoint neighborhoods and degree room at both ends.
        if any(x.bit_count()+y.bit_count()+
               int(not (x&y) and max(x.bit_count(),y.bit_count())<d)>=need
               and not (x&y&one) for x in opts for y in opts):continue
        if any(evaluate(14,12,m,[i])['reject'] for i in range(12)):yield m

if __name__=='__main__':
    roots=set(map(int,Path(sys.argv[1]).read_text().split()))
    with open(sys.argv[2]) as f:
        result=sorted(candidates(roots,map(int,f)))
    if result!=list(map(int,Path('masks.txt').read_text().split())):
        raise ValueError('different candidate set')
    print('Reproduced',len(result),'candidates')
