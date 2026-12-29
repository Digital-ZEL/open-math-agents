# Eventual minimum support for every fixed integer start

An n by n by n array of integers must realize each of the 3n² consecutive integers starting at a exactly once among its axis-parallel line sums. Support counts nonzero cells.

For every fixed integer a there exists K(a) such that for every k ≥ K(a), side 2k has minimum support 6k². See NumberCube.Half.Growth.fixedInteger in FixedInteger.lean. The quantifier order matters. This gives no uniform cutoff for starts varying with the side. Separately, NumberCube.Half.boundary27 proves optimality for the 27 starts from 3k²−26 through 3k² and their reflections for every k ≥ 3. Negation sends a to 1−3n²−a.

## Proof outline

At most one line is empty and a cell cannot be the unique occupied cell of two lines with distinct sums. Counting incidences gives 3s ≥ 2(3n²−1)−s for support s. Rounding gives the required lower bound on even sides.

The construction uses covers on q six-cycles for intervals of length 12q. Joining a prefix of u cycles to another cover requires the second start to equal the first start plus 12u. For positive t set m = ceil(t/3). From a cover of length q ≥ 4 at t, Growth65 gives lengths

* 5q+m+i for 0 ≤ i < 5
* 65q+5t+m+d−40 for 0 ≤ d < 65.

The second rule combines factors 5 and 13 in either order so all residues occur. Eventual uses seeds m+3 and m+4. For t ≥ 7, set X = 64q+16m and L = 80m+256. Inverting the rules proves sufficiency of LP ≤ X+64 and X < (L+1)P+50 for P = 5^i 65^j with nonnegative exponents. GrowthDensity shows that eventually the narrower intervals [LP,(L+1)P) cover every integer. Pigeonholing powers of 65 scaled by powers of 5 gives two products u < v with Lv ≤ (L+1)u. Replacing u factors one at a time by v gives overlapping intervals spanning a factor of five after sufficiently many steps. Multiplying by powers of five continues the coverage. Take q = k². The small positive and nonpositive starts follow from SmallStart and EvenMiddle.

## Reproduction

Use Python 3.9+ with assertions enabled and a C++17 compiler. Run in a scratch copy since export regenerates starts.json.

    python3 trees.py 52 2002 > cube.json
    python3 window.py 214 73
    python3 test.py
    python3 test_window.py
    python3 export.py > rows.txt
    c++ -std=c++17 -O3 check.cpp -o check
    ./check < rows.txt

The first example gives 4056 cells with zero-based coordinates. The second returns lengths and starts (29,73), (141,421), (2114,2113), (9165,27481) for support 68694. The window test is sufficient only. Side 52 start 2001 remains undecided here.

The export compares the two cube-trees recurrences through 11025 cycles. Feed only trusted export data to the checker. Expect 232732 signed cases and 16467623616 line sums for even sides 6 through 210, including earlier cases. These finite checks are separate from the universal proof.

For Lean 4.33.1 use the pinned Mathlib environment from the [parent research tree](https://github.com/Digital-ZEL/open-math-agents/tree/3fb1db88c88fa5a389c9ab44bff904ac580a0b81/research). Run cube-affine/replay.sh and build cube-boundary25 and cube-chains per their READMEs. From this directory run

    export LEAN_PATH="$PWD:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for m in High26 Boundary27 GrowQuarterLow GrowQuarterHigh GrowBandP3AtN19 Growth65 GrowthDensity Eventual EvenCore EvenMiddle FixedInteger
    do
        lean -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done

This prescribed-interval research is separate from the fixed twelve-sum catalog question MO 162476.
