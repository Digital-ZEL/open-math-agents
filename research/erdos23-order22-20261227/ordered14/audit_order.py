"""Independent verification using combinations and direct row comparisons."""
from itertools import combinations
from pathlib import Path
from hashlib import sha256
import sys,json
def require(ok):
    if not ok: raise ValueError('audit mismatch')
def rows(m):
    adj=[set() for _ in range(12)]
    for i in range(12):
        for j in range(i):
            if (m >> (i*(i-1)//2+j))&1:
                adj[i].add(j)
                adj[j].add(i)
    d=len(adj[0])
    require(3<=d<=6 and max(map(len,adj))==d and adj[0]==set(range(1,d+1)))
    first=max(min([i]+list(adj[i])) for i in range(12))
    free=[i for i in range(first,12) if len(adj[i])<d]
    tight={i for i in free if len(adj[i])+1==d}
    options=[]
    for size in range(len(free)+1):
        for tup in combinations(free,size):
            if any(j in adj[i] for i,j in combinations(tup,2)):continue
            s=frozenset(tup)
            legal=all(tuple(j in s for j in range(i))<=tuple(j in adj[i] for j in range(i)) for i in range(1,12))
            options.append((s,legal))
    return d,tight,options
def allows(d,tight,sets,need):
    for i,x in enumerate(sets):
        for y in sets[i:]:
            u=len(x)+len(y)
            if u>=need and max(len(x),len(y))<=d and not x&y&tight:return True
            if u+1>=need and max(len(x),len(y))<d and not x&y:return True
    return False
def assess(m):
    d,tight,opts=rows(m)
    need=18-m.bit_count()
    legal=[x for x,b in opts if b]
    a=max(map(len,legal))
    maximum=[x for x in legal if len(x)==a]
    return (not allows(d,tight,[x for x,_ in opts],need),not allows(d,tight,legal,need),
            need>min(a+d,2*a+1),need==2*a+1 and all(x&y for x in maximum for y in maximum))
def main(roots,children):
    require(sha256(roots.read_bytes()).hexdigest()=='6b9dbf42cfc982da8ef9448b0dd9944d2ea7da340dfde3b91f097968e0e2a5be')
    require(sha256(children.read_bytes()).hexdigest()=='ccd9cfb7b8d719645ab9302ee4c9162fc86a0872d20d0a06bc54deca873235ac')
    keep=set(map(int,roots.read_text().splitlines()))
    result=[[] for _ in range(4)]
    total=used=0
    with children.open() as f:
        for line in f:
            m=int(line)
            if (m&((1<<55)-1)) not in keep:continue
            total+=1
            if m.bit_count()>=18:continue
            used+=1
            for seq,hit in zip(result,assess(m)):
                if hit:seq.append(m)
    for seq,name in zip(result,['rejected','ordered.txt','capacity.txt','meet.txt']):
        require(seq==list(map(int,Path(name).read_text().splitlines())))
    a,b,c,d=map(set,result)
    require(a|c|d<=b)
    print(json.dumps(dict(total=total,below18=used,baseline=len(a),ordered=len(b),
        bound=len(c-a),meet=len(d-c-a),other=sorted(b-a-c-d)),indent=2))
if __name__=='__main__':main(*map(Path,sys.argv[1:]))
