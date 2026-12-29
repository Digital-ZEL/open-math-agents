"""List a proved subset of starts attaining half support. No optimality claim for the count."""
import json
import argparse
from middle import parameters
from verify import require


def intervals(n):
    require(type(n) is int and n>=4 and n%2==0,"use even side >= 4")
    q = (n//2)**2
    N = 12*q
    ranges = [[-N-5,6]]
    if n>=6:
        G,d = 1,0
        while 6*G<=q:
            r = q//G
            lo,hi = 3*r-(14 if d==0 else 11),3*r
            ranges.extend([[lo,hi],[1-N-hi,1-N-lo]])
            G,d = 5*G+1,d+1
        count = N+42+24*(d-1)
    else:
        count = N+12
    ranges.sort()
    require(all(a<=b for a,b in ranges) and
            all(a[1]<b[0] for a,b in zip(ranges,ranges[1:])), "intervals overlap")
    require(sum(b-a+1 for a,b in ranges)==count,"count")
    return dict(side=n,at_least=count,minimum=N//2,certified_ranges=ranges)


def audit():
    count = 0
    for n in range(4,1002,2):
        info = intervals(n)
        for a,b in info["certified_ranges"]:
            # The large central interval is proved by induction.
            for t in (range(a,b+1) if a>0 or b<0 else (a,-1,0,b)):
                require(parameters(n,t)["minimum"]==info["minimum"], "missed start")
                count += 1
    for n in (10**10,10**100,10**1000):
        intervals(n)
    print(f"Verified 499 even sides through 1000 with {count} generator lookups and three larger counts.")


if __name__=="__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("side",type=int,nargs="?")
    args = parser.parse_args()
    if args.side is None:
        audit()
    else:
        print(json.dumps(intervals(args.side)))
