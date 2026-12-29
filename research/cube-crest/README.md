# Forty-nine consecutive optimal starts on every even side from six

For n = 2k, k ≥ 3, require that the 3n² axis-parallel sums of a signed integer cube be a permutation of a through a+3n²−1. Set t = max(a,1−3n²−a). If

    3k²−48 ≤ t ≤ 3k²

then the minimum support is **6k²**. In particular the three starts 1980, 1981, 1982 on side 52 each need exactly 4056 nonzero cells. This prescribed-interval result is separate from MO 162476.

Complete49 extends Complete46. High46, High47 and High48 supply affine covers at cycle count q starting at 3q minus the indicated offset. They have 22, 23 and 23 fixed cycles respectively, with a variable remainder. For k ≥ 5 take q = k² ≥ 25 and width one. For k = 3,4 the middle theorem supplies the extra cases. The earlier counting lower bound and assembly theorems give optimality. Negating all entries reflects the start to 1−3n²−a. Segment49 records the intermediate proof before the unrestricted offset 47 was found.

## Exact membership above 2d+1

For offset d ≥ 0 put m = 2d+1. For q > m and g = gcd(q,m), the 131 templates with positive joins and odd dilations give start 3q−d exactly when

    m ≤ 97g   or   q−m is one of g, 2g, 4g.

A miss leaves other constructions open. NearTop proves this equivalence with 97 replaced by 2D+1 under a seed cap and an explicit seed condition. Here is the argument for applying it with D = 48, using the metadata checks in test_near.py.

Every seed start is at most 3r at length r. For 2 ≤ r ≤ 250 the test enumerates the starts and checks every b ≥ 0 with 2b+1 < r. For larger r the slope-three seeds give exactly b = 0 through 48. Slopes at most two have doubled start at most 4r+18, below 6r−2b. For slope 5/2 the offset is floor(r/2)−c. The condition 2b+1 < r requires c ≥ 1. The table provides exactly c = 1 on even lengths and c = 1,2 on odd lengths among such choices. These yield r−(2b+1) equal to 1, 2 or 4 respectively. Thus the stated seed condition holds.

The earlier single-piece lemma reduces the tree to a dilated seed. Its odd width w divides both q and m, with r = q/w and 2b+1 = m/w. In the exceptional cases the latter odd number is coprime to r because the difference divides four, forcing w = g. Otherwise m ≤ 97w ≤ 97g. Conversely choose w = g in either case. The seed condition supplies the required piece. In fact the gcd inequality alone suffices for 99q > 103m, giving period m. If the inequality fails, m/g is odd and at least 99. Thus any extra success requires q ≤ m+4g ≤ 103m/99. Equality is attained at m = 99 and q = 103. More precisely, for m ≥ 99 let h be the smallest divisor of m above 97. Then the last extra success is exactly q = m+4m/h. The upper bound follows from g ≤ m/h and this length has gcd m/h because h is odd. This last observation is a written consequence of the theorem. At d = 50, q = 105 succeeds but q = 206 fails despite the same residue. For k = 26 the family misses d = 49 and 50. Whether the optimal run extends further for every k remains open here.

## Reproduction

The expanded catalog has 781,474 signed inputs on even sides 6 through 320. The two recurrences agreed at all cycle counts 1 through 25,600. The direct C++ checker regenerated all 2,788,158,408 line sums of the 16,170 signed entries added relative to cube-runs46. Prior entries retain their previous certificates.

With Python assertions enabled run in a scratch copy alongside cube-runs46

    python3 test_near.py
    python3 near.py 26 47
    python3 near.py 26 50
    python3 trees.py 52 1981 > cells.json
    g++ -O3 -std=c++17 check.cpp -o check
    cp starts.json original.json
    python3 export.py | ./check
    cmp original.json starts.json

The first lookup returns a certificate and the second returns null. Coordinates are zero-based. The test compared 32,607 cases with independent endpoint search, checked 20,576 positive certificates and tested 7,644 boundary starts. It also rejects damaged data.

Build the [parent research tree](https://github.com/Digital-ZEL/open-math-agents/tree/c54cefe81bd76cb1bc13aa00e755f9a8f879c637/research) through cube-runs46 with Lean and Mathlib 4.33.1. Then run

    export LEAN_PATH="$PWD:$PWD/../cube-runs46:$PWD/../cube-period:$PWD/../cube-catalog:$PWD/../cube-powers:$PWD/../cube-rectangles:$PWD/../cube-blocks:$PWD/../cube-sparse:$PWD/../cube-tails:$PWD/../cube-endpoint:$PWD/../cube-wider:$PWD/../cube-trees:$PWD/../cube-frontier:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for m in High46 High47 High48 Segment49 Complete49 NearTop
    do
        lean -DautoImplicit=false -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done
