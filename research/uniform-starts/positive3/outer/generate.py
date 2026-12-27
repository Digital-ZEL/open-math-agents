"""Rebuild all outer witnesses by packing triples in the remaining target set."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from pathlib import Path
import argparse
import json
from audit import check

# Each coordinate word xyz names cell (x,y,z).
# H carries labels independent of the given start. Every M cell touches
# two H cells, and L comprises a cycle or three disjoint paths.
LAYOUT = {
 39: (
   "000 110 132 233 401 443",
   "001 010 100 112 133 232 243 403 441",
   "022 422 420 220 221 121 124 144 044 034 434 414 214 204 304 302 342 340 330 331 311 313 323 023"),
 40: (
   "000 011 022 102 113 224 231 301 344 414",
   "010 024 031 101 114 122 221 234 304 341 411 444",
   "200 203 003 042 242 212 312 313 402 432 433 423 420 320 330 130 140 143"),
 41: (
   "000 012 111 140 214 230 242 304 322 331 343 401 413 420",
   "001 010 042 100 112 141 204 211 220 232 243 302 313 321 330 344 403 414 422 431 440",
   "023 033 133 134 124 024")
}

def parameters(a):
    if 26<=a<=39:
        # Five labelings of the 24-cycle, with small changes to H.
        if a in (26,29,32,35):
            offsets=[0,10,22,15,23,16,1,12,21,7,8,6,13,17,5,19,4,14,2,18,3,9,20,11]
        elif a in (27,30):
            offsets=[0,9,22,8,21,7,19,6,18,5,17,4,16,3,15,2,14,13,20,12,23,11,1,10]
        elif a==28:
            offsets=[0,11,3,10,9,21,8,20,7,19,6,18,5,17,4,16,2,15,1,14,23,13,22,12]
        elif a==38:
            offsets=[0,7,19,5,20,14,3,15,4,16,17,18,10,6,21,8,22,9,23,13,2,12,1,11]
        else:
            offsets=[0,11,1,12,2,13,3,14,4,15,5,16,18,17,7,19,6,21,8,20,10,23,9,22]
        special={31:[1,35,1,2,30,1],33:[1,5,1,2,14,1],34:[1,35,1,30,2,1],
                 36:[1,6,1,14,2,1],37:[2,29,2,4,1,2],39:[1,6,1,14,2,1]}
        return 39, special.get(a,[1,2,1,2,2,1]), offsets
    if 40<=a<=52:
        # Paths of 3, 5 and 10 vertices whose ends also meet H.
        return [
          (40,[10,2,3,7,6,2,1,1,2,1],[8,4,11, 16,0,13,7,14, 15,2,3,1,5,9,10,12,6,17]),
          (40,[9,2,3,5,8,2,1,1,2,1],[9,0,10, 17,1,11,2,14, 16,4,13,8,6,5,3,12,7,15]),
          (40,[10,2,3,5,7,2,1,1,2,1],[8,7,11, 17,2,3,5,15, 14,10,13,9,12,4,0,6,1,16])
        ][a%3]
    if 53<=a<=66:
        # One six-cycle. Only two hidden labels vary.
        r,s=[(4,10),(5,2),(4,15),(18,10),(5,2),(4,15),(18,10),(5,2),
             (13,18),(17,11),(5,2),(9,12),(4,10),(5,2)][a-53]
        return 41,[1,r,1,s,2,2,1,1,2,1,2,2,1,1],[0,2,1,5,3,4]
    raise ValueError(a)

def pack(available, shifts, forward):
    """Cover remaining values by triples (v,v+x,v+y), x and y prescribed."""
    sizes=Counter(shifts)
    shapes=sorted(sizes,key=lambda t:sum(1<<x for x in t))
    @lru_cache(maxsize=10000)
    def fill(pool,counts):
        if not pool:
            return ()
        v=min(pool)
        for i,(x,y) in enumerate(shapes):
            if counts[i] and v+x in pool and v+y in pool:
                rest=counts[:i]+(counts[i]-1,)+counts[i+1:]
                tail=fill(pool-{v,v+x,v+y},rest)
                if tail is not None:
                    return ((shapes[i],v),)+tail
        return None
    found=fill(frozenset(available),tuple(sizes[k] for k in shapes))
    if found is None:
        raise RuntimeError("Unpacked target set")
    bags=defaultdict(list)
    for k,v in found:
        bags[k].append(v)
    return [bags[k].pop(0 if forward else -1) for k in shifts]

def build(a):
    size,constants,offsets=parameters(a)
    H,M,L=(word.split() for word in LAYOUT[size])
    h=dict(zip(H,constants,strict=True))
    low={p:a+t for p,t in zip(L,offsets,strict=True)}
    cube=(low|h)
    # Read every output not depending on an M label.
    remaining=set(range(a,a+75))
    for axis,i,j in product(range(3),range(5),range(5)):
        pair=f'{i}{j}'
        line=[pair[:axis]+str(t)+pair[axis:] for t in range(5)]
        if not any(p in M for p in line):
            remaining.remove(sum(cube.get(p,0) for p in line))
    shifts=[]
    for p in M:
        x,y=sorted(h[q] for q in H if sum(i!=j for i,j in zip(p,q))==1)
        shifts.append((x,y))
    values=pack(remaining,shifts,size==39 and max(constants)==2)
    mid=dict(zip(M,values,strict=True))
    cube=(h|mid|low) if size==40 else (low|h|mid)
    output=[[list(map(int,p)),v] for p,v in cube.items()]
    check(a,output)
    return output

def render():
    rows={a:build(a) for a in range(26,67)}
    return '{\n'+',\n'.join(f'  "{a}": '+json.dumps(v,separators=(',',':')) for a,v in rows.items())+'\n}\n'

if __name__=='__main__':
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument('--output',type=Path,help='Write a separate copy of the table')
    args=cli.parse_args()
    generated=render()
    if generated!=(Path(__file__).resolve().parents[2]/'five.json').read_text():
        raise ValueError('Stored table differs from reconstruction')
    print('All 41 rows verified and reproduced exactly.')
    if args.output:
        args.output.write_text(generated)
