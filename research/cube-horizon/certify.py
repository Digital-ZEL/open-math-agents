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
    lo,hi=map(int,sys.argv[1:] or ('7','30000'))
    assert 7<=lo<=hi<=30000
    rows.append(str(hi-lo+1))
    for t in range(lo,hi+1):
        a,k=limits[str(t)]
        rows.append(f'{t} {a} {k}')
    result=subprocess.run([str(Path(__file__).resolve().with_name('sparse'))],
        input='\n'.join(rows)+'\n',text=True,capture_output=True,check=True)
    checks=result.stdout.splitlines()
    assert len(checks)==hi-lo+1
    total=0
    for n,row in enumerate(checks,lo):
        t,a,k,count,visits=map(int,row.split())
        assert t==n and [a,max(3,k)]==limits[str(t)] and count==4*a+(t+2)//3
        total+=visits
    print(total,'children inspected, starts',lo,'through',hi)
    result=subprocess.run([str(Path(__file__).resolve().with_name('reverse'))],
        input='\n'.join(rows)+'\n',text=True,capture_output=True,check=True)
    backward=result.stdout.splitlines()
    assert len(backward)==hi-lo+1
    nodes=0
    for n,row in enumerate(backward,lo):
        t,a,k,before,first,prev,at,size=map(int,row.split())
        assert n==t and [a,k]==limits[str(t)]
        assert (before,first,prev,at)==(0,1,0,1)
        nodes+=size
    print(nodes,'backward nodes checked')
    for top in (50,100,256,512,1024,2048,4096,5000,6000,7000,8192,9000,10000,12000,14000,15000,16000,18000,20000,22000,25000,27500,30000):
        if lo==7 and hi>=top:
            print('through',top,'sufficient even side',2*max(limits[str(i)][1] for i in range(7,top+1)))

if __name__=='__main__':
    if not __debug__: raise ValueError('enable assertions')
    certify()
