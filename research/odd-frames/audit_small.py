"""Read all smaller certificates. Check both signs against the same coordinates."""
import argparse
from concurrent.futures import ProcessPoolExecutor
from common import check,construct,formula,require
from audit_frames import dense


def run(n):
    top = (n*n+3)//4
    base = [p for p,w in construct(n,1)]
    for t in range(1,top+1):
        for a in (t,1-3*n*n-t):
            cells = construct(n,a)
            require([p for p,w in cells]==base,"changed support")
            check(n,a,cells)
            dense(n,a,cells)
    return 2*top,6*n*n*top


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs",type=int,default=1)
    args = parser.parse_args()
    for n,t in ((3,1),(4,1),(5,0),(5,8),(43,464),(55,758),(57,2444),(59,872)):
        try:
            formula(n,t)
        except ValueError:
            continue
        raise ValueError("accepted outside domain")
    with ProcessPoolExecutor(args.jobs) as pool:
        rows = list(pool.map(run,range(5,57,2)))
    print("Verified",len(rows),"fixed supports,",sum(r[0] for r in rows),"signed arrays and",
          sum(r[1] for r in rows),"sums by each method.")
