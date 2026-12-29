"""Expand a checked side-46 cycle array to any odd multiple of the side."""
import argparse
import json
from side46 import N, construct
from verify import check, require


def colors(cells):
    """Find the two alternating colors on every cycle."""
    lines = {}
    for i,(p,_) in enumerate(cells):
        for d in range(3):
            lines.setdefault((d,*p[:d],*p[d+1:]),[]).append(i)
    require(len(lines)==N and len(cells)==3174, "wrong seed size")
    adj = [[] for _ in cells]
    singles = []
    for ids in lines.values():
        if len(ids)==1:
            singles.extend(ids)
        else:
            require(len(ids)==2, "line is neither a singleton nor a pair")
            i,j = ids
            adj[i].append(j)
            adj[j].append(i)
    require(sorted(singles)==list(range(3174)), "uneven singleton counts")
    color = [None]*len(cells)
    for i in range(len(cells)):
        if color[i] is not None:
            continue
        color[i] = 0
        stack = [i]
        while stack:
            u = stack.pop()
            for v in adj[u]:
                if color[v] is None:
                    color[v] = 1-color[u]
                    stack.append(v)
                require(color[v]!=color[u], "odd cycle")
    return color


def build(a,d):
    require(type(d) is int and d>=3 and d%2==1, "odd side multiplier at least three required")
    require(type(a) is int and -3173<=max(a,1-N-a)<=1587 and max(a,1-N-a)!=0,
            "use a nonzero reflected seed start up to 1587")
    seed = construct(a)
    require(check(46,a,seed)==3174, "seed support")
    color = colors(seed)
    w = d*d
    h = w//2
    out = []
    for i in range(w):
        u,v = divmod(i,d)
        delta = (i-h,(i+h)%w-h)
        for c,((x,y,z),b) in zip(color,seed):
            out.append([[x*d+u,y*d+v,z*d+(u+v)%d],w*b+delta[c]])
    start = w*a-h
    require(check(46*d,start,out)==3174*w, "expanded support")
    return dict(side=46*d,start=start,minimum=3174*w),sorted(out)


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("start",type=int,help="original side-46 start")
    parser.add_argument("factor",type=int,help="odd multiplier of the side")
    parser.add_argument("--cells",action="store_true")
    args = parser.parse_args()
    info,cells = build(args.start,args.factor)
    print(json.dumps(cells if args.cells else info,separators=(",",":")))
