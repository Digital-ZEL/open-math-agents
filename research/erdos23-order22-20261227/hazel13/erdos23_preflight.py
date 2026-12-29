"""Check recursive row hints against eligible neighborhoods before Lean replay."""
from collections import Counter
from pathlib import Path
import json,sys
from erdos23_chain import require,unique
from erdos23_tally import validate

def neighbors(m,k,limit):
    graph=[0]*k
    blocked=0
    for i in range(k):
        row=(m>>(i*(i-1)//2))&((1<<i)-1)
        graph[i]|=row
        blocked|=((row&-row)-1 if row else (1<<i)-1)
        while row:
            bit=row&-row
            graph[bit.bit_length()-1]|=1<<i
            row-=bit
    cap=graph[0].bit_count()
    require(cap==max(x.bit_count() for x in graph) and cap<=limit,'degree cap')
    for i,adj in enumerate(graph):
        if adj.bit_count()==cap:blocked|=1<<i
        require(all(not (graph[j]&adj) for j in range(i) if adj>>j&1),'triangle')
    def extend(pool,picked):
        yield picked
        if picked.bit_count()==cap:return
        while pool:
            bit=pool&-pool
            pool-=bit
            yield from extend(pool&~graph[bit.bit_length()-1],picked|bit)
    return extend(((1<<k)-1)&~blocked,0)

def improves(m,k,s):
    require(type(s) is str and len(s)>0 and len(s)%2==0,'swap encoding')
    p=list(range(k))
    for i in range(0,len(s),2):
        a,b=ord(s[i])-48,ord(s[i+1])-48
        require(0<=a<k and 0<=b<k,'swap bounds')
        p[a],p[b]=p[b],p[a]
    for i in range(k):
        for j in range(i):
            a,b=sorted((p[i],p[j]))
            new=(m>>(b*(b-1)//2+a))&1
            old=(m>>(i*(i-1)//2+j))&1
            if new!=old:return new>old
    return False

def check(order,rows):
    require(type(order) is int and order in (13,14),'order')
    counts=Counter(dict(empty=0,improved=0,descent=0,eligible=0,subsets=0,range=0))
    costs={}
    for root,_,items in rows:
        require(type(root) is int and 0<=root<2**55,'mask')
        hints={(k,c):v for k,c,v in items}
        require(len(hints)==len(items),'duplicate')
        before=counts['eligible']
        pending=[(11,root)]
        while pending:
            k,m=pending.pop()
            counts['subsets']+=1<<k
            for row in neighbors(m,k,20-order):
                counts['eligible']+=1
                c=m|(row<<(k*(k-1)//2))
                if not row and m.bit_count()+(order-k)**2//4<18:
                    counts['empty']+=1
                elif c.bit_count()>order+14 or (k+1==order and c.bit_count()<18):
                    counts['range']+=1
                else:
                    require((k,c) in hints,'missing hint')
                    s=hints.pop((k,c))
                    if s is None:
                        require(k+1<order,'unresolved leaf')
                        pending.append((k+1,c))
                        counts['descent']+=1
                        counts[f'level{k+1}']+=1
                    else:
                        require(improves(c,k+1,s),'non-improving move')
                        counts['improved']+=1
        require(not hints,'unused hints')
        costs[root]=counts['eligible']-before
    validate(order,rows,dict(counts))
    return dict(counts),costs

if __name__=='__main__':
    for folder in sys.argv[1:]:
        def read(name):return json.loads((Path(folder)/name).read_bytes(),object_pairs_hook=unique)
        audit=read('audit.json')
        result,_=check(audit['order'],read('cases.json'))
        require(result==audit['audit'],'independent totals differ')
        print(Path(folder).name,result['eligible'],result['improved'])
