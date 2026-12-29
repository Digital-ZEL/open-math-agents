# A gcd test for five sixths of the positive range

Let n = 2k, k ≥ 3 and q = k². We prescribe the 3n² consecutive axis-parallel sums of a signed integer cube starting at t. The cube-spur family consists of 133 templates, positive joins and odd dilations. For **q/2 < t ≤ 3q** there is an exact membership test for this whole family. Success gives the minimum support 6q by the parent assembly and incidence bound, also for the reflected start 1−12q−t. Failure concerns the family only. This is separate from MO 162476.

## The primitive pair

Set g = gcd(q,2t−1), r = q/g and h = (2t−1)/g. Test whether a template at length r admits start (h+1)/2, with one extra accepted pair **(1,5)**. No factoring or search over joins is needed. This works for all integral q ≥ 2 as a six-cycle cover statement.

Indeed Depth.single rules out a nonempty join above q/2. Odd dilation by w multiplies both coordinates (q,2t−1) by w. Thus every witness reduces to a seed at (rv,hv) for odd v = g/w. Conversely an ordinary reduced seed dilates by g. For the exceptional pair, q = g is odd and at least 3, and the slope-five template at length q has doubled start minus one equal to 5q. There is no seed at (1,5) itself.

Primitive.lean proves the equivalence assuming the cap, closure under odd reduction with that exception, and the slope-five case. The finite data checks are separate. Write a seed label as cr+j where j = 2b−1+(cr mod 2) for the stored slope c and shift b. Its parity class is unchanged by odd multiplication. A seed label at (rv,hv) forces v to divide j and h = cr+j/v. For each parity the list of shifts is closed under division by odd divisors. At r ≥ 24 all length thresholds hold. For smaller lengths, every nonzero j gives v ≤ 103, so the check is finite. For j = 0 the reduced label is cr independently of v. prism.check verifies these conditions and all symbolic seed labels. The cap follows from the short checks, c ≤ 6, |j| ≤ 103, and j < 0 for c = 6.

## How many starts?

For an odd divisor g of q take r = q/g. Count distinct labels h ≥ r coprime to r, including the special case. Each produces one start and the gcd recovers g, so different widths never collide. Write U(k) for this count over all widths and T for the number of odd divisors of k².

For r ≥ 120 the slopes are disjoint because the shift difference is strictly below 120 times the slope difference. Only c ≥ 1 remains, with j ≥ 0 when c = 1. Zero shifts cannot be primitive here. Coprimality reduces to gcd(j,r) = 1. There are 92 candidate shifts with multiplicity across slopes for even r, and 93 for odd r. At r < 120 replace this count by direct enumeration.

* Even k gives 10T ≤ U(k) ≤ 92T. Equality on the right holds exactly when 16 divides k and every odd prime divisor is 101 or at least 107.
* Odd k gives 18T−42 ≤ U(k) ≤ 93T−90. Equality on the right holds exactly when every prime divisor is at least 109.

For even k every admissible r carries the full power of two in q. None below 120 attains 92, so the smallest such r must be at least 120. The forbidden odd primes divide at least one shift at r = q. For odd k the length r = 1 contributes three, and the only other short lengths attaining 93 are 109 and 113. Every prime factor of k occurs as a length. These observations prove both equality criteria. The lower constants count shifts with absolute value a power of two. Even short lengths divisible by four supply at least ten. Odd lengths 1,3,5,7,9 have deficits 15,13,8,3,3 relative to eighteen. The leading lower constants cannot be raised. Take k with arbitrarily high equal exponents at every odd prime through 103, with a fixed factor 16 for the even case. For each remaining shift an odd prime factor has to occur to its full exponent in g, so only a vanishing fraction of widths survive.

For each nonzero shift j, before short corrections there are F_|j|(k) choices, counting divisors of k² coprime to 2j as in cube-slices. Splitting the summatory function by parity gives the leading mean coefficient

    (1/(2π²)) Σ product over odd primes p dividing j of (p−1)/(p+1),

summing both parity lists with multiplicities. Multiplying by two does not change F, and short corrections contribute only O(1) to the mean. Thus the mean through K is asymptotic to 6.779961957… (log K)². This deduction uses the written convolution argument in cube-slices.

## Reproduction

With Python 3 assertions enabled and a C++17 compiler, run from this directory.

    python3 prism.py 26 1977
    python3 prism.py 26 1978
    python3 test_bounds.py
    python3 test_prism.py 25600
    python3 seeds.py > bands
    g++ -O3 -std=c++17 divisors.cpp -o divisors
    ./divisors 10000000 < bands
    python3 aggregate.py 10000000
    python3 record.py

The first example yields a checked piece and the second yields null. Comparison against both leaf and joined bit sets covers 819,238,397 pairs with q from 2 through 25,600, including 7,459,370 hits. The divisor enumeration and convolution agree on **23,833,814,049** positive starts summed over 3 ≤ k ≤ 10,000,000. The maximum is **113,244**, first at k = 8,580,495. record.py verifies each label pattern there without allocating the enormous cube. The count includes the near-top cases from cube-spur. Do not add those again.
