"""Offline mathematical checks for the consecutive intervals extension."""
from pathlib import Path
from hashlib import sha256
from collections import Counter
from itertools import product
import subprocess,sys,json,re
from bundle import bundle
import cubes as C
from labels import labels,check_labels,template
root=Path(__file__).resolve().parent

def receipts():
    assert (root/'CubeIntervals.lean').read_text()==bundle()
    for script,out in [('make_six.py','SixTail.lean'),('make_labels.py','CycleLabels.lean')]:
        assert subprocess.check_output([sys.executable,'-B',str(root/script)])==(root/out).read_bytes()
    for name in ['Staircase','CycleLabels','SixTail']:
        obj=json.loads((root/(name+'.receipt.json')).read_bytes())
        r=obj['reviewed_replay']
        assert obj['indexed'] and r['verdict']=='pass' and not r['unexpected_axioms']
        m=root/(name+'.json')
        assert sha256(m.read_bytes()).hexdigest()==r['manifest_sha256']
        data=json.loads(m.read_bytes())
        assert r['theorem']==data['theorem'] and sha256(r['statement'].encode()).hexdigest()==data['statement_sha256']==r['statement_sha256']
        assert data['modules']==[dict(name=name,sha256=sha256((root/(name+'.lean')).read_bytes()).hexdigest())]
        assert all(r['modules'][0][k]==v for k,v in data['modules'][0].items())
        print('Math Harness',obj['library_id'],r['theorem'])
    print('Sources regenerated and three proof records matched. This quick check does not run Lean.',flush=True)

def polynomial(name,edges,mutate):
    # Exact coefficients for X^(a*m+b) after multiplying by 1-X^2.
    fixed,moving=template(name)
    if mutate:
        a,b,d=moving[0][0]
        moving[0][0]=(a,b+1,d)
    def seq(row):
        if not edges:return row
        return [tuple(x+y for x,y in zip(v,w)) for v,w in zip(row,row[1:]+row[:1])]
    coef=Counter()
    for row in fixed:
        for a,b,d in seq(row):
            coef[a,b]+=1
            coef[a,b+2]-=1
    for row in moving:
        for a,b,d in seq(row):
            for j,s in {1:((0,1),(1,1)),2:((0,1),),-1:((1,-1),(2,-1)),-2:((2,-1),)}[d]:
                coef[a,b+j]+=s
                coef[a+d,b-d+j]-=s
    r=sum(map(len,fixed))-18
    lo,hi=((9,(r-1)//2),(27,3*r//2)) if edges else ((0,0),(18,r))
    for j in [0,1]:
        coef[lo[0],lo[1]+j]-=1
        coef[hi[0],hi[1]+j]+=1
    if edges and not r%2:
        coef[18,r-1]+=1
        coef[18,r+1]-=1
    return not any(coef.values())

def proof_coordinates(text):
    norm=' '.join(text.replace('*','').split())
    for which,seq,values in [('six',C.C6,[0,2,1,5,3,4]),('nine',list(C.low()),list(C.low().values()))]:
        coords=', '.join(''.join(map(str,p)) for p in seq)
        phrase=f'For {which} cells use '+('positions ' if which=='six' else '')+coords+' with labels a plus '+', '.join(map(str,values))
        if phrase not in norm:return False
    return True

def check_frame(n,h,k):
    cycles,frame=C.piece(n,h,k)
    assert len(cycles)==k
    excluded=set(product(range(3),range(h),range(h)))
    assert sorted(map(len,cycles))==sorted(([6] if n%3 and h==0 else []) + [9]*(k-int(bool(n%3 and h==0))))
    for row in cycles:
        seq=[tuple(p) for p in row]
        assert all(all(0<=i<n for i in p) for p in seq)
        cnt=Counter(l for p in seq for l in C.lines(p))
        assert len(cnt)==2*len(seq) and not (cnt.keys()&excluded)
        assert all(sorted(cnt[l] for l in C.lines(p))==[1,2,2] for p in seq)
        assert all(len(set(C.lines(p))&set(C.lines(q)))==1 for p,q in zip(seq,seq[1:]+seq[:1]))
        excluded.update(cnt)
    assert len(set(map(tuple,sum(frame,[]))))==sum(map(len,frame))
    assert all(len(p)==3 and all(type(i)==int and 0<=i<n for i in p) for group in frame for p in group)
    C.visible(frame,n,excluded)

def tests(full):
    proof=(root.parent/'uniform-starts'/'PROOF.md').read_text()
    assert proof_coordinates(proof)
    assert not proof_coordinates(proof.replace('120, 100, 200','120, 220, 200'))
    for name in ['odd9','even9','odd6','even6']:
        for edge in [False,True]:
            assert polynomial(name,edge,False)
            assert not polynomial(name,edge,True)
    for mixed in (False,True):
        for k in [*range(1,102),500,501,1000,1001]:
            check_labels(k,mixed,labels(k,mixed))
        bad=labels(4,mixed)
        bad[0][1],bad[0][2]=bad[0][2],bad[0][1]
        try:check_labels(4,mixed,bad)
        except AssertionError:pass
        else:raise AssertionError('bad order accepted')
    names={tuple(map(int,x.split(','))) for x in C.TABLE}
    names.update([(6,0,0),(6,0,1),(3,0,0),(4,1,0),(5,2,0)])
    names.update((6+h,h,0) for h in range(1,6))
    names.update((n,0,1) for n in range(7,12))
    for n,h,k in sorted(names):check_frame(n,h,k)
    print('Verified printed coordinates, 8 polynomial identities, 8 mutations and',len(names),'templates.',flush=True)
    regions=hits=lines=rejects=0
    for n in [*range(6,30),30,31,32,33,34,35,36,41,47,48,61,77]:
        N=3*n*n
        K=C.capacity(n)
        lower=C.interval(n,K)[0]
        for x in (lower-1,2-N-lower):
            try:C.staircase(n,x)
            except ValueError:pass
            else:raise AssertionError('unproved start accepted')
        if n%6==0:assert lower==9*n*n//4-12
        cases=[(N,0),(10**40,0),(C.interval(n,1)[1]+1,0)]
        for k in range(1,K+1):
            a,b=C.interval(n,k)
            if k>1:assert b+1==C.interval(n,k-1)[0]
            assert C.staircase(n,b)[1]==k and C.staircase(n,a)[1]==k
            assert C.staircase(n,b+1)[1]==k-1
            regions+=1
            if full and n<=23:cases.extend((x,k) for x in range(a,b+1))
            elif n<=17 or k in (1,2,3,K//2,K-1,K):cases.extend([(a,k),(b,k)])
        for a,k in cases:
            for x in [a,1-N-a]:
                cube=C.build(n,x)
                assert len(cube)==(5*n*n+2)//3-k
                if k and k<=K:
                    c=9*k-(3 if n%3 else 0)
                    assert 2*a+3*c<=2*N+1<2*a+3*(c+9)
                hits+=1
                lines+=N
                try:C.examples.check(n,x+1,cube)
                except ValueError:rejects+=1
                else:raise AssertionError('wrong start accepted')
    print(regions,'adjacent ranges,',hits,'cubes,',lines,'sums,',rejects,'wrong starts rejected.',flush=True)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    assert sys.argv[1:] in ([],['--full'])
    for line in (root/'SHA256SUMS').read_text().splitlines() if (root/'SHA256SUMS').exists() else []:
        h,name=line.split('  ',1)
        assert sha256((root/name).read_bytes()).hexdigest()==h,name
    receipts()
    tests('--full' in sys.argv)
