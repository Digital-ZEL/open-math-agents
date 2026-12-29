# Finding signed cube constructions from the upper endpoint

For an integer cube of side n, each of the 3n² axis-parallel line sums must occur once in the interval starting at a. The support counts nonzero cells. This prescribed-interval family is separate from MO 162476.

## Two results

For every k ≥ 3, side n = 2k attains minimum support 6k² for every start from 3k²−30 through 3k² and the reflected starts 1−3n²−a. At most one line can be empty, and each occupied cell can be a singleton on at most one line. Counting incidences gives 3s ≥ 2(3n²−1)−s, so rounding proves the lower bound. High30 uses fourteen fixed rows and m = q−14 moving rows to cover q ≥ 14 cycles with start 3q−30, including odd dilations. Boundary31 uses q = k² for k ≥ 4, EvenMiddle at side six and Boundary30 for the earlier starts. Side 52 start 1998 realizes 1998 through 10109 with 4056 occupied cells.

Endpoint.lean proves a general equivalence for any seed predicate. Normalize a cover into an ordered sequence of independently dilated pieces using cube-trees. For q cycles starting at t, put E(q,t) = 24q+2t−1. This is twice the exclusive upper endpoint minus one. If the last piece is a seed of r cycles at a, dilated by an odd w, the prefix length is u = q−wr and

    E(q,t) = w E(r,a).

Conversely this equality forces the join condition t+12u = wa−(w−1)/2. It suffices to check the prefix at the original start, or stop if u = 0. Thus the last multiplier must divide E(q,t). For a template a = ceil(cr/2)+b, solve

    E(q,t)/w = (24+c)r + (cr mod 2) + 2b−1.

The bounds on b restrict r to a short interval. The Python search checks the parity and minimum length of each seed and memoizes the shorter prefixes. All seeds here have 1 ≤ a ≤ 3r. Each join therefore has 5u < q. Failure to find a cover in this family leaves the cube question open.

## Reproduce

Use Python 3.9+ with assertions enabled. The rows of a certificate list seed cycles, zero-based template index, zero-based offset index and odd multiplier. The compressed checker verifies the arithmetic progressions for the six vertices and six adjacent sums of each row. Subtracting the label multiplicities shifted by two cancels each progression except at its ends. Equality of these differences implies equality of the finite multiplicities. Dilation and adjacent joins then assemble the interval.

    python3 inverse.py 214 48
    python3 trees.py 214 48 > example.json
    python3 inverse.py 1000 43
    python3 trees.py 52 1998 > boundary.json
    python3 test.py
    python3 test_inverse.py

Side 214 start 48 uses 60, 262, 1310 and 9817 cycles for support 68694. Side 1000 start 43 uses five pieces for support 1500000. The second check is compressed. Full sparse output with a dense checker is limited to even sides 6 through 256. The harness uses the endpoint search on otherwise unresolved even sides 212 through 4096. Start 1997 at side 52 remains unresolved.

In a scratch copy run the finite comparison and reconstruction with C++17. The export regenerates starts.json. Use only trusted export data with the checker.

    python3 export.py > rows.txt
    c++ -std=c++17 -O3 check.cpp -o check
    ./check < rows.txt

Expect 243682 signed inputs and 17277134736 line sums over even sides 6 through 210 including previous cases. This finite check and the compressed checks are separate from the Lean proofs.

For Lean 4.33.1 use the pinned Mathlib environment. Build cube-wider and cube-trees and their dependencies per the READMEs in the [parent research tree](https://github.com/Digital-ZEL/open-math-agents/tree/1d026257d2645c9ade0d9bd3e05f2a12bd7e7046/research). Then run

    export LEAN_PATH="$PWD:$PWD/../cube-wider:$PWD/../cube-trees:$PWD/../cube-frontier:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for m in High30 Boundary31 Endpoint
    do
        lean -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done

The main theorems are NumberCube.Half.boundary31 and NumberCube.FlatCovers.lastSeed.
