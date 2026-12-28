"""Replay all published finite A326823 witnesses and check the Lean record hashes."""
import hashlib,json
from pathlib import Path
from bounded import interrupted,earlier,prefix
from collections import Counter
from math import isqrt
from forward import step

def check(x,c,w):
    y,i,j,z=w
    assert type(c)==int and all(type(n)==int and n>=0 for n in w)
    assert c==max(i,j)<=165 and earlier(x,y)
    for v,k in ((x,i),(y,j)):
        for _ in range(k):v=step(v)
        assert v==z

def reject(x,c,w):
    try:check(x,c,w)
    except AssertionError:return
    raise AssertionError('bad control accepted')

def records():
    digest=lambda b:hashlib.sha256(b).hexdigest()
    for name in ['Merge','Ancestors','Residual']:
        r=json.loads(Path(name+'.receipt.json').read_text())
        a=r['reviewed_replay']
        b=Path(name+'.json').read_bytes()
        m=json.loads(b)
        assert r['indexed'] and a['verdict']=='pass' and not a['unexpected_axioms']
        assert set(a['axioms'])<=set(['propext','Quot.sound','Classical.choice'])
        assert a['manifest_sha256']==digest(b) and m['theorem']==a['theorem']
        assert digest(a['statement'].encode())==a['statement_sha256']==m['statement_sha256']
        assert len(a['modules'])==len(m['modules'])
        for item,rebuilt in zip(m['modules'],a['modules']):
            mod=item['name']
            assert item['sha256']==digest(Path(mod+'.lean').read_bytes())
            assert rebuilt==dict(**item,replay='replaying '+mod)
        print(r['library_id'],m['theorem'])

def main():
    if not __debug__:raise RuntimeError('Enable assertions')
    records()
    hist=Counter()
    early=extra=direct=0
    rows=iter(open('full.jsonl'))
    longest=[]
    for x in range(25,1000001,2):
        if not interrupted(x):continue
        supplied,c,w=json.loads(next(rows))
        assert supplied==x
        check(x,c,w)
        reject(x,c,w[:3]+[w[3]+1])
        hist[c]+=1
        if c==165:longest.append(x)
        if not any(earlier(x,y) for y in prefix(x,c)):early+=1
        if any(earlier(x,y) for y in prefix(x,32)):direct+=1
        elif c<=32:extra+=1
    assert next(rows,None) is None
    assert sum(hist.values())==62777 and longest==[9029]
    assert (early,extra,direct)==(42980,2542,55869)
    assert [sum(v for k,v in hist.items() if k>d) for d in [32,128,165]]==[4366,9,0]
    reject(57,6,[57,6,6,283])
    reject(57,6,[59,5,6,283])
    print('Checked 62777 meetings and rejected 62777 altered endpoints.')
    print('Earlier than direct escape',early,'additional hits at 32',extra)
    print('Unmatched at 32, 128 and 165 steps',4366,9,0)
if __name__=='__main__':main()
