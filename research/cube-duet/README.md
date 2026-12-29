# A two-piece test and an exact rule for rational lines

Use the 136 positive templates of cube-crown with arbitrary joins and odd dilations. For an even side 2k ≥ 6 set q = k². For a prescribed interval of 12q signed cube sums, put t equal to the larger of the start and its reflection. Let x = 2t−1. We study

    6/31 < x/q < 1.

Every success attains the minimum support 6q by the parent construction and incidence lower bound. A negative decision concerns only this family. The fixed 0–11 problem MO 162476 is separate.

## A complete example

For x/q = 37/41, write q = 41s, x = 37s with s odd. Membership is equivalent to s being divisible by at least one of the **54 integers** in the odd_multipliers field of 37.json. No one of them divides another. They are squarefree and coprime to 41, so on squares the rule is that k must be odd and divisible by one of the listed half_side_moduli, exactly 41 times the corresponding integer.

For example k = 4141 works since 101 is on the list. Thus side 8282, start 7737459 has a certificate. The corresponding test at k = 4223 fails because 103 is absent. This does not rule out a different cube construction.

## Why two pieces suffice

Duet.lean uses the previous depth bound to prove that when 3q < 31t the whole family is equivalent to a single piece or two consecutive pieces. At depth three or greater, 125t ≤ 12q+t would contradict this inequality. The rest is a written proof with finite checks.

By the product identity in cube-vapor, P = x/(24q+x) is the product of seed factors h/(24r+h) where r is seed length and h is twice its start minus one. Odd dilation multiplies numerator and denominator by the same odd integer. Here 1/125 < P < 1/25. Each factor is below 1/5. Thus in a two-piece solution each factor exceeds 1/25 and h > r.

paired.py first solves the one-piece equations. For lengths r below L it indexes each possible seed by both h and 24r+h. A short first seed requires h to divide x. A short last seed requires 24r+h to divide 24q+x. Either division fixes the width and leaves just one piece, checked by the exact single-piece equations. Every success also passes a symbolic label check.

For both lengths at least L, group seeds by slope c. Within each fixed shift and parity, h = cr+j. The factor is monotone between the first eligible value and c/(24+c). Multiplying the resulting enclosing intervals in pairs gives a finite union. If P is outside it, a failed search is conclusive. Also two long pieces require q ≥ 2L. Return null if neither exclusion applies, or outside the requested range. The default L = 1024 excludes long pairs on more than 86.1% of the continuous interval in t/q after removing the translation 1/(2q). This is an exact interval-length comparison, not a measured success rate. area.py maps the boxes back by 12P/(1−P).

## Every fixed rational line in this range

Let x/q = a/b in lowest terms, with a odd. All possibilities have x = as and q = bs for odd s. As L increases the boxes shrink to products of the seven limits. Unless P is exactly a limit product the doubling loop stops, though the required L may be large. The possible exceptional reduced fractions a/b with odd numerator in range are 3/8, 3/10, 15/32, 1/2 and 25/34 by direct enumeration of slope pairs. Each has a witness at s = 1. None of those denominators has even exponent of two, so none occurs at a square length.

For a single piece the primitive reduction from cube-prism gives a seed at the reduced pair. Its sole exception (1,5) is outside our range. Otherwise fix a short seed in one of the two positions. Write K for its index key and A for a or 24b+a respectively. Then K divides As exactly when s is a multiple of s₀ = K/gcd(K,A). The width at s₀ is A/gcd(K,A). The two coordinates of the remaining piece at any such multiple are those at s₀ scaled by the same odd integer. The primitive criterion implies that feasibility descends to s₀, except possibly when the remaining piece there has length one and label five. Such a last piece would start at 3 after a positive prefix and is impossible. As a first piece it means t = 3, already supplied by the single constant-start template at the total length. Testing s₀ therefore suffices. Dilation gives every odd multiple. Removing redundant multiples produces the exact finite divisibility rule.

For squares require the exponent of two in b to be even, and in k to be exactly half of it. For each s₀ the least modulus requiring bs₀ to divide k² rounds up half of each prime exponent of bs₀. Remove multiples of smaller moduli. This is the half-side test in rays.py.

## Independent check for 37/41

direct.py uses a different enumeration. At r ≥ 512 the cap |j| ≤ 107 forces a slope below six to give a factor below 5P, or two slopes of six to give a product above P. Thus one length is below 512. For each short factor h/(h+24r), solve for the other length n by substituting (cn+j)/((24+c)n+j) into the product equation. Check parity and threshold. For a second label y the least compatible widths in this order are y/g and (h+24r)/g with g = gcd(y,h+24r). Test both orders. This gives 608 distinct base multipliers from 23,389 short candidates and the same 54 minimal multipliers as the reduction algorithm.

Run with Python 3 and assertions enabled.

    python3 direct.py
    python3 test_duet.py
    python3 area.py
    python3 rays.py 37 41
    python3 paired.py 4141 7737459
    python3 paired.py 4223 8046927

The tests check all 54 stored decompositions, the first 250 odd multipliers by backward search, seven rational lines and all 8,056 in-range inputs through q = 200 against the full bit-set recurrence.
