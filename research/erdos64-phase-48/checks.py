"""Reproduce the finite reduction with unbounded integers and indexed joins."""
from functools import lru_cache
from collections import defaultdict
from itertools import product
import ast
from pathlib import Path

def values(x):
    while x:
        yield (x & -x).bit_length()-1
        x &= x-1

@lru_cache(None)
def conflicts(x):
    return sum(1<<i for i in {p-j for j in values(x) for p in (4,8,16,32,64) if p>j})

def minimal(states):
    # A previous subset must have no element absent from this state.
    groups=defaultdict(list)
    for s in states:
        groups[s[4:]].append(s)
    for group in groups.values():
        index=defaultdict(int)
        universe=[0]*4
        all_rows=0
        for s in sorted(group,key=lambda r:sum(v.bit_count() for v in r[:4])):
            possible=all_rows
            for k in range(4):
                for j in values(universe[k] & ~s[k]):
                    possible &= ~index[k,j]
                    if not possible:break
                if not possible:break
            if possible:continue
            yield s
            bit=all_rows+1
            all_rows|=bit
            for k in range(4):
                universe[k]|=s[k]
                for j in values(s[k]):index[k,j]|=bit

class Row:
    def __init__(self,states):
        self.states=list(minimal(states))
        self.index=defaultdict(int)
        for i,s in enumerate(self.states):
            for k in range(4):
                for j in values(s[k]):self.index[k,j]|=1<<i

    def matching(self,*args):
        left=(1<<len(self.states))-1
        for k,x in enumerate(args):
            for j in values(conflicts(x)):
                left &= ~self.index[k,j]
                if not left:return
        for i in values(left):yield self.states[i]

def solve():
    labels=[2]+sorted({(1<<i)|(1<<(t-i)) for t in (4,8,16)
                        for i in range(2,t//2+1) if i==t-i or i not in (2,4)})
    assert len(labels)==9
    D={1:Row({(0,0,0,0,0,0)})}
    for n in range(2,51):
        series=set()
        for i in range(1,n):
            j=n-i
            for L,R,a,b,l,r in D[i].states:
                for M,N,c,d,u,v in D[j].matching(R):
                    forbidden=conflicts(M|R)
                    for z in ([0] if r or u else labels):
                        if z&forbidden:continue
                        series.add((L|((M|z)<<i),N|((R|z)<<j),
                                    L|((c|z)<<i),N|((b|z)<<j),l,v))
        S=Row(series)
        merged=set(S.states)
        if n not in (2,4,8,16,32):
            for L,R,a,b,_,_ in S.states:
                for M,N,c,d,_,_ in S.matching(a,b,L,R):
                    merged.add((L|M|((b|d)<<n),R|N|((a|c)<<n),a|c,b|d,1,1))
        D[n]=Row(merged)
        print(n,len(D[n].states),flush=True)
    return D

def hits(L,R,p):
    return any((a+b+offset)%96 in (32,64)
               for X,offset in ((L,2*p),(R,-2*p-48)) for a,b in product(X,repeat=2))

if __name__=='__main__':
    rows=solve()
    assert not any(rows[i].states for i in range(26,51))
    pairs=sorted([[list(values(s[0])),list(values(s[1]))] for s in rows[24].states])
    assert len(pairs)==6 and all(hits(L,R,p) for L,R in pairs for p in range(48))
    assert not hits([1],[1],0)
    literal=Path(__file__).with_name('Phase48.lean').read_text().split(' := [',1)[1].split('\n]',1)[0]
    assert pairs==[list(x) for x in ast.literal_eval('['+literal+']')]
    assert [len(rows[i].states) for i in range(1,26)]==[
        1,9,117,321,683,1278,1967,2517,2938,3172,3505,3967,4351,4815,
        4897,4576,4024,2793,1684,952,444,144,41,6,1]
    print('Lean rows matched. All 288 positions passed. Negative control passed.')
