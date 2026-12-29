"""Check a supplied graph representative table. Does not establish frontier membership."""
import json,sys
from pathlib import Path

def require(ok,reason):
    if not ok:raise ValueError(reason)

def unique(items):
    out={}
    for k,v in items:
        require(k not in out,'duplicate field')
        out[k]=v
    return out

def mask(n,value):
    require(type(value) is str and 1<=len(value)<=30 and value.isascii() and
            value.isdecimal() and str(int(value))==value,'expected canonical decimal text')
    m=int(value)
    require(m<1<<(n*(n-1)//2),'mask out of range')
    return m

def perm(n,p):
    require(type(p) is list and len(p)==n and all(type(x) is int for x in p)
            and sorted(p)==list(range(n)),'invalid permutation')
    return p

def transport(n,p,q):
    """Map a proposal on the representative to a proposal on the target."""
    perm(n,p)
    perm(n,q)
    return [p[i] for i in q]

def relabel(n,m,p):
    """Edge (i,j) in the returned graph is edge (p[i],p[j]) in m."""
    perm(n,p)
    require(type(m) is int and 0<=m<1<<(n*(n-1)//2),'invalid mask')
    result=0
    for i in range(n):
        for j in range(i):
            u,v=sorted((p[i],p[j]))
            result|=((m>>(v*(v-1)//2+u))&1)<<(i*(i-1)//2+j)
    return result

def check(packet):
    require(type(packet) is dict and set(packet)=={'order','targets','representatives','links'},'fields')
    n=packet['order']
    require(type(n) is int and 1<=n<=14,'order')
    def read(field):
        xs=packet[field]
        require(type(xs) is list,'list expected')
        values={mask(n,x) for x in xs}
        require(len(values)==len(xs),'duplicate '+field)
        return values
    targets=read('targets')
    reps=read('representatives')
    links=packet['links']
    require(type(links) is list and len(links)==len(targets),'link count')
    seen=set()
    used=set()
    for row in links:
        require(type(row) is list and len(row)==3,'expected target, representative and permutation')
        x,y,p=row
        e,f=mask(n,x),mask(n,y)
        require(e in targets and e not in seen,'unlisted or repeated target')
        require(f in reps,'unlisted representative')
        require(relabel(n,e,p)==f,'permutation mismatch')
        seen.add(e)
        used.add(f)
    require(seen==targets,'missing target')
    return dict(scope='supplied targets only',order=n,targets=len(targets),
                representatives=len(reps),used=len(used),inside=reps<=targets)

if __name__=='__main__':
    if len(sys.argv)!=2:raise SystemExit('usage: erdos23_links.py PACKET.json')
    print(json.dumps(check(json.loads(Path(sys.argv[1]).read_bytes(),object_pairs_hook=unique))))
