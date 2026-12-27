"""Optional rediscovery of the exceptional cycles, given just their five parameters."""
from pathlib import Path
from subprocess import run
import argparse
import io
import contextlib
import json
from audit import labels
from odd import T

def find(b,seed):
    a,u,c,e,f=T['labels'][b]['params']
    cuts=[a+2,a+2,u,a+u+1,e,a+e+2,f,a+f+1,c,a+c+2]+[min(u+c,e+f)]*2
    assert cuts==sorted(cuts)
    free=[1000*sum(t<=i for t in cuts)+i for i in range(1,75+24*b)]
    args=[str(Path(__file__).with_name('discover').resolve()),str(b),'2600','250',str(seed)]
    attempt=run(args,input=' '.join(map(str,[a,u,c,e,f,*free])),capture_output=True,text=True,check=True)
    if not attempt.stdout.startswith('FOUND '):
        raise SystemExit('Budget exhausted. No conclusion.')
    header,*rings=attempt.stdout.splitlines()
    assert list(map(int,header.split()[1:]))==[a,u,c,e,f]
    cycles=[list(map(lambda v:divmod(int(v),1000),row.split())) for row in rings]
    result={'params':[a,u,c,e,f],'cycles':sorted(cycles,key=len,reverse=True)}
    with contextlib.redirect_stdout(io.StringIO()):labels(b,result)
    return result

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required')
    parser=argparse.ArgumentParser()
    parser.add_argument('b',type=int,choices=range(10))
    parser.add_argument('--seed',type=int,default=11)
    args=parser.parse_args()
    print(json.dumps(find(args.b,args.seed)))
