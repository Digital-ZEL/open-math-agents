from pathlib import Path as P
import json,hashlib,collections as co
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def fields(d,i):
    f=d/f'{i:03}'
    g=f.with_suffix('.g6')
    left=f.with_suffix('.left')
    rows=f.with_suffix('.log').read_text().splitlines()
    _,cnt,bad,terms=rows[-1].split()
    assert int(bad)==len(left.read_text().splitlines())
    assert rows[-2].startswith('leaves ') and rows[-1].startswith('summary ')
    return list(map(int,[cnt,bad,terms,rows[-2].split()[1]]))+[sha(g),sha(left)]
def table(d,n,ct):
    l=[fields(d,i) for i in range(ct)]
    assert all((d/f'{i:03}.g6').stat().st_size==l[i][0]*(15 if n==13 else 18) for i in range(ct))
    return dict(totals=list(map(sum,list(zip(*l))[:4])),partitions=l)
def match(n,ct):
    rows=[]
    edges=co.Counter()
    high=co.Counter()
    for i in range(ct):
        f=P('wide')/str(n)/f'{i:03}'
        gen=f.with_suffix('.gen').read_text().splitlines()
        assert f'class={i}/{ct}' in gen[0] and 'd0D'+str(n-1) in gen[0]
        log=f.with_suffix('.log').read_text().splitlines()
        sp=next(l for l in log if l.startswith('split '))
        low=list(map(int,sp.split()[1:]))
        assert low[0]==sum(low[1:])==int(gen[-1].split()[1])
        assert int(log[-1].split()[1])==low[-1]
        for l in log:
            if l.startswith('edge '):
                _,m,x,y=l.split()
                edges[int(m)]+=int(x); high[int(m)]+=int(y)
        left=f.with_suffix('.left')
        assert len(left.read_text().splitlines())==int(log[-1].split()[2])
        rows.append(low+list(map(int,log[-1].split()[2:]))+[int(log[-2].split()[1]),sha(left)])
    z=list(map(sum,list(zip(*rows))[:9]))
    assert sum(edges.values())==z[0] and sum(high.values())==z[5]
    assert sum(edges[i] for i in range(18))==z[1]
    assert sum(edges[i]-high[i] for i in range(18,28))==z[2]
    assert (n==13 or edges[28]-high[28]==z[3])
    return dict(totals=z,edges=dict(edges),high=dict(high),partitions=rows)
if not __debug__:raise RuntimeError
allinfo={}
for n,b,ct in [(13,18838128,20),(14,387874004,250)]:
    whole=match(n,ct)
    hi=table(P('higher/dense')/str(n),n,100)
    assert b==whole['totals'][2] and hi['totals'][0]==whole['totals'][4]
    if n==14:
        mid=table(P('parts'),14,500)
        assert mid['totals'][0]==whole['totals'][3]
        allinfo['band28']=mid
    print(n,whole['totals'],hi['totals'])
    allinfo['whole'+str(n)]=whole
    allinfo['upper'+str(n)]=hi
print(mid['totals'])
P('partitions.json').write_text(json.dumps(allinfo,indent=1)+'\n')
