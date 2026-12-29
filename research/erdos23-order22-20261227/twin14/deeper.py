"""Search for marginal improvements on retained depth-twelve prefixes."""
from pathlib import Path
import sys,json,hashlib
from itertools import combinations
from collections import Counter
if not __debug__:raise RuntimeError

def choices(m):
    adj=[0]*12
    for i in range(12):
        v=m>>(i*(i-1)//2)&((1<<i)-1)
        adj[i]|=v
        while v:
            l=v&-v
            adj[l.bit_length()-1]|=1<<i
            v-=l
    d=adj[0].bit_count()
    assert d==max(x.bit_count() for x in adj) and d<=6
    free=[0]
    for j in range(12):
        if adj[j].bit_count()<d and all(adj[i]&((2<<j)-1) for i in range(j+1,12)):
            free+=[s|1<<j for s in free if not adj[j]&s]
    return free

def scan(children,prior):
    tally=Counter(all=0,retained=0,tight=0,intersection=0)
    parents=Counter()
    seen=set()
    examples=[]
    for line in children.open():
        m=int(line)
        tally['all']+=1
        if m%2**55 not in prior:continue
        tally['retained']+=1
        assert m not in seen and 0<=m<2**66
        seen.add(m)
        parents[m%2**55]+=1
        if m.bit_count()>17 or m.bit_count()%2==0:continue
        opts=choices(m)
        a=max(x.bit_count() for x in opts)
        if m.bit_count()+2*a+1!=18:continue
        tally['tight']+=1
        best=[x for x in opts if x.bit_count()==a]
        if all(x&y for x in best for y in best):
            tally['intersection']+=1
            examples.append(m)
    assert parents.keys()==prior
    removed=Counter(m%2**55 for m in examples)
    tally['parents_touched']=len(removed)
    tally['parents_emptied']=sum(parents[m]==count for m,count in removed.items())
    tally['remaining_children']=tally['retained']-len(examples)
    tally['edges11']=sum(m.bit_count()==11 for m in examples)
    tally['edges13']=sum(m.bit_count()==13 for m in examples)
    return dict(tally),sorted(examples)

def verify(xs):
    from brute import edge,options
    for m in xs:
        a=(17-m.bit_count())//2
        assert a in (2,3) and m.bit_count()+2*a+1==18
        deg=[sum(edge(m,i,j) for j in range(12)) for i in range(12)]
        available=[j for j in range(12) if deg[j]<deg[0] and
            all(any(edge(m,i,u) for u in range(j+1)) for i in range(j+1,12))]
        best=[]
        for x in range(4096):
            if x.bit_count()<a:continue
            J=[j for j in range(12) if x>>j&1]
            if any(j not in available for j in J):continue
            if any(edge(m,i,j) for i,j in combinations(J,2)):continue
            assert len(J)==a
            assert all(y&x for y in best)
            best.append(x)
        assert best
        assert m.bit_count()+2*a==17 and m.bit_count()+2*a-1+1==17

def measure(children,raw):
    assert hashlib.sha256(raw).hexdigest()=="6e6e0663d607d65f169a278aa5848168154ebd8fa696823f300a42dd26d5cb78"
    tally,xs=scan(children,set(map(int,raw.splitlines())))
    verify(xs)
    tally['subsets']=4096*len(xs)
    tally['sha256']=hashlib.sha256(''.join(str(m)+'\n' for m in xs).encode()).hexdigest()
    return tally,xs

if __name__=='__main__':
    tally,xs=measure(Path(sys.argv[1]),Path(sys.argv[2]).read_bytes())
    print(json.dumps(tally,indent=2,sort_keys=True))
    if len(sys.argv)==4:
        with Path(sys.argv[3]).open('x') as f:
            for m in xs:print(m,file=f)
