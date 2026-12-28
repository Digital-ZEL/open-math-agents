"""Audit the 99 zero-slack seeds and reconstruct their factor-three examples."""
from lift import build, coloring
from verify import construct, minimum, require, table

for n, start, base, count in [(24,446,865,48),(25,503,940,51)]:
    N = 3*n*n
    hits = []
    for t,row in table(n):
        if t > 0 and 2*N+1-2*t == 3*(5*N-9*len(row)):
            hits.append((t,len(row)))
    require(hits == [(start+27*j,base+2*j) for j in range(count)],"seed list")
    for t,s in hits:
        require(minimum(n,t) == s and coloring(n,construct(n,t)) is not None,"seed")
        report,_ = build(n,t,3)
        require(report["minimum"] == 9*s and report["start"] == 9*t-4,"lift")
    print(f"Side {n} passed. {count} seeds and all their factor-three expansions verified.")
