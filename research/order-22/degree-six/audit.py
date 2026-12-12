"""No solver or generator imports. Audit case coverage, clause sets, and RUP-only LRAT.
Deletions can be ignored since every clause proved earlier remains a consequence."""
from pathlib import Path
from itertools import combinations,combinations_with_replacement
from collections import Counter
import sys
if not __debug__:raise RuntimeError('Do not disable assertions')
cases={
 'A01':(0,1,14,0),'A02':(0,2,11,0),'A03':(0,3,9,0),'A04':(0,4,7,0),
 'A05':(0,5,5,0),'A06':(0,6,3,0),'A07':(0,7,1,0),'A08':(0,8,0,0),
 'A10':(1,0,13,0),'A11':(1,1,10,0),'A12':(1,2,9,0),'A13':(1,3,6,0),
 'A14':(1,4,4,0),'A15':(1,5,2,0),'A16':(1,6,0,0),
 'A20':(2,0,9,0),'A21':(2,1,7,0),'A22':(2,2,5,0),'A23':(2,3,3,0),
 'A24':(2,4,1,0),'A25':(2,5,0,0),'B10':(1,0,12,2),'B12':(1,2,8,4)}
def coverage():
    total=0
    left=[]
    for seq in combinations_with_replacement(range(7),15):
        if sum(seq)>30 or seq[2]==0:continue
        total+=1
        c=tuple(seq.count(i) for i in range(4))
        if any(all(a>=b for a,b in zip(c,f)) for key,f in cases.items() if key[0]=='A'):continue
        assert sum(seq)==30
        left.append(c)
    assert set(left)=={cases['B10'],cases['B12'],(0,0,15,0),(0,1,13,1)} and len(left)==4
    print('weight multisets',total,'phase A survivors',sorted(left),flush=True)
def expected(key):
    w=[v for v,count in enumerate(cases[key]) for _ in range(count)]
    n=len(w)
    V=set(range(n))
    def index(a,b):
        x,y=sorted((a,b))
        return x*(2*n-1-x)//2+y-x
    out=set()
    for i in V:
        for j in range(i+1,n):
            for k in range(j+1,n):
                out.add(frozenset((-index(i,j),-index(j,k),-index(i,k))))
        others=V-{i}
        for used in combinations(others,7-w[i]):
            out.add(frozenset(-index(i,j) for j in used))
        if key.startswith('B') and w[i]:
            assert n==15
            for chosen in combinations(others,5-w[i]):
                out.add(frozenset(index(i,j) for j in others.difference(chosen)))
    for selected in combinations(V,5):
        slack=9-sum(w[i] for i in selected)
        if slack<0:continue
        pairs={index(i,j) for i in selected for j in selected if i<j}
        for used in combinations(pairs,slack):
            out.add(frozenset(pairs.difference(used)))
    for j in range(2,n):
        if w[j]==w[j-1]:out.add(frozenset((j-1,-j)))
    return n*(n-1)//2,out
def audit(key,root):
    nv,want=expected(key)
    clauses={}
    with (root/(key+'.cnf')).open() as file:
        kind,fmt,num,nc=file.readline().split()
        assert (kind,fmt,int(num))==('p','cnf',nv)
        for idx,line in enumerate(file,1):
            *row,end=map(int,line.split())
            assert end==0 and len(row)==len(set(row)) and row
            clauses[idx]=tuple(row)
    assert len(clauses)==int(nc)
    assert {frozenset(r) for r in clauses.values()}==want
    last=len(clauses)
    count=0
    with (root/(key+'.lrat')).open() as file:
        for line in file:
            s=line.split()
            if s[1]=='d': continue
            idx,*body=map(int,s)
            assert idx>last and body[-1]==0
            last=idx
            m=body.index(0)
            claim=body[:m]
            hints=body[m+1:-1]
            assert all(0<abs(x)<=nv for x in claim)
            known={-x for x in claim}
            assert all(x not in known for x in claim)
            conflict=False
            for h in hints:
                assert h>0 and h in clauses
                unit=None
                for x in clauses[h]:
                    if -x in known:continue
                    assert x not in known and unit is None
                    unit=x
                if unit is None:
                    conflict=True
                    break
                known.add(unit)
            assert conflict,(key,idx)
            count+=1
            if not claim:
                print(key,nv,nc,count,'verified empty clause',flush=True)
                return count
            clauses[idx]=tuple(claim)
    raise AssertionError('no contradiction')
if __name__=='__main__':
    coverage()
    root=Path(sys.argv[1] if len(sys.argv)>1 else 'proofs')
    print('verified additions',sum(audit(k,root) for k in cases))
