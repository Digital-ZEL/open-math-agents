"""Audit one batch independently and compare it with the previous external residual."""
from pathlib import Path
import hashlib,json,sys
from collections import Counter
from brute import options, beats
if not __debug__:raise RuntimeError("enable assertions")

def read(path):
    return json.loads(path.read_text())

def compare(order, data, prior, kept, children):
    assert order in (13,14)
    roots=set(map(int,kept.read_text().split()))
    retained=Counter(int(x)%2**55 for x in children.open())
    assert len(roots)==(87142 if order==13 else 94641)
    assert prior and prior <= retained.keys() <= roots
    counts=Counter()
    seen=set()
    def walk(m,k,hints):
        counts['subsets']+=2**k
        for c in options(m,k):
            counts['eligible']+=1
            if c==m and m.bit_count()+(order-k)**2//4<18:
                counts['empty']+=1
            elif c.bit_count()>order+14 or (k+1==order and c.bit_count()<18):
                counts['range']+=1
            else:
                s=hints.pop((k,c))
                if s is None:
                    assert k+1<order
                    counts['descent']+=1
                    counts[f'level{k+1}']+=1
                    walk(c,k+1,hints)
                else:
                    assert beats(c,s,k+1)
                    counts['improved']+=1
    for m,num,rows in data:
        assert type(m) is int and m in prior and m not in seen
        assert num==retained[m] and num>0
        seen.add(m)
        hints={(k,c):s for k,c,s in rows}
        assert len(hints)==len(rows)
        walk(m,11,hints)
        assert not hints
    assert len(seen)>0
    result=sorted(prior-seen)
    assert counts['eligible']==sum(counts[k] for k in ('descent','improved','range','empty'))
    assert len(result)+len(seen)==len(prior)
    raw=''.join(str(x)+'\n' for x in result).encode('ascii')
    return dict(order=order,previous=len(prior),added=len(seen),remaining=len(result),
                sha256=hashlib.sha256(raw).hexdigest(),audit=dict(counts)),raw
if __name__=='__main__':
    n=int(sys.argv[1])
    raw=Path(sys.argv[2]).read_bytes()
    prior=list(map(int,raw.splitlines()))
    assert prior==sorted(set(prior))
    report,out=compare(n,read(Path('cases.json')),set(prior),*map(Path,sys.argv[3:5]))
    report['input_sha256']=hashlib.sha256(raw).hexdigest()
    if len(sys.argv)==6:
        with Path(sys.argv[5]).open('xb') as f:f.write(out)
    print(json.dumps(report,indent=2,sort_keys=True))
