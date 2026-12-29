"""Decode the compact recipes. Use CPython 3.12 and the supplied C++17 replay program."""
import argparse
from concurrent.futures import ProcessPoolExecutor
from functools import lru_cache
from hashlib import sha256
import json
import lzma
from pathlib import Path
import random
import struct
import subprocess
import tempfile
from staircase import ROOT, check, require, formula

SIDES = (71,73,75,77,79,81)


def proposal(n, t, rng, trial):
    """Reconstruct the endpoint labels, interior labels and target edge sums."""
    N = 3*n*n
    q = (N-9)//2
    e = (q+19)//2-t
    if e <= 5 and trial%3 == 0:
        v = q
        z = 9+q*e//3
        a = rng.randint(max(4,z-q-6),(z-2)//2)
        b = z-a
        rest = list(range(q-1))
    else:
        v = rng.randint(max(2*q//3,t+10),q+1)
        a,b = sorted(rng.sample(range(4,min(N-v-2,q+8)),2))
        if b-a < 2:
            return None
        rest = None
    reserved = {v-1,v,v+1,v+2,*range(v-1+a,v+2+a),*range(v+b,v+b+3)}
    if len(reserved)!=10 or max(reserved)>=N:
        return None
    allowed = [x for x in range(N) if x not in reserved]
    bound = N//3*(t+q+4)-(q+3)*t-a-b-4*v-2
    if rest is None:
        j = t+rng.randint(55,195)
        limit = min(len(allowed),max(q,int(2*(bound-sum(allowed[:j]))/(q-1-j))-j+rng.randrange(-12,22)))
        rest = allowed[:j]+rng.sample(allowed[j:limit],q-1-j)
        gap = bound-sum(rest)
        for _ in range(125):
            if gap==0:
                break
            x = rng.choice(rest[j:])
            lo,hi = sorted([x,x+gap])
            y = rng.randint(max(j,lo),min(N-1,hi))
            if x+gap in allowed and x+gap>=j and x+gap not in rest:
                y = x+gap
            if y not in rest and y not in reserved:
                rest.remove(x)
                rest.append(y)
                gap -= y-x
        if gap:
            return None
    require(sum(rest)==bound,"label budget")
    vertices = [v-1,*rest,v+2]
    used = set(rest)
    targets = sorted(x-t for x in allowed if x not in used)
    if min(targets)<1 or max(targets)>sum(sorted(vertices)[-2:]):
        return None
    require(len(targets)==q and sum(targets)==2*sum(vertices)-2*v-1,"edge budget")
    return vertices,targets,[v+t,v+1+t,a,b],rng.randrange(100000)


@lru_cache(None)
def layout(n):
    data = json.loads((ROOT/f"recipe{n}.json").read_bytes())
    pts = data["order"]
    size = (3*n*n+1)//2
    require(len(pts)==size and len({tuple(p) for p in pts})==size,"placement")
    rank = sorted(range(size),key=pts.__getitem__)
    return data,rank,[pts[i] for i in rank]


def generate(n,t,trial,binary):
    require(n in SIDES and 1<=t<=(3*n*n+25)//4 and type(trial) is int and 0<=trial<240,"range")
    rng = random.Random(934871+t)
    for i in range(trial+1):
        candidate = proposal(n,t,rng,i)
    require(candidate is not None,"recipe needs CPython 3.12")
    vertices,targets,special,seed = candidate
    p = subprocess.run([str(binary),str(len(vertices)),str(seed)],check=True,
                       input=" ".join(map(str,vertices+targets)),text=True,capture_output=True,timeout=90)
    labels = [int(x)+t for x in p.stdout.split()]+special
    _,rank,points = layout(n)
    require(len(labels)==len(rank) and min(labels)>0 and max(labels)<65536,"weight range")
    weights = [labels[i] for i in rank]
    check(n,t,[[p,w] for p,w in zip(points,weights,strict=True)])
    return struct.pack(f"<{len(weights)}H",*weights)


def one(job):
    n,t,binary = job
    data,_,_ = layout(n)
    return generate(n,t,data["trials"][t-1],binary)


def build(n,jobs,binary):
    data,_,points = layout(n)
    count = (3*n*n+25)//4
    require(len(data["trials"])==count,"recipe length")
    h = sha256()
    with tempfile.TemporaryDirectory(dir=ROOT) as tmp:
        temp = Path(tmp)/"table.xz"
        with lzma.open(temp,"wb",preset=3) as f, ProcessPoolExecutor(jobs) as pool:
            header = bytes(v for p in points for v in p)
            h.update(header)
            f.write(header)
            tasks = [(n,t,binary) for t in range(1,count+1)]
            for row in pool.map(one,tasks,chunksize=4):
                h.update(row)
                f.write(row)
        require(h.hexdigest()==data["raw_sha256"],"table digest")
        target = ROOT/f"paths{n}.xz"
        if target.exists():
            require(sha256(lzma.decompress(target.read_bytes())).hexdigest()==h.hexdigest(),
                    "existing table differs")
        else:
            temp.replace(target)
    print(n,count,h.hexdigest(),flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--binary",type=Path,default=ROOT/"replay")
    parser.add_argument("--jobs",type=int,default=1)
    parser.add_argument("--sides",type=int,nargs="+",choices=SIDES,default=SIDES)
    parser.add_argument("--example",type=int,nargs=2,metavar=("SIDE","START"))
    args = parser.parse_args()
    binary = args.binary.resolve(strict=True)
    if args.example:
        n,a = args.example
        require(n in SIDES,"side outside the path atlas")
        info = formula(n,a)
        t = info["reflected_start"]
        require(info["method"]=="plateau","use staircase.py outside the path range")
        points = layout(n)[2]
        row = one((n,t,binary))
        weights = struct.unpack(f"<{len(points)}H",row)
        arr = [[p,w if a==t else -w] for p,w in zip(points,weights,strict=True)]
        check(n,a,arr)
        print(json.dumps(arr,separators=(",",":")))
    else:
        for n in args.sides:
            build(n,args.jobs,binary)
