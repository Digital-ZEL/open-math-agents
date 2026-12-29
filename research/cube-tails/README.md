# Explicit sufficient cutoffs for signed cubes

For each integer start from **1 through 4096**, every even side **4186 and larger** admits a signed integer cube of minimum support 3n²/2 whose 3n² line sums run exactly once through the requested interval. The bounds below are sufficient. A smaller side may also work. This research concerns prescribed intervals, separate from MO 162476.

| Fixed starts | Every even side from |
|---|---:|
| 1–50 | 28 |
| 1–100 | 132 |
| 1–256 | 222 |
| 1–512 | 640 |
| 1–1024 | 1212 |
| 1–2048 | 1632 |
| 1–4096 | 4186 |

Negation reflects a start a to 1−3n²−a. The previous SmallStart theorem handles 1 through 6. For every start t from 7 through 4096, limits.json stores a pair [A,K]. Every cycle count q ≥ A has a cover, and every square q = k² with k ≥ K has a cover. The square cutoff can improve on simply rounding up the square root of A. Both bounds apply only to this construction. The maximum K is 2093 at t = 4053.

## What was proved and checked

An occupied cell can be a singleton on at most one line and at most one line can be empty. Counting incidences gives 3s ≥ 2(3n²−1)−s, proving the lower bound after rounding on even sides. A cover of k² six-cycles realizes that bound by the parent construction.

Cutoff.lean proves the induction from a finite interval of covers. Set m = ceil(t/3). Suppose A ≥ 4 and every length from A through 5A+m−1 has a cover at t. For any larger length q, the shorter prefix p = floor((q−m)/5) is at least A. The earlier Growth.five lemma extends it to 5p+m+i with i = (q−m) mod 5. Strong induction gives every q ≥ A. The scaled statement also permits odd dilations.

The finite premises are computationally checked separately from Lean. The verifier checks 18,016,998,442 base lengths across 4090 starts. It also checks smaller squares for the stated K values. The symbolic Python check subtracts a shift by two from multiplicities of the affine rows. Each arithmetic progression of step one or two cancels except for its endpoints. Matching those endpoints as affine functions proves the interval identity for all nonnegative parameters in each template. The C++ verifier recomputes reachability in increasing order. It uses the five rule when a verified prefix is available. Otherwise it reconstructs a final piece by solving the endpoint equation from cube-endpoint and requiring a verified shorter prefix or a single piece. It checks every claimed length. The separate lookup table for small sides is not used in this verification.

High31.lean and Boundary32.lean prove a second result. For k ≥ 3, side 2k works at every start from 3k²−31 through 3k². The extra offset uses sixteen fixed six-cycles and q−16 moving cycles for q ≥ 16. EvenMiddle handles k = 3. Side 52 start 1997 has 4056 occupied cells with sums 1997 through 10108. Start 1996 was already covered by odd dilation. Start 1995 remains undecided here.

## Reproduce

Use Python 3.9+ with assertions enabled and a C++17 compiler. Run from the extracted directory. In particular, the executable named verify is separate from verify.py.

    c++ -O3 -std=c++17 verify.cpp -o verify
    python3 certify.py 7 100
    python3 certify.py
    python3 test_large.py
    python3 large.py 10000 99
    python3 trees.py 52 1997 > example.json
    python3 test.py
    python3 test_inverse.py

The full run takes longer than the small example. To split it, pass inclusive start bounds to certify.py. The checker takes its template metadata from the symbolically checked JSON. The large example gives a compressed certificate with support 150000000. Each piece lists seed cycles, template index, offset index and odd multiplier. Both indices start at zero. The generator reduces the requested length until a finite endpoint search suffices, then checks the actual seed rows and joins. Its failure outside the supported cutoffs is inconclusive.

The independent finite reconstruction uses a scratch copy since export regenerates starts.json. Only use trusted exports.

    python3 export.py > rows.txt
    c++ -O3 -std=c++17 check.cpp -o check
    ./check < rows.txt

Expect 245142 signed inputs including prior cases and 17385052536 line sums over even sides 6 through 210. These counts measure different objects from the base lengths above.

For Lean 4.33.1 use the pinned Mathlib environment. Build cube-endpoint and its dependencies per the READMEs in the [parent research tree](https://github.com/Digital-ZEL/open-math-agents/tree/d7ae782bd8877f8332460830ed5f670a240aeaf2/research). Then run

    export LEAN_PATH="$PWD:$PWD/../cube-endpoint:$PWD/../cube-wider:$PWD/../cube-trees:$PWD/../cube-frontier:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for m in High31 Boundary32 Cutoff
    do
        lean -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done

The two main theorems are NumberCube.Half.boundary32 and NumberCube.Half.Growth.cutoff.
