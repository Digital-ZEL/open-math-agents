# Uniform thresholds and direct growth by thirteen

For every integer start **1 through 10,000**, every even side **4,964 and larger** attains the minimum support **3n²/2** for a signed integer cube whose axis-parallel line sums realize the prescribed consecutive interval exactly once. The cutoffs are sufficient. A smaller side can also work. Negation carries a start a to 1−3n²−a. This is the prescribed-interval research problem, separate from the fixed target in MO 162476.

| Starts | Every even side from |
|---|---:|
| 1–50 | 20 |
| 1–100 | 62 |
| 1–256 | 210 |
| 1–512 | 414 |
| 1–1024 | 830 |
| 1–2048 | 1380 |
| 1–4096 | 2610 |
| 1–5000 | 2614 |
| 1–6000 | 4460 |
| 1–8192 | 4498 |
| 1–9000 | 4602 |
| 1–10000 | 4964 |

Each occupied cell can be the unique occupied cell on at most one line, since the line sums are distinct. At most one line is empty. Counting incidences gives 3s ≥ 2(3n²−1)−s for support s, which rounds up to the claimed lower bound on even sides. With n = 2k, the parent construction assembles k² labeled six-cycles to attain it.

## Three proof results

**Near the upper boundary.** Boundary35.lean proves every start from 3k²−34 through 3k² for k ≥ 3, including the reflections. High32, High33 and High34 use respectively 16, 16 and 17 fixed cycles and a moving family. The proof uses EvenMiddle for k = 3 and QuarterLow for the extra starts when k = 4. For instance, side 52 start 1995 has 4056 occupied cells and line sums 1995 through 10106.

**Uniform bound without any table.** Direct13.lean proves a separate, much larger bound for any positive start limit T. Write

    D = max(15, floor((15 ceil(T/3) + 26)/24))
    B = 5 · 13^(4D)
    H = 24 D · B^(4B)

For k ≥ 3 with 12k² ≥ H, every positive start through T and every reflection work. The symbolic expression avoids having to evaluate these very large numbers. QuarterMinusFour and QuarterNine extend the starts at length r ≥ 5 to every value from r−4 to r+9. Joining a cover of length p ≥ 4 at t to one of those covers at t+12p gives **all fourteen** lengths 13p+t−9 through 13p+t+4. The earlier five rule gives 5p+m through 5p+m+4 for m = ceil(t/3).

Here is how the proof uses the digits. For t ≥ 7 set X = 12q+t. The error in a five step relative to 5X is between 0 and 56. Taking the last thirteen choices in a thirteen step gives errors between −96 and 48. Start from max(6,m) through m+4. A window WLP ≤ X+14 and X < W(L+1)P+8 pulls back through every product P of fives and thirteens. Use W = 6 for m < 6 and W = 24 otherwise, choosing L = ceil((12 max(6,m)+t+3)/W). Then L ≤ D. Normalize the 4L+1 powers of 13 beginning at exponent zero by powers of five into [13^(4L),5·13^(4L)). Two fall into the same one of 4L equal bins. The resulting products a < b satisfy Lb ≤ (L+1)a. Replacing a factors one at a time by b factors spans a factor of five after 4a replacements, with overlapping windows. Multiplication by five then covers the entire tail. The proof adapts GrowthDensity and Eventual from cube-growth.

**Practical thresholds.** SparseTail.lean proves a finite criterion. At start t ≥ 7 flag lengths 0 through m−1. For every flagged p, and also every p < 4, inspect 5p+m+i for i = 0 through 4. Each such child may be flagged or certified by a final piece after a shorter unflagged prefix, possibly empty. Every other child follows from the five rule. Strong induction proves all unflagged lengths. If flags are below A and every flagged square k² has k < K, all q ≥ A and all k² with k ≥ K work. The numerical premises in limits.json are checked separately by computation. The prior SmallStart theorem handles starts 1 through 6.

## Numerical verification

The Python verifier checks 114 affine templates. Subtracting a two-step shift from each multiplicity cancels the interiors of the arithmetic progressions. The remaining endpoints must agree identically as affine functions of the moving parameter. The C++ verifier takes the resulting metadata, visits exceptional children in order and checks candidate final pieces using the endpoint equation. For an odd multiplier w, seed length r and start a, joining after u cycles requires q = u+wr and t+12u = wa−floor(w/2). Thus w divides 24q+2t−1. A successful join must have an allowed seed length, parity, slope and offset. The checker requires a previously certified prefix or the empty prefix. For m = 3, length three can be a usable prefix while still requiring its children to be checked individually. A flagged length means this search did not certify it.

The checker inspects 4,827,804,150 children across 9,994 starts. The largest half-side cutoff is 2482 at start 9922. Each row stores [A,K] with K rounded up to at least three. The finite cube export is an independent test of the construction for small sides. Its counts include parent results.

## Reproduction

Use Python 3.9 or newer with assertions enabled and a C++17 compiler. Run from the extracted directory.

    c++ -O3 -std=c++17 sparse.cpp -o sparse
    python3 certify.py 7 100
    python3 certify.py
    python3 test_large.py
    python3 test_products.py
    python3 test_inverse.py
    python3 test.py
    python3 large.py 4964 9922
    python3 products.py 6052 10001
    python3 trees.py 52 1995 > cube.json

The full computation can be split into disjoint inclusive ranges. The product generator also uses wider blocks when enough boundary templates are available. It applies thirteens first, then fives, and checks each reconstructed seed and join. Each compressed piece gives the seed length, template index, offset index and odd multiplier, with indices starting at zero. Failure of either sufficient test is inconclusive.

In a scratch copy, since export regenerates starts.json, run the following on trusted data.

    c++ -O3 -std=c++17 check.cpp -o check
    python3 export.py | ./check

Expect 266612 signed inputs and 18959102064 line sums on even sides 6 through 210. The two checks count different things. Neither count is a count of separate open problems.

For Lean 4.33.1, build cube-tails and its dependencies following the READMEs in the [parent research tree](https://github.com/Digital-ZEL/open-math-agents/tree/a01d3956ac5adfb1cc441e64fcbb4323c67fd8d4/research) in the pinned Mathlib environment. Then run

    export LEAN_PATH="$PWD:$PWD/../cube-tails:$PWD/../cube-endpoint:$PWD/../cube-wider:$PWD/../cube-trees:$PWD/../cube-frontier:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for f in High*.lean Quarter*.lean Extra*.lean SparseTail.lean Boundary35.lean Direct13.lean
    do
        m=${f%.lean}
        lean -o "$m.olean" "$f" && leanchecker "$m" || exit 1
    done

The three main statements are NumberCube.Half.boundary35, NumberCube.Half.Growth.Direct.uniform and NumberCube.Half.Growth.sparseSquare.
