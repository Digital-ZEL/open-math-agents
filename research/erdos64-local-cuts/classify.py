from pathlib import Path
from itertools import combinations
from collections import Counter
def decode(row):
    a=[]; live=set()
    for x in map(int,row.split()[1:]):
        if x<2:
            if x:live.add(len(a))
            a.append(set())
        else:
            a[x-2].add(len(a)-1)
            a[-1].add(x-2)
    return a,live
def canonical(a,live):
    def rec(parts):
        while True:
            nxt=[]
            for p in parts:
                groups={}
                for i in p:groups.setdefault(tuple(len(a[i]&q) for q in parts),set()).add(i)
                nxt.extend(groups[z] for z in sorted(groups))
            if len(nxt)==len(parts):break
            parts=nxt
        for j,p in enumerate(parts):
            if len(p)>1:
                return min(rec(parts[:j]+[{x},p-{x}]+parts[j+1:]) for x in p)
        seq=[next(iter(p)) for p in parts]
        return tuple(tuple(sorted(seq.index(x) for x in a[i])) for i in seq)
    return rec([live,set(range(len(a)))-live])
def path(a,x,y,k,seen):
    if k==0:return x==y
    return x!=y and any(path(a,v,y,k-1,seen|{v}) for v in set(a[x])-seen)
def possible(a):
    return [(i,j) for i,j in combinations(range(3,len(a)),2) if j not in a[i] and not any(path(a,i,j,k,{i}) for k in (3,7,15))]
if __name__=='__main__':
    counts=Counter(canonical(*decode(r)) for r in Path('keys').read_text().splitlines() if r.startswith('K '))
    for a,n in sorted(counts.items(),key=lambda z:len(z[0])):
        print(n,len(a)-3,possible(a),a)
