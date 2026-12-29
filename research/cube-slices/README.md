# How many signed-cube starts lie near the top?

Fix half-side k ≥ 3, write q = k², and consider the 132 templates in cube-rise with positive joins and odd dilations. Let N(k) count offsets d ≥ 0 with **2d+1 < q** for which this family supplies the start 3q−d. Every such start gives an optimal signed integer cube on side 2k with support 6q and consecutive axis-parallel sums. Negation adds its reflected start. We count positive starts once and exclude the reflection from N. General cubes could cover additional starts. This is separate from MO 162476.

The new results are an exact count, sharp bounds for both parities, mean and maximal orders, and two independent ways to count across many sides. In the finite range 3 ≤ k ≤ 10,000,000 the sum is **12,825,076,060**. The largest N(k) is **59,143**, first attained at k = 8,580,495. record.py reconstructs a checked one-piece label pattern for every one of those offsets. It avoids materializing a cube with 441,749,366,670,150 occupied cells.

## Partition and sharp bounds

By the parent NearTop result with D = 49, membership occurs exactly when m = 2d+1 satisfies m ≤ 99g or q−m belongs to {g,2g,4g}, where g = gcd(m,q). The template hypotheses were checked in cube-rise. Put h = m/g and r = q/g. For each odd proper divisor g of q list

* odd h ≤ 99 with h < r and gcd(h,r) = 1,
* h = r−j > 99, with j = 1 for even r, or j = 2,4 for odd r.

The second group is automatically coprime to r. Each pair produces d = (gh−1)/2 and g is recovered by taking the gcd. Slice.lean proves this partition under the seed hypotheses, including uniqueness. SliceBound.lean injects the offsets into the proper widths times a set of at most D+2+(q mod 2) slots.

Write T for the number of odd divisors of k². Each proper width admits at least h = 1. Hence

    T − (k mod 2) ≤ N(k) ≤ (51 + (k mod 2)) (T − (k mod 2)).

Both upper constants are attained. For odd k, equality requires and suffices that every prime dividing k exceeds 103. In fact every odd divisor r > 1 occurs. If a prime is at most 103, taking r equal to that prime loses at least the r−4 slot. Otherwise every r is large enough and all fifty small h are coprime to it. For even k, equality requires and suffices that 16 divides k and all its odd prime divisors exceed 99. Here the smallest possible r equals the square of the two-part of k, which must exceed 100 for the r−1 slot. At r = q, an odd prime divisor at most 99 would rule out one small h. The same two conditions guarantee all 51 slots at every r. These sharpness deductions are written proofs.

## A formula with bounded corrections

Let F_h(k) count divisors of k² coprime to 2h. Before imposing h < r, the small h contribution is F_h(k), because each odd prime dividing h must occur in g with its full exponent in q. Other odd primes may have any exponent. Allowing g=q temporarily, the uncorrected sum is

    U(k) = sum over odd h ≤ 99 of F_h(k) + (1 + [k odd]) F_1(k).

Subtract corrections for r ≤ 103 such that r divides q and q/r is odd. For each such r, remove every odd h in [r,99] coprime to r. Also remove the r−j slots listed above whenever r−j ≤ 99. This includes the entire r=1 contribution when k is odd. The resulting value is exactly N(k). The correction is bounded independently of k. For summation, write b as the product of the prime powers of r with exponents halved and rounded up. If the exponent of two in r is odd there is no correction for that r. Otherwise the eligible k are exactly b times an odd integer.

counts.py also accepts a bounded trial limit of at least 103. A residual block with unknown factorization is treated as a single factor of exponent one. Choosing exponents zero, one and two on the whole block gives a subset of widths. Its factors exceed 103 so the small corrections remain unchanged. The flag distinguishes a certified lower bound from a complete count.

## Mean order

With natural logarithms,

    sum over 3 ≤ k ≤ X of N(k) = C X (log X)² + O(X log X),
    C = 10502015097307 / (287552532960 π²) ≈ 3.700459840626286.

For Re(s)>1, the series of F_h equals ζ(s)³ times a factor B_h(s). With x = p^(−s), the unrestricted local series is (1+x)/(1−x)² and the restricted one for p dividing 2h is 1/(1−x). Thus the Euler factors of B_h are 1−x² outside 2h and (1−x)² on its prime divisors. The coefficients b of B_h are absolutely summable with weight n^(−σ) for every σ>1/2.

The ordered triple count through Y is Y(log Y)²/2 + O(Y log(2Y)). Indeed sum the pair estimate Z log Z + O(Z) at Z = Y/i for i ≤ Y, using integral comparison for the decreasing function log(Y/u)/u. Convolution with b now gives the same leading term multiplied by B_h(1). Replacing log(X/n) by log X costs O(X log X) by absolute convergence of the first two logarithmic moments at 1. Extending the coefficient sum to infinity costs O(X^(3/4) log² X) by convergence at 3/4.

Using ζ(2) = π²/6 gives B_h(1)/2 = (1/π²) times the product of (p−1)/(p+1) over primes dividing h. The extra F_1 on odd k contributes half its ordinary leading coefficient since F_1(2k) = F_1(k). Thus add 3/2 to the sum of those products over odd h ≤ 99 and divide by π². The bounded corrections contribute O(X). average.py evaluates the rational numerator and performs exact finite convolution. direct.cpp instead enumerates the remaining lengths and counts allowed residues with bit masks.

## Maximal order

    log max_{3 ≤ k ≤ X} N(k) ~ (log 3) log X / log log X.

For the upper bound take y = log X / (log log X)³. Each prime at most y contributes at most O(log log X) to log T, so their total is negligible even counting all integers up to y. Above y use 2e+1 ≤ 3^e and sum the exponents, which total at most log X/log y. Apply the 52T bound. For the lower bound fix 0 < ε < 1 and multiply all primes in (103,(1−ε)log X]. By the prime number theorem this odd k is at most X for large X and has (1−ε+o(1)) log X/log log X prime factors. Thus T is three raised to this count and N = 52(T−1). Let ε tend to zero. The asymptotic arguments are written proofs. The upper bound concerns the specified family and interval only.

## Reproduction

Use a scratch copy beside cube-rise, with assertions enabled.

    export PYTHONPATH="$PWD/../cube-rise"
    python3 test_counts.py
    python3 test_average.py
    python3 counts.py 8580495
    python3 record.py
    python3 average.py 10000000
    g++ -std=c++17 -O3 direct.cpp -o direct
    ./direct 10000000

The last line prints the upper half-side, total, maximum and first maximizing half-side. The tests include 291578 individual comparisons to the flat recurrence, the two sharpness rules through 20000 and a separate aggregate through 100000. Checks at 100000 and 1000000 give 69911479 and 971205443 respectively.

Build the [parent tree](https://github.com/Digital-ZEL/open-math-agents/tree/832bd51ab28e5d07ef8c417a0e3d70f16b0dd634/research) through cube-rise with Lean and Mathlib 4.33.1. Then run

    export LEAN_PATH="$PWD:$PWD/../cube-rise:$PWD/../cube-crest:$PWD/../cube-runs46:$PWD/../cube-period:$PWD/../cube-catalog:$PWD/../cube-powers:$PWD/../cube-rectangles:$PWD/../cube-blocks:$PWD/../cube-sparse:$PWD/../cube-tails:$PWD/../cube-endpoint:$PWD/../cube-wider:$PWD/../cube-trees:$PWD/../cube-frontier:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for m in Slice SliceBound
    do
        lean -DautoImplicit=false -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done
