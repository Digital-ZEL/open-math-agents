# Arbitrary joins and dilations still give density zero

Fix the 133 positive six-cycle templates from cube-spur. Allow any positive joins and any odd dilations, at any depth. For a length q let T(q) be the number of distinct positive starts obtained. **T(q) = o(q)**, quantitatively

    T(q) ≪ q (log log q / log q)^(log₂ 5).

This limits the construction method. It says nothing about impossibility for general signed cubes. In particular at q = k² any success still gives minimum support 6q for the prescribed interval of 12q axis-parallel sums on side 2k. Negation gives its reflection. The results concern a separate problem from MO 162476.

We also give a sharp open interval missed at every depth. Its endpoints are both attainable for infinitely many square lengths. At side 2,000,000 the interval rules out precisely 57 integer starts **within this open interval** for the family, from 387096774166 through 387096774222.

## Ratio argument

For a start t ≥ 1 put x = 2t−1 and P = x/(x+24q). A seed at length r with start a contributes the factor

    f = h/(h+24r),    h = 2a−1 = cr+j.

Here c belongs to {0,…,6}, |j| ≤ 103 and 0 < h < 6r. Odd dilation scales both coordinates and leaves f unchanged. On joining, the denominator of one factor equals the next numerator after dilation. Therefore P is a product of d seed factors for any flattened decomposition of depth d. Each factor is below 1/5. Ratios.lean proves the cross-multiplied identity, using Depth and the earlier normalization theorem. The ordered list in the proof stores the last factor first, which does not change its product.

Each factor differs from c/(24+c) by at most 103/(24r) < 5/r. The closure of the factor set contains only the original terms and at most seven extra limits. Products of any fixed number therefore have countable compact closure. As the depth goes to infinity every product tends uniformly to zero. Thus even the closure of all attainable ratios is countable. This already gives gaps in every open interval, since a countable closed set cannot contain a real interval.

## A quantitative covering argument

Take D ≥ 1 and q ≥ 1090^(D·2^D). Put w_i = 1090^(D·2^(D−i)) for i from 0 to D. In particular w_0 ≤ q and w_i = w_(i+1)². Let N_i count intervals of length at most 1/q sufficient to cover all products of depths 0 through i. Begin with a single interval at 1. For each next depth i+1 set L = w_(i+1).

* If some length r is below L, there are at most 133L possible factors to remove. Multiplication by any one of them contracts each previous interval. The position does not matter because products commute.
* If every length is at least L, replace all factors by their limits. The error by telescoping is at most 5(i+1)/(5^i L) ≤ 5/L. At most 7^(i+1) centers occur. Each interval of length 10/L takes at most ceil(10q/L) intervals of length 1/q.

Keeping the earlier intervals too gives

    N_(i+1) L ≤ 134 N_i w_i + 12·7^(i+1) q.

Inductively N_i w_i ≤ 218^i q, so N_D ≤ q/5^D. As t ranges through distinct integers 1 through 3q, adjacent values of P differ by at least 48q/(30q)² = 4/(75q). Each covering interval holds at most 19 of them. Larger depths have P < 1/5^(D+1), hence 2t−1 < 24q/(5^(D+1)−1). Equivalently, using the earlier depthBound directly, t ≤ 12q/(5^(D+1)−1) ≤ 3q/5^D. Consequently

    T(q) ≤ 22q/5^D.

ThinCount.lean proves the recurrence implication under its stated initial, step and counting hypotheses. The interval argument supplying those hypotheses is written mathematics. For maximal D, log q < (D+1)2^(D+1) log 1090 and D = O(log log q). This gives the asserted rate. The threshold is theoretical. For instance D = 2 first applies at q = 1090^8.

## A sharp gap around 1/32

There is no family member with

    444888041 / 14236417313 < P < 444894151 / 14236612831.

Equivalently the same strict comparison for x/q has endpoints 444888041/574647053 and 444894151/574654945. Both fractions for P are inside (1/125,1/25), so only one or two factors need consideration. ProductGap.lean reduces the claim to those comparisons. The finite numerical premise is checked separately.

nearest.py searches around 1/32. Every nonzero limit c/(24+c) reduces to odd numerator and odd denominator, as does each seed factor. Hence neither a factor nor a product nor a nonzero limit product equals 1/32. For the two-factor search, if both lengths are at least R, replacing the factors by their limits changes the product by less than 2/R. For a smaller first factor, the second moves monotonically along each parity strand, so test the initial value, the limit and the two neighbors of the crossing.

sharp.py makes an independent exclusion check. With both lengths at least 2000, the seven intervals obtained from c±103/2000 suffice. Otherwise enumerate the 164467 distinct first factors at shorter lengths. Also use first factor 1 for the one-piece case. Substitute each of the 205 second-factor strands with length u+2m into the two strict inequalities. The resulting integer half-lines have empty intersection with m ≥ 0 in every case. This proof includes all joins and dilations by the ratio identity.

For both endpoints use the first seed ratio 611/3371. The second ratio is 728131/4223203 or 728141/4223261. Dilate the first by the numerator of the second, and the second by 3371. Their intermediate coordinates now agree. For the corresponding reduced fraction a/b for x/q this gives x = a and q = b. Every odd common multiple is attained. Conversely coprimality and odd x force precisely odd multiples. Both b are squarefree, respectively 574647053 and 5·114930989. Thus on squares the half-sides are exactly b times an odd positive integer. windows.py constructs and verifies the pieces without allocating a dense cube.

## Replay

Run with Python 3 and assertions enabled.

    python3 nearest.py 32
    python3 sharp.py
    python3 test_windows.py
    python3 windows.py 1000000 387096774166
    python3 windows.py 574647053 127826800837796587

The first two checks examine infinite arithmetic progressions via their exact linear comparisons. The last two demonstrate a family miss and a certified endpoint. A null result outside this interval and its edges makes no prediction.
