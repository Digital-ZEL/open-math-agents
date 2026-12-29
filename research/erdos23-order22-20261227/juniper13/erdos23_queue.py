"""Select unproved candidates after checking every prior inventory transition."""
import argparse,json
from pathlib import Path
from erdos23_chain import apply,encode,require,unique

def select(raw,ranked):
    allowed=set(map(int,raw.splitlines()))
    require(raw==encode(allowed) and all(0<=m<2**55 for m in allowed),'invalid inventory')
    seen=set()
    records=[]
    for score,row in ranked:
        require(type(score) is int and score>=0,'invalid estimate')
        m,children,hints=row
        require(type(m) is int and 0<=m<2**55 and m not in seen,'duplicate or invalid candidate')
        require(type(children) is int and children>0 and isinstance(hints,list),'invalid row')
        seen.add(m)
        if m in allowed:
            records.append((score,row))
    return sorted(records,key=lambda item:(item[0],item[1][0]))

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('order',type=int,choices=[13,14])
    p.add_argument('prior',type=Path)
    p.add_argument('ranked',type=Path)
    p.add_argument('folders',nargs='+',type=Path)
    p.add_argument('--count',required=True,type=int)
    args=p.parse_args()
    raw=args.prior.read_bytes()
    for folder in args.folders:raw=apply(args.order,raw,folder)
    records=select(raw,json.loads(args.ranked.read_bytes(),object_pairs_hook=unique))
    require(0<args.count<=len(records),'insufficient candidates')
    print(json.dumps(dict(order=args.order,status='unproved',available=len(records),selected=records[:args.count])))
