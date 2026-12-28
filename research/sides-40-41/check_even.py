"""Audit the even cycle counts, adjacent bands and complete layouts."""
from pathlib import Path
import json
import bands
import even
from audit import lower, sums
from verify import require

ROOT = Path(__file__).resolve().parent


def audit():
    for h in (1,3,4,5):
        even.verify_tile(6+h,0,even.CORES[str(6+h)],[] if h==3 else [6])
    for c in [*range(18,1819,6),3006,6000,60006]:
        for r in range(3):
            even.checked_labels(c,r)
    print("Four core tiles and 912 labeling cases passed.",flush=True)
    for n in list(range(18,361))+[10**35+x for x in range(6)]:
        N = 3*n*n
        low,high = even.parameters(n)
        j,first = bands.parameters(n)
        require(high+9==first+18*j, "lower transition")
        require(high==(N//2-18 if n%2==0 else first+18*j-9), "first even band")
        require(low in (6,18) and (high-low)%18==0, "capacity")
        for c in (low,high-18,high):
            t,s = even.band(n,c)
            require(lower(N,t-12)==lower(N,t)==s, "band")
            require(lower(N,t-13)==s-1 and lower(N,t+1)==s+1, "adjacent bands")
    layouts = 0
    for n in range(18,55):
        N = 3*n*n
        low,high = even.parameters(n)
        j,first = bands.parameters(n)
        covered = set()
        for c in range(low,high+1,18):
            even.layout(n,c)
            layouts += 1
            covered.add(even.band(n,c)[1])
        old = {bands.band(n,i)[1] for i in range(j+1)}
        require(not old & covered and old | covered == set(range(min(old),(5*N+8)//9)), "bands")
        if n%2==0:
            require(min(old)==N//2+1, "initial odd band")
    print(f"Checked all incidences of {layouts} even-cycle layouts on sides 18 through 54.",flush=True)
    cases = set()
    for n in [*range(18,31),40,41,42,96,108,111]:
        low,high = even.parameters(n)
        for c in (low,low+18,low+36,high,high-18,high-36):
            cases.add((n,c))
    total = count = 0
    for n,c in sorted(cases):
        N = 3*n*n
        end,s = even.band(n,c)
        for t in range(end-12,end+1):
            for a in (t,1-N-t):
                info,cells = even.build(n,a)
                row = [[(x*n+y)*n+z,v] for (x,y,z),v in cells]
                require(sums(n,row)==list(range(a,a+N)) and len(row)==s, "sparse check")
                count += 1
                total += N
                if n==108 and a in (8763,8775):
                    require(cells==json.loads((ROOT/f"Cube-{n}-{a}.json").read_text()),"sample")
    print(f"Checked {len(cases)} full bands, {count} signed arrays, {total} sums per method.")


if __name__ == "__main__":
    audit()
