"""Optional templates outside the frozen enumeration and cutoff tables."""
from pathlib import Path
import json
from trees import TABLE
from certify import check_seed
from inverse import verify_endpoint,endpoint_path

EXTRA=json.loads(Path(__file__).with_name('supplement.json').read_text())
ALL=TABLE+EXTRA

def certificate(n,a):
    if type(n)!=int or n<6 or n%2 or type(a)!=int:raise ValueError('expected an even side from six and integer start')
    t=max(a,1-3*n*n-a)
    p=endpoint_path(ALL,n*n//4,t)
    if not p:raise ValueError('outside these templates')
    return dict(side=n,start=a,minimum=3*n*n//2,negate=a!=t,pieces=p)

if __name__=='__main__':
    import sys
    if not __debug__:raise ValueError('enable assertions')
    for i,b in enumerate(EXTRA):
        check_seed(b,0)
        for r in (b['q'],b['q']+2,101,1000001):
            t=(b['slope']*r+1)//2+b['lo']
            verify_endpoint(ALL,r,t,[(r,len(TABLE)+i,0,1)])
    if len(sys.argv)>1:
        print(json.dumps(certificate(*map(int,sys.argv[1:]))))
    else:
        print('verified',len(EXTRA),'supplementary templates')
        for n,a in [(52,1985),(58,1687),(58,1257)]:
            print(certificate(n,a))
