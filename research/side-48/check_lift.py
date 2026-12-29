"""Verify all seed geometries and check both signs at selected endpoints."""
from side48 import construct, N
from lift import build, colors
from verify import require
from audit import sums


def audit():
    # The long cycle has the same positions for each of its 5165 rows.
    for t in [-3455,-1,1,*range(1708,1729)]:
        colors(construct(t))
    count = 0
    for d in (3,5):
        for t in (-3455,-1,1,1710,1711,1728):
            for a in (t,1-N-t):
                info,cells = build(a,d)
                n = 48*d
                start = d*d*a-d*d//2
                require(info==dict(side=n,start=start,minimum=3456*d*d), "expanded data")
                row = [[(x*n+y)*n+z,v] for (x,y,z),v in cells]
                require(sums(n,row)==list(range(start,start+3*n*n)), "expanded sums")
                count += 1
    print(f"Checked the common long cycle, eighteen six-cycle layouts and {count} signed expansions.")


if __name__=="__main__":
    audit()
