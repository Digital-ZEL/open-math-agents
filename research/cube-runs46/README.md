# Forty-six consecutive optimal starts on all even sides from six

Let n = 2k with k ≥ 3. A signed integer cube must have the 3n² consecutive axis-parallel line sums beginning at a, each exactly once. Put t = max(a,1−3n²−a). If

    3k²−45 ≤ t ≤ 3k²

then the minimum number of nonzero cells is **6k²**. The earlier requirement that k be divisible by 445 or 1513 is removed. This concerns prescribed intervals, separate from MO 162476.

High42 and High44 give affine six-cycle covers at length q, starting at 3q−42 and 3q−44. They use 20 and 21 fixed cycles, respectively, and a moving family. Each proof checks an arbitrary remaining length, permits odd dilation and uses the earlier assembly and counting theorems. Segment46 records the intermediate result after filling offset 44. Complete46 combines both new offsets with Boundary42, High43 and High45. At k = 3 it invokes the middle theorem for the low end. At k = 4 the extra starts 3 through 6 follow from SmallStart. For k ≥ 5 the length k² is at least 25, enough for every seed. Negating all entries realizes the reflected interval. At side 52 the two new starts are 1986 and 1984, each with support 4056.

## A single gcd decides membership close to the top

For a fixed nonnegative offset d, let m = 2d+1 and q ≥ 22m. For the expanded family of 128 seed templates with positive joins and odd dilations, the start 3q−d occurs exactly when

    m ≤ 91 gcd(m,q).

To see this, use the earlier single-piece criterion and Period.lean. An admissible undilated seed at length r and offset b satisfies 2b+22 ≤ r in this reduction. At such lengths the slope-three offsets are exactly 0 through 45. The other slopes give doubled starts at most 5r+19, strictly below 6r−2b. Thus we need m = w(2b+1) with w dividing q and 0 ≤ b ≤ 45. Any admissible w is at most gcd(m,q). Conversely choose w equal to that gcd. The quotient is odd and at most 91, so it determines an admissible offset. DefectGcd.lean proves this equivalence under the cap and stabilization hypotheses. test_runs.py checks the template metadata used to instantiate them. Failure excludes only this construction family.

For example, beyond the threshold, offset 46 requires the half-side k to be divisible by 3 or 31, since m = 93. For 47 the corresponding divisors are 5 and 19. For 48, the prime 97 must divide k. These restrictions on the present family indicate where further templates could help.

## How long can a consecutive run be?

RunBound.lean proves two finite bounds. Let L(D) be the least common multiple of the odd integers up to 2D+1. If k ≥ 6 is a multiple of L(D), all offsets 0 through D attain minimum support, with their reflections. For offset d, use width 2d+1 on a top seed of length k²/(2d+1) ≥ k. In the opposite direction, at length q ≥ 22(2D+1), every odd m ≤ 2D+1 having no nontrivial admissible divisor must divide q if all those offsets occur in the family.

The following asymptotic consequence uses the classical prime number theorem in addition to the finite results. Define R(K) as the largest number of consecutive positive starts ending at 3k² supplied by these 128 templates, positive joins and odd dilations for any integer 3 ≤ k ≤ K. Then

    R(K) ~ (log K)/2

with natural logarithms. For the upper bound, truncate any run of length R at length s = min(R, floor(k²/44)). For s ≥ 1 every prime in (91, 2s−1] must divide k² and therefore k. The product of these distinct primes divides k. By the prime number theorem in the form θ(x) ~ x, we get 2s ≤ (1+o(1)) log k as s grows. The truncation cannot be active at arbitrarily large k since floor(k²/44) grows faster than log k. Bounded k contribute only a bounded run. This gives the desired upper bound for the maximum over k ≤ K.

For the lower bound, log L(D) = ψ(2D+1) − floor(log₂(2D+1)) log 2 ~ 2D by the prime number theorem for the second Chebyshev function. For any fixed 0 < ε < 1 take D = floor((1−ε) log K / 2) and k = L(D). For large enough K, k ≤ K and each top seed has length at least k. These are actual one-piece constructions from the template family. Letting ε tend to zero completes the argument. The asymptotic step is a written proof. The upper bound concerns consecutive starts at the top within this family. It does not bound the total number of starts or unrestricted cube constructions.

## Verification

The expanded catalog has 765,304 signed inputs on even sides 6 through 320. The two recurrences agreed at all cycle counts 1 through 25,600. The direct C++ checker regenerated all 5,276,148,936 line sums of the 30,938 signed entries added relative to cube-catalog. Prior entries retain their previous certificates. The table incorporates both new templates and all five supplements from the parent.

Use Python 3 with assertions enabled. In a scratch copy run

    python3 test_runs.py
    python3 trees.py 52 1986 > example.json
    python3 runs.py 100 44
    python3 runs.py 100 46
    g++ -O3 -std=c++17 check.cpp -o check
    cp starts.json original.json
    python3 export.py | ./check
    cmp original.json starts.json

The last commands use the adjacent cube-catalog folder from the parent tree. The two runs.py examples return a checked piece and null respectively. Piece tuples are seed length, template band index, offset index within the band and odd width. The dense generator uses zero-based coordinates. The test checks 6006 comparisons with independent endpoint search, 2290 reconstructed covers, 7176 upper starts and twelve damaged inputs.

Build the [parent research tree](https://github.com/Digital-ZEL/open-math-agents/tree/4955623aa7ca654873745b553b148c5d4251ecad/research) through cube-period using Lean and Mathlib 4.33.1. Then run

    export LEAN_PATH="$PWD:$PWD/../cube-period:$PWD/../cube-catalog:$PWD/../cube-powers:$PWD/../cube-rectangles:$PWD/../cube-blocks:$PWD/../cube-sparse:$PWD/../cube-tails:$PWD/../cube-endpoint:$PWD/../cube-wider:$PWD/../cube-trees:$PWD/../cube-frontier:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for m in High42 High44 Segment46 Complete46 RunBound DefectGcd
    do
        lean -DautoImplicit=false -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done
