"""Audit the row spectra, odd multipliers, signed cubes and adjacent starts."""
from pathlib import Path
import json
from half import build, labels, multiply, parameters
from audit import sums
from verify import require

ROOT = Path(__file__).resolve().parent


def spectrum(rows, t, q):
    codes = []
    for row in rows:
        require(len(row)==6, "row length")
        codes.extend(row)
        codes.extend(t+x+y for x,y in zip(row,row[1:]+row[:1]))
    require(sorted(codes)==list(range(12*q)), "missing or repeated line offset")


def audit():
    count = 0
    for q in [*range(4,504),1001,5003]:
        for r in range(10 if q==4 else 13):
            spectrum(labels(q,r),3*q-r,q)
            count += 1
    print(f"Verified {count} base spectra.",flush=True)
    expansions = 0
    for q in (4,5,6,7,23,44,49,101):
        for r in range(10 if q==4 else 13):
            for w in range(3,102,2):
                spectrum(multiply(q,r,w),w*(3*q-r)-w//2,q*w)
                expansions += 1
    print(f"Verified {expansions} odd expansions.",flush=True)
    cases = total = 0
    for n in [*range(4,55,2),60,64,90,108]:
        q = (n//2)**2
        starts = {w*(3*(q//w)-r)-w//2 for w in range(1,q//4+1,2) if q%w==0 for r in range(10 if q//w==4 else 13)}
        for t in range(1,3*q+2):
            try:
                b,r,w = parameters(n,t)
            except ValueError:
                require(t not in starts, "missed start")
            else:
                require(t in starts and w*b==q and t==w*(3*b-r)-w//2, "wrong multiplier")
        for t in sorted(starts):
            for a in (t,1-12*q-t):
                info,cells = build(n,a)
                require(info["minimum"] == len(cells) == 6*q, "support")
                row = [[(x*n+y)*n+z,v] for (x,y,z),v in cells]
                require(sums(n,row)==list(range(a,a+12*q)), "sparse sums")
                f = ROOT/f"Cube-{n}-{a}.json"
                if n == 44 and a == 1442:
                    f = ROOT/"Half-44-1442.json"
                if f.exists():
                    require(json.loads(f.read_text())==cells, "sample mismatch")
                cases += 1
                total += 12*q
    print(f"Verified {cases} signed cubes and {total} sums by each of two methods.")


if __name__ == "__main__":
    audit()
