"""Verify all seed geometries and check both signs at selected endpoints."""
from side46 import construct, N
from lift import build, colors
from verify import require
from audit import sums


def audit():
    # The long cycle has the same positions for each of its 4745 rows.
    for t in [-3173,-1,1,*range(1570,1588)]:
        colors(construct(t))
    count = 0
    for d in (3,5):
        for t in (-3173,-1,1,1572,1573,1587):
            for a in (t,1-N-t):
                info,cells = build(a,d)
                n = 46*d
                start = d*d*a-d*d//2
                require(info==dict(side=n,start=start,minimum=3174*d*d), "expanded data")
                row = [[(x*n+y)*n+z,v] for (x,y,z),v in cells]
                require(sums(n,row)==list(range(start,start+3*n*n)), "expanded sums")
                count += 1
    print(f"Checked the common long cycle, fifteen six-cycle layouts and {count} signed expansions.")


if __name__=="__main__":
    audit()
