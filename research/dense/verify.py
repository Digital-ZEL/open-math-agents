"""Offline proof-record, projection, partition and cube checks. Python 3.10+."""
import json,sys
from itertools import product
from hashlib import sha256
from collections import Counter
from copy import deepcopy
from pathlib import Path
from bundle import bundle
from make import common,generate
import expand as E
from expand import C,HERE
def digest(p):return sha256(p.read_bytes()).hexdigest()

def receipts():
    if (HERE/'SHA256SUMS').exists():
        for row in (HERE/'SHA256SUMS').read_text().splitlines():
            h,f=row.split('  ',1)
            assert digest(HERE/f)==h,f
    assert common()==(HERE/'NineCore.lean').read_text()
    for i in [1,2,3,4,5,6,9]:
        assert generate(i)==(HERE/f'Set{i}.lean').read_text()
    src=HERE/'DenseNine.lean'
    assert bundle()==src.read_text() and bundle().count('by decide +kernel')==86
    print('Regenerated 86 witnesses. No Lean invocation in this check.')
    check_record('DenseNine','NumberCube.nine_complete')
    check_record('BlockCounts','NumberCube.BlockCounts.coverage')

def check_record(name,theorem):
    src=HERE/(name+'.lean')
    data=json.loads((HERE/(name+'.receipt.json')).read_text())
    obj=data['reviewed_replay']
    manifest=HERE/(name+'.json')
    assert data['indexed'] and obj['verdict']=='pass' and obj['unexpected_axioms']==[]
    assert set(obj['axioms'])=={'Classical.choice','propext','Quot.sound'}
    assert digest(manifest)==obj['manifest_sha256']
    m=json.loads(manifest.read_text())
    assert m['theorem']==obj['theorem']==theorem
    assert m['statement_sha256']==obj['statement_sha256']==sha256(obj['statement'].encode()).hexdigest()
    assert m['modules']==[dict(name=name,sha256=digest(src))]
    assert all(obj['modules'][0][k]==v for k,v in m['modules'][0].items())
    print('Matched Math Harness record',data['library_id'],theorem,flush=True)

def must_fail(f,*args):
    try:f(*args)
    except (ValueError,AssertionError):return
    raise AssertionError('Invalid case accepted')

def projections(p):
    x,y,z=p
    return {(0,y,z),(1,x,z),(2,x,y)}

def frame(n,h,k,layout):
    cycles,(anchors,A,B)=layout
    shorts=int(k>0 and h==0 and n%3!=0)
    assert sorted(map(len,cycles))==[6]*shorts+[9]*(k-shorts)
    total=sum(map(len,cycles))
    pts=[tuple(p) for group in [*cycles,anchors,A,B] for p in group]
    assert len(set(pts))==len(pts)
    assert all(len(p)==3 and all(type(i)==int and 0<=i<n for i in p) for p in pts)
    lines=set(product(range(3),range(n),range(n)))-set(product(range(3),range(h),range(h)))
    for row in cycles:
        cnt=Counter(x for p in row for x in projections(p))
        assert len(cnt)==2*len(row) and cnt.keys()<=lines
        assert all(sorted(cnt[x] for x in projections(p))==[1,2,2] for p in row)
        assert all(len(projections(p)&projections(q))==1 for p,q in zip(row,row[1:]+row[:1]))
        lines.difference_update(cnt)
    owners={l:i for i,p in enumerate(anchors) for l in projections(p)}
    assert owners.keys()==lines and len(lines)==3*len(anchors)==3*(n*n-h*h)-2*total
    assert len(anchors)==3*len(A)==3*len(B)
    for group in [A,B]:
        uses=[l for p in group for l in projections(p)]
        assert set(uses)<=lines and sorted(owners[l] for l in uses)==list(range(len(anchors)))
        lines.difference_update(uses)

def layouts():
    for k in [0,1,2,3,4,5,6,9]:frame(9,0,k,E.block(k))
    for h in range(10):frame(9+h,h,0,E.hole(h))
    for (n,h,k),item in E.TILES.items():
        frame(n,h,k,item)
        if h:assert n==9+h and E.D[h]==k
    assert list(C.low())==[tuple(map(int,t)) for t in '211 011 012 022 122 120 100 200 201'.split()]
    assert ', '.join(''.join(map(str,p)) for p in C.low()) in (HERE/'PROOF.md').read_text()
    for case in [0,1,2]:
        bad=deepcopy(E.nine())
        if case==0:bad[0][0][0],bad[0][0][1]=bad[0][0][1],bad[0][0][0]
        if case==1:bad[1][0].pop()
        if case==2:bad[1][2][0]=bad[1][1][0]
        must_fail(frame,9,0,9,bad)
    for count in [0,1,2,3,4,9,16,25,64,100]:
        for s in range(-1,9*count+2):
            if s<0 or s>9*count or 9*count-s in (1,2):must_fail(E.split,count,s)
            else:
                v=E.split(count,s)
                assert sum(v)==s and len(v)==count and set(v)<={0,1,2,3,4,5,6,9}
    print('Verified 8 side-nine layouts, 10 empty-cycle frames and',len(E.TILES),'new lists. Rejected three corrupted layouts and impossible splits.',flush=True)

def partitions():
    count=0
    for k,mixed in product([*range(2,40),50,81,90,111],(False,True)):
        c=9*k-3*mixed
        N=3*c+36+3*mixed
        assert (N-2*c)%9==0
        for e in range(13+c%2):
            W=E.partition(N,c,e)
            rows=C.labels(k,mixed)
            t=N-e-3*c//2
            got=[v for row in rows for v in row]
            got.extend(t+v+w for row in rows for v,w in zip(row,row[1:]+row[:1]))
            got.extend(y for p,w in W for y in (p,p+1,p+w))
            assert sorted(got)==list(range(N)) and all(v>=2 and r%3==0 for v,r in Counter(w for _,w in W).items())
            count+=1
    print('Checked',count,'partitions near the sufficient bound.',flush=True)

def cases(n,full):
    K=E.limit(n)
    N=3*n*n
    extra={k for size,h,k in E.TILES if size==n and not h and k>K}
    vals={N:0,10**26:0}
    for k in sorted(set(range(1,K+1))|extra):
        lo,hi=E.bounds(n,k)
        if k<=K and k>1:assert hi+1==E.bounds(n,k-1)[0]
        c=9*k-3*int(n%3!=0)
        assert N>=3*c+36 and 0<lo<=hi and 2*hi+3*c<=2*N+1<2*lo+3*c+27
        assert E.minimum(n,lo)[1]==E.minimum(n,hi)[1]==k
        if full and n<=18 or full and n<=35 and k>E.C.capacity(n):
            vals.update({x:k for x in range(lo,hi+1)})
        elif k in {1,2,K,K-1,K-2,K//2,E.C.capacity(n)+1} or k in extra or n<=17:
            vals[lo]=vals[hi]=k
    if n%9==0:
        q=(N+1)//2
        assert E.bounds(n,K)[0]==q+28
        for j in range(5):vals[q-3*j]=K+3
        for x in range(q-13,q+28):
            if x not in vals:must_fail(E.minimum,n,x)
    for x in [0,1-N,E.bounds(n,K)[0]-1,2-N-E.bounds(n,K)[0]]:must_fail(E.minimum,n,x)
    return vals

def examples(full):
    cnt=lines=0
    assert [E.limit(n) for n in range(6,18)]==[2,2,3,6,5,7,9,9,7,15,15,17]
    assert [E.limit(n) for n in range(19,27)]==[18,19,19,21,22,32,32,33]
    bonus={(n,k) for n,h,k in E.TILES if h==0 and k>E.limit(n)}
    assert bonus=={(10,7),(11,10),(13,11),(14,9),(14,10),(14,11),(15,18),(17,20)}
    assert E.D==(0,6,9,9,9,9,12,9,6)
    for h in range(1,9):
        slope=243+54*h-27*E.D[h]
        assert slope>0 and 3*slope+3*h*h+27*E.D[h]-27*E.limit(9+h)>=390
    for n in [*range(6,37),41,42,43,44,45,54,63,72,90]:
        N=3*n*n
        for a,k in cases(n,full).items():
            for start in (a,1-N-a):
                R=E.build(n,start)
                assert len(R)==(5*n*n+2)//3-k and all((v>0)==(start==a) for p,v in R)
                must_fail(C.examples.check,n,start+1,R)
                cnt+=1
                lines+=N
        if full:print('Finished side',n,flush=True)
    for args in [(5,30),(6,68),(9,149),(9,121),(9,122.5),(10,E.bounds(10,7)[1]+1)]:must_fail(E.build,*args)
    print(cnt,'cubes,',lines,'line sums,',cnt,'wrong starts rejected.',flush=True)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    assert sys.argv[1:] in ([],['--full'])
    receipts()
    layouts()
    partitions()
    examples('--full' in sys.argv)
