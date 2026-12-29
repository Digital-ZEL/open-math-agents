"""Partition supplied depth-11 roots by their retained child counts. No proof credit."""
import argparse,csv,hashlib,heapq,json
from pathlib import Path

def require(ok,msg):
    if not ok:raise ValueError(msg)

def masks(path,bits):
    last=-1
    with path.open('rb') as f:
        for line in f:
            m=int(line)
            require(line==str(m).encode()+b'\n' and last<m<1<<bits,'inventory format, order or range')
            yield m
            last=m

def costs(roots,children):
    counts=dict.fromkeys(masks(roots,55),0)
    for child in masks(children,66):
        m=child%2**55
        if m in counts:counts[m]+=1
    require(counts and min(counts.values())>0,'empty inventory or unrepresented root')
    return counts

def allocate(counts,k):
    require(type(k) is int and 1<=k<=len(counts),'group count')
    require(all(type(c) is int and c>0 for c in counts.values()),'child count')
    queue=[(0,i) for i in range(k)]
    for m,c in sorted(counts.items(),key=lambda item:(-item[1],item[0])):
        load,i=heapq.heappop(queue)
        yield i,m,c
        heapq.heappush(queue,(load+c,i))

def verify(counts,k,rows):
    require(type(k) is int and 1<=k<=len(counts),'group count')
    loads=[0]*k
    seen=set()
    for i,m,c in rows:
        require(all(type(v) is int for v in (i,m,c)) and 0<=i<k,'group or entry')
        require(m not in seen and m in counts and c==counts[m] and c>0,'duplicate, missing or altered root')
        seen.add(m)
        loads[i]+=c
    require(seen==counts.keys() and min(loads)>0,'incomplete partition')
    return dict(scope='external inventory only',roots=len(seen),groups=k,
                children=sum(loads),lightest=min(loads),heaviest=max(loads))

header=['group','mask_decimal','retained_children']
def read(path):
    with path.open(newline='') as f:
        rows=csv.reader(f)
        require(next(rows,None)==header,'header')
        for row in rows:
            values=tuple(map(int,row))
            require(row==list(map(str,values)) and len(row)==3,'row format')
            yield values

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for field in ('roots','children','table'):p.add_argument(field,type=Path)
    p.add_argument('--groups',type=int,required=True)
    p.add_argument('--write',action='store_true')
    a=p.parse_args()
    counts=costs(a.roots,a.children)
    if a.write:
        rows=list(allocate(counts,a.groups))
        verify(counts,a.groups,rows)
        with a.table.open('x',newline='') as f:
            w=csv.writer(f)
            w.writerow(header)
            w.writerows(rows)
    report=verify(counts,a.groups,read(a.table))
    report['sha256']=dict(roots=digest(a.roots),children=digest(a.children),table=digest(a.table))
    print(json.dumps(report,indent=2))
