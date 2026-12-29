"""Check every affine seed symbolically, then verify the finite hypotheses of sparseSquare."""
from collections import Counter
import subprocess,sys
from trees import TABLE
import json
from pathlib import Path

def check_seed(band,j):
    fixed,moving=band['templates'][j]
    f,h=len(fixed),len(moving)
    c=band['slope']
    parity=band['parity']
    assert 0 <= c <= 6 and h in (1,2) and f>0
    assert (parity is None and h==1) or (h==2 and f%2==parity)
    assert band['q']>=f and c*h%2==0
    # With q=f+h*m, represent every endpoint by its coefficient and constant in m.
    ts=c*h//2
    tb=(c*f+1)//2+band['lo']+j
    diff=Counter()
    for k,row in enumerate(fixed+moving):
        assert len(row)==6
        inc=[1,1,-2]*2
        for i,(a,b) in enumerate(row):
            e,g=row[i-1]
            for A,B,s in ((a,b,inc[i]), (a+e+ts,b+g+tb,inc[i]+inc[i-1])):
                # Contribution to multiplicity at x minus multiplicity at x-2.
                if k<f:
                    diff[A,B]+=1
                    diff[A,B+2]-=1
                else:
                    if s<0:
                        A+=s
                        B-=s
                        s=-s
                    for d in range(2//s):
                        diff[A,B+d]+=1
                        diff[A+s,B+d]-=1
    for d in (0,1):
        diff[0,d]-=1
        diff[12*h,12*f+d]+=1
    assert not any(diff.values()),(band['name'],j)

def certify():
    assert __debug__, 'run with assertions enabled'
    count=0
    for b in TABLE:
        assert len(b['templates'])==b['hi']-b['lo']+1
        for j in range(len(b['templates'])):
            check_seed(b,j)
            count+=1
    print(count,'symbolic seed checks passed',file=sys.stderr,flush=True)

    rows=[str(len(TABLE))]
    for band in TABLE:
        rows.append(' '.join(map(str,[band['slope'],band['lo'],band['hi'],band['q'],
                                       -1 if band['parity'] is None else band['parity']])))
    if sys.argv[1:]==['--bands']:
        print('\n'.join(rows))
        return
    limits=json.loads(Path(__file__).with_name("limits.json").read_text())
    assert list(map(int,limits))==list(range(7,30001))
    selected=json.loads(Path(__file__).with_name('selected.json').read_text())
    assert len(set(selected))==len(selected)==200
    base=json.loads((Path(__file__).parent/'../cube-horizon/limits.json').read_text())
    assert set(base)==set(limits)
    for t in limits:
        if int(t) not in selected:assert limits[t]==base[t]
    if sys.argv[1:]:
        low,high=map(int,sys.argv[1:])
        selected=[t for t in selected if low<=t<=high]
    assert selected
    rows.append(str(len(selected)))
    for t in selected:
        a,k=limits[str(t)]
        rows.append(f'{t} {a} {k}')
    result=subprocess.run([str(Path(__file__).resolve().with_name('sparse'))],
        input='\n'.join(rows)+'\n',text=True,capture_output=True,check=True)
    checks=result.stdout.splitlines()
    assert len(checks)==len(selected)
    total=0
    for n,row in zip(selected,checks):
        t,a,k,count,visits=map(int,row.split())
        assert t==n and [a,max(3,k)]==limits[str(t)] and count==4*a+(t+2)//3
        total+=visits
    print(total,'children inspected, starts',len(selected))
    result=subprocess.run([str(Path(__file__).resolve().with_name('reverse'))],
        input='\n'.join(rows)+'\n',text=True,capture_output=True,check=True)
    backward=result.stdout.splitlines()
    assert len(backward)==len(selected)
    nodes=0
    for n,row in zip(selected,backward):
        t,a,k,before,first,prev,at,size=map(int,row.split())
        assert n==t and [a,k]==limits[str(t)]
        assert (before,first,prev,at)==(0,1,0,1)
        nodes+=size
    print(nodes,'backward nodes checked')
if __name__=='__main__':
    if not __debug__: raise ValueError('enable assertions')
    certify()
