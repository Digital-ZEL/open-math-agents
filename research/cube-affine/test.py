"""Run with --full to test every supported seed and odd multiplier through side 64."""
from formulas import TABLE, base, rows, candidates, construct
from verify import check, reject, require
import sys


def run(full):
    # Independently enumerate all parameter tuples, including overlaps.
    total = lines = 0
    distinct = set()
    hits = set()
    for band in TABLE:
        for b in range(band['lo'],band['hi']+1):
            for q in range(band['q'], 61):
                if band['parity'] not in (None, q%2):
                    continue
                out = []
                t = base(band,q)+b
                for v in rows(band,b,q):
                    out.extend(v)
                    out.extend(t+x+y for x,y in zip(v,v[1:]+v[:1]))
                require(sorted(out) == list(range(12*q)), "missing or repeated mark")
    for k in (range(2,33) if full else (3,4,6,9,12)):
        n = 2*k
        for w in range(1,k*k+1,2):
            if k*k%w:
                continue
            q = k*k//w
            for band in TABLE:
                if q < band['q'] or band['parity'] not in (None,q%2):
                    continue
                for b in range(band['lo'],band['hi']+1):
                    t = (base(band,q)+b)*w-(w-1)//2
                    if t < 1-6*k*k:
                        continue
                    choice = (band,b,q,w)
                    hits.add((band['name'],b))
                    for a in (t,1-12*k*k-t):
                        if band['half'] and b == 0 and band['parity'] == 1:
                            require((band,b,k*k,1) in candidates(n,a), "missed unscaled formula")
                        else:
                            require(choice in candidates(n,a), "missed formula")
                        cells = construct(n,a,choice)
                        require(check(n,a,cells)==6*k*k, "support mismatch")
                        reject(n,a+1,cells)
                        cells[-1][1] += 1
                        reject(n,a,cells)
                        total += 1
                        lines += 3*n*n
                        distinct.add((n,a))
        if full:
            print("side",n,"cumulative",total,lines,flush=True)
    require(len(hits)==sum(b['hi']-b['lo']+1 for b in TABLE),"untested formula")
    print(len(hits),'templates,',total,'signed arrays,',len(distinct),'distinct inputs,',
          lines,'line sums,',2*total,'rejections')


if __name__ == '__main__':
    run('--full' in sys.argv)
