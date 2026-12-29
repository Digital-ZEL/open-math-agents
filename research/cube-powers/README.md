# A fifth-power logarithmic count for joins of signed cube covers

Let n = 2k, q = k². We count positive starts t for which a signed integer cube has all 3n² consecutive line sums starting at t and attains the minimum support 6q. A six-cycle cover of length r uses the six vertices and the six sums at adjacent vertices of each of r cycles. Appending a cover after u cycles requires its start to be t+12u.

**Within the undilated positive template family in this directory, the number of such starts obtainable by joining covers is Θ((log k)⁵) as k tends to infinity.** The lower bound applies to the actual cube problem. The upper bound only controls these joins. The templates are fixed here, and odd dilation is excluded from the upper bound. No claim about the optimal number of starts for general cubes follows from that upper bound.

A separate result extends the consecutive boundary to 42 starts, from 3q−41 through 3q, on every even side from six, together with their reflections. The new case on side 52 has first sum 1987 and support 4056.

## Lower bound

For nonnegative integers W,M,H,I,J, suppose

    6 · 18125^W · 45^M · 175^H · 13^I · 5^J ≤ k.

Then at least 2(W+1)(M+1)(H+1)(I+1)(J+1) distinct positive starts work. Negating doubles the count, since t maps to 1−12q−t. The Lean theorems quintuples and signedQuintuples prove these injections. Taking all five bounds equal to floor(log base (18125·45·175·13·5) of k/6) proves the claimed order as a lower bound. These exponents need not be equal in applications.

Write P for the product at any exponent tuple in this box. The prime 29 determines the first exponent, then 3 determines the next and 7 the third. The remaining powers of 13 and 5 are unique. As in cube-rectangles let

    H(P) = floor((12q−11P)/(5P−1)).

Distinct products give disjoint 27-integer intervals ending at H(P). Choose the largest multiple of 12 in each interval and the one immediately before it. Both are at least 54. We use six multiples of four when W=M=0 and all 27 starts when W=M=H=0. In a computation this choice is made separately for each product. Different bounds on the same product are never added. The stronger counts follow from triples in Cubic and rectangles in Windows.

### How a product gives a cover

The original window inequalities for remaining length r and product P are

    (5t+11)P ≤ 12r+t+14,     12r+t < (5t+148)P+8.

The key new steps produce consecutive digits, so the quotient and remainder determine the shorter length. The inequalities propagate to that shorter length, as proved in packetWindow, fourthWindow and fifthWindow. Windows handles the final powers of 5 and 13 including the empty product.

* **175.** For t divisible by four, a slope-two piece gives length 7r+t/2−2+i with 0 ≤ i ≤ 4. Two more pieces of slope three each give the step r ↦ 5r+ceil(t/3)+j with 0 ≤ j ≤ 13. The available digits 25i+5j+l include 0 through 174. The extra offset 41 is needed to guarantee all fourteen choices uniformly.
* **45.** For t = 12v work in the coordinate x = r+v. A slope 3/2 piece gives 9x+i−3 with 0 ≤ i ≤ 5. Following it by 5x+j gives 45x−15+d for d from 0 through 38. For 39 through 44, take 5x+3 first, then the step of nine. This exchange of order fills the last six digits.
* **18125.** In the same coordinate we can reach 5x+[0,13], 25x+[−8,78], 125x+[−40,403] and 625x+[−208,2028]. The negative digits at 25 use slope 1/2 pieces. A slope 5/2 piece takes y to z when 29y−5z has one of the ten values used in ratioStep. The rational ratio 29/5 contributes a new prime without requiring a division of the input.

Each row [L,U,j,w,z,h] in intervals.json first takes x to 5^j x+w, then to 29·5^(j−1)x+z with h = 29w−5z. Apply the remaining 5−j powers of five to obtain 18125x+[L,U]. The 28 intervals cover every digit from 0 through 18124. Fifth.lean proves each interval and their union directly. The file of intervals is for executable reconstruction only.

## Matching upper bound for the stated family

For t > 7 constant templates are unavailable. A positive-slope piece of length r starting at X = t+12u has X ≤ 3r in the family (the path condition enforces this), with c in {1,…,6} and |2X−cr| ≤ 82. Here c is twice the slope. The next endpoint is Y = X+12r, so Y ≥ 5X and

    |cY−(c+24)X| ≤ 24·82.

For a path of depth d let A/B be the product of the ratios (c+24)/c. The possible ratios are 25, 13, 9, 7, 29/5 and 5. Keep the denominator unreduced. Then A = 5^i·13^j·9^k'·7^l·29^m and B = 5^m with i ≤ 2d and j,k',l,m ≤ d. The exponent k' is unrelated to the half-side. Inducting on the displayed error inequality gives

    A(t−82) ≤ B(t+12q−82),     B(t+12q+82) ≤ A(t+82).

For a nonempty path A > B, so t lies within 82 of 12qB/(A−B). At most 165 integer starts per exponent vector are possible. If 12q+1 ≤ 5^D, then 5^d t ≤ 12q+t implies d ≤ D. Hence at most 165(2D+1)(D+1)^4 starts above seven occur. Add at most seven other positive starts. Taking the smallest such D proves the upper order. Ceiling.lean proves the explicit bound for any injective list of starts satisfying this path hypothesis. It does not require any file of templates. Connecting that hypothesis to this finite family and passing to asymptotic notation are separate arguments.

The lower constructions satisfy the hypothesis. Their slope-three pieces always start at or below three times their length. All added lower-slope pieces start at least 54 and have the displayed small affine offsets. For slope 5/2 the largest doubled offset used is 3 and the length exceeds 3. For slopes at most 2 the doubled offsets used are at most 18, and the start condition forces the length to be at least 23. Every piece obeys the error bound above. In contrast, dilating the length-20 start-19 high seed by three gives length 60 and start 56. Its original slope has doubled error −248. The ceiling theorem cannot be applied to arbitrary dilations by retaining that slope.

## Reproduction

Run with assertions enabled. No third-party Python packages are required.

    python3 test_powers.py
    python3 test_ceiling.py
    python3 powers.py 217500
    python3 powers.py 217500 1566000
    python3 trees.py 52 1987 > example.json

Expected results include 18695 digit checks, 4277 progression starts, four diagonal products, twelve invalid inputs, and 3631 path codes. Side 217500 has at least 1026 signed starts from these progressions alone. The reconstruction lists the length, zero-based band index, within-band index and dilation width (always one) for every piece. The difference checker in inverse.py verifies the label multiplicities without allocating the cube.

Build the [parent research tree](https://github.com/Digital-ZEL/open-math-agents/tree/5d871c6c6ea1bd1f05f35b1a2b8830e3457373ad/research) through cube-rectangles with Lean 4.33.1 and its Mathlib environment. From this directory run

    export LEAN_PATH="$PWD:$PWD/../cube-rectangles:$PWD/../cube-blocks:$PWD/../cube-sparse:$PWD/../cube-tails:$PWD/../cube-endpoint:$PWD/../cube-wider:$PWD/../cube-trees:$PWD/../cube-frontier:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for f in High41.lean Boundary42.lean Seed*.lean Seven*.lean Cubic.lean Nine*.lean Quartic.lean Low*.lean Ratio*.lean Fifth.lean Ceiling.lean
    do
        m=${f%.lean}
        lean -DautoImplicit=false -o "$m.olean" "$f" && leanchecker "$m" || exit 1
    done

The principal namespaces are NumberCube.Half.Growth.Direct and NumberCube.Undilated. This variable-interval research is separate from MO 162476.
