"""Check the intersecting maximum neighborhoods by enumerating every subset."""
from pathlib import Path
from brute import options,edge
import hashlib,json,sys
if not __debug__:raise RuntimeError

def compare(prior, cases, roots, retained):
    assert prior==sorted(set(prior)) and set(prior)<=retained<=roots and len(roots)==94641
    left=set(prior)
    total=0
    for m,a,av in cases:
        assert type(m) is int and m in left and m.bit_count()==10
        left.remove(m)
        deg=[sum(edge(m,i,j) for j in range(11)) for i in range(11)]
        assert max(deg)==deg[0]<=6 and len(av)<=deg[0]
        choices=[x>>55 for x in options(m,11)]
        assert av==[j for j in range(11) if 1<<j in choices]
        assert a==max(x.bit_count() for x in choices)==2
        best=[x for x in choices if x.bit_count()==a]
        assert all(x&y for x in best for y in best)
        total+=len(best)
        assert 20+2*3*a<36 and 2*20+4*3*a+9<2*36+4
    raw=''.join(str(x)+'\n' for x in sorted(left)).encode()
    return dict(order=14,previous=len(prior),added=len(cases),remaining=len(left),
        sha256=hashlib.sha256(raw).hexdigest(),audit=dict(subsets=2048*len(cases),maxima=total)),raw
if __name__=='__main__':
    assert sys.argv[1]=='14'
    src=Path(sys.argv[2]).read_bytes()
    report,out=compare(list(map(int,src.splitlines())),json.loads(Path('cases.json').read_text()),
        set(map(int,Path(sys.argv[3]).read_text().split())),{int(x)%2**55 for x in Path(sys.argv[4]).open()})
    report['input_sha256']=hashlib.sha256(src).hexdigest()
    if len(sys.argv)==6:
        with Path(sys.argv[5]).open('xb') as f:f.write(out)
    print(json.dumps(report,indent=2,sort_keys=True))
