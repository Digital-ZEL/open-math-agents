# Fifty optimal starts and the least eventual period

On side n = 2k with k ≥ 3 require the 3n² line sums of a signed integer cube to be the consecutive integers starting at a, in any order. Write t = max(a,1−3n²−a). The minimum number of nonzero cells is **6k²** whenever

    3k²−49 ≤ t ≤ 3k².

Complete50 combines Complete49 with High49. For the new offset and k ≥ 5 the seed uses 24 fixed six-cycles and k²−24 moving cycles. For k = 3,4 the middle theorem suffices. Negation reflects the interval. On side 52 the new start 1979 gives 4056 occupied cells with sums 1979 through 10090. This concerns prescribed intervals separate from MO 162476.

## Which half-sides work beyond the fifty starts?

The next results concern only the 132 templates here with positive joins and odd dilations. For fixed offset d ≥ 0 write m = 2d+1 and q = k². In the domain q > m put g = gcd(m,q). By NearTop from cube-crest with D = 49, membership at 3q−d is equivalent to

    m ≤ 99g   or   q−m ∈ {g,2g,4g}.

The parent seed proof still applies. The only new seed is capped at 3r and gives b = 49 at every length r ≥ 24, including all r > 99. test_near.py checks the short lengths and slope data. A miss gives no impossibility result for unrestricted cubes.

**Stable rule.** Take every divisor h of m with h ≤ 99. Write w = m/h and let u(w) have prime exponents obtained by halving those of w and rounding up. The inequality holds exactly when one of these w divides k², equivalently u(w) divides k. Indeed choose h = m/g in the forward direction and use w ≤ g in the reverse. Remove repeats and every modulus divisible by a smaller listed modulus. Call the resulting set A.

**Least period.** The least eventual period in k is exactly lcm(A). The union of multiples of elements of A on the integers has every common multiple as a period. Conversely let p be a positive period and a in A. Bézout writes gcd(a,p) as a multiple of a plus a multiple of p. Thus it is in the union, so some b in A divides gcd(a,p). Then b divides a, forcing b = a by minimality. Hence a divides p. UnionPeriod formalizes this integer argument. Any eventual period for the cube family is a period of this integer union, since one can translate any pair x,x+p by a sufficiently large multiple of lcm(A) to pass every exception. Inclusion-exclusion on A gives the natural density.

**Exact exceptions.** For each g dividing m with m/g > 99 and each j in {1,2,4}, retain k when m+jg is a perfect square k². These are exactly the extra half-sides. Indeed gcd(m,m+jg) = g because m/g is odd. The earliest onset of periodicity within q > m is one past the largest retained k, or floor(√m)+1 if none exist. No earlier onset can work because adding any eventual period to the last exception produces a stable miss. This argument and the reduction to the integer theorem are written proofs.

For d = 58, k = 11 is the unique exception. From 12 onward the rule is divisibility by 3 or 13, of least period 39 and density 5/13. At k = 50 the residue repeats but membership fails. At d = 60 the least period is 11 even though m = 121. At d = 50 the rule requires 101 dividing k for k ≥ 11. Extending the universal theorem to this offset remains open here.

## Verification

The expanded catalog has 784,516 signed inputs on even sides 6 through 320. The two recurrences agreed at all cycle counts 1 through 25,600. The direct C++ checker regenerated all 532,852,992 line sums of the 3,042 signed entries added relative to cube-crest. Prior entries retain their previous certificates.

Use Python 3 with assertions enabled in a scratch copy next to cube-crest.

    python3 least.py 58
    python3 test_least.py
    python3 test_near.py
    python3 trees.py 52 1979 > cells.json
    g++ -O3 -std=c++17 check.cpp -o check
    cp starts.json original.json
    python3 export.py | ./check
    cmp original.json starts.json

For d = 0 through 1000, test_least.py compares with complete residue words, checks densities, and compares 37901 half-side decisions through the possible exception range, finding 86 exceptional pairs. test_near.py compared 32607 decisions with independent endpoint search, verified 20711 positive certificates and tested 7800 boundary starts.

Build the [parent tree](https://github.com/Digital-ZEL/open-math-agents/tree/0d1c245adf619f9e58d15fd22bc61fb3f54b160c/research) through cube-crest with Lean and Mathlib 4.33.1. Then run

    export LEAN_PATH="$PWD:$PWD/../cube-crest:$PWD/../cube-runs46:$PWD/../cube-period:$PWD/../cube-catalog:$PWD/../cube-powers:$PWD/../cube-rectangles:$PWD/../cube-blocks:$PWD/../cube-sparse:$PWD/../cube-tails:$PWD/../cube-endpoint:$PWD/../cube-wider:$PWD/../cube-trees:$PWD/../cube-frontier:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for m in High49 Complete50 UnionPeriod
    do
        lean -DautoImplicit=false -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done
