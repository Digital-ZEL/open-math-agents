# Consecutive line sums on side 44

**Minimum support for every prescribed start and three new formulas for even sides**

29 December 2026

Fill an n × n × n cube with integers. Its N = 3n² axis-parallel line sums must be exactly a, a+1, …, a+N−1. We prescribe a and minimize the number of nonzero cells, called the support. The [original existence question](https://mathoverflow.net/questions/162476/) allows a to vary.

> **On side 44 the sums 1,442 through 7,249 need exactly 2,904 nonzero cells.** Two constructions attain the minimum. One uses a single cycle of length 2,904. The other uses 484 cycles of length six.

## The complete answer on side 44

Negation preserves support and changes the first sum to 1−N−a. Write t = max(a, 1−N−a). On side 44, N = 5,808 and t ≥ −2,903. The minimum is

    max(2904, 3227 − max(0, ⌊(11626−2t)/27⌋)).

| Nonzero cells | All original starts a giving this minimum |
|---:|---|
| 2,904 | −7,259 through 1,452 |
| 2,905 | −7,273 through −7,260 or 1,453 through 1,466 |
| 2,906 | −7,286 through −7,274 or 1,467 through 1,479 |
| 3,227 | At most −11,607 or at least 5,800 |

Together with the [earlier tables](https://github.com/Digital-ZEL/open-math-agents/pull/8), this gives the exact answer for every integer a on sides 2 through 44. The problem for arbitrary side and start remains open.

## Thirteen consecutive starts on even sides

For every even n ≥ 6, the minimum is N/2 throughout **N/4−12 ≤ t ≤ N/4**. The three new formulas give the first three starts. The [previous ten](https://github.com/Digital-ZEL/open-math-agents/pull/7) give the rest. With the [upper constructions](https://github.com/Digital-ZEL/open-math-agents/pull/6), the counting bound is exact whenever n is even, n ≥ 18 and t ≥ N/4−12.

<!-- page -->
## Why fewer cells cannot work

Call a nonzero cell visible if it is alone on at least one line, and hidden otherwise. No cell can be alone on two lines, since those sums would be equal. If s is the support and v counts visible cells, exactly v lines have a single nonzero cell. At most one line is empty. Counting incidences yields

    3s ≥ 2(N−1) − v,     v ≤ s,     s ≥ ⌊N/2⌋.

This suffices for the new general construction. Here is the stronger bound needed to check the rest of side 44.

### When the smallest target is positive

Reflect first and assume t > 0. No line can be empty. Now v ≥ 2N−3s, hence s ≥ ⌈N/2⌉. Remove the singleton lines and every line through a hidden cell. At least

    N − v − 3(s−v) ≥ 5N−9s

lines remain. Write b for their actual count. When b > 0, select two occupied cells on each such line. Their values are positive because they are also singleton sums. Visible cells have distinct values, and each can be selected at most twice.

Thus the selected values sum to at least twice the sum of the smallest b targets. The sum is at most the sum of the largest b targets, since there are no negative entries on the remaining lines. Consequently

    2(bt + b(b−1)/2) ≤ b(t+N−1) − b(b−1)/2,
    2t + 3b ≤ 2N + 1.

For R = max(0, ⌊(2N+1−2t)/3⌋) we have b ≤ R, including when b = 0. The lower bound for positive t is therefore

    max(⌈N/2⌉, ⌈(5N−R)/9⌉).

### The first jump on side 44

With s = 2,904, at least 2,904 lines must remain. At t = 1,452 the upper bound R is 2,904. At t = 1,453 it is 2,903. Thus at least 2,905 cells are necessary at the latter start.

Here 5N = 9 × 3,227 − 3. Hence ⌈(5N−R)/9⌉ equals 3,227−⌊(R+3)/9⌋. Substituting R gives the expression on the first page after taking the maximum with 2,904. For t ≤ 0 that expression is 2,904, which already follows from the first count.

<!-- page -->
## Placing the six-cycles

Split each axis of side 2k into k consecutive pairs. For 0 ≤ i,j < k put a two-by-two-by-two block on the pairs indexed by i, j and (i+j) modulo k. Each choice of two pair indices determines the third. Every line intersects exactly one chosen block, in two positions.

Use the following local positions, in cyclic order.

    A = 100    B = 110    C = 010
    D = 011    E = 001    F = 101

Leave 000 and 111 empty. In each block six lines give individual entries and six give sums of cyclic neighbors. The table names a line by its varying coordinate and the other two bits in their original order.

| Direction | 00 | 01 | 10 | 11 |
|---|---|---|---|---|
| x | A | E+F | B+C | D |
| y | C | D+E | A+B | F |
| z | E | C+D | A+F | B |

The twelve lines thus use each vertex once as a singleton and twice in a pair.

### The labeling task

Take q rows of six integers, one per cycle. In the initial construction q = k². Later we build rows for any q ≥ 5 before expanding to a square. Set T = 3q−r, with 0 ≤ r ≤ 12. For a row v put T+v at its six positions. Relative to T the twelve sums from this row are

    v₀, …, v₅,   T+v₀+v₁, …, T+v₅+v₀.

It is enough to obtain each integer from 0 through 12q−1 once over all the rows. In particular, the singleton offsets may be interspersed with the pair offsets. This flexibility removes the need for extra cells to fill gaps.

### Two geometries for the same sums

At side 44 and start 1,442, take q = 484 and r = 10. Five fixed rows and 479 rows from one progression fill the 484 blocks. They occupy 6 × 484 = 2,904 cells. The file `Half-44-1442.json` gives this construction.

In `Cube-44-1442.json` the lines with two occupied cells instead form a connected cycle. Relabeling coordinates or permuting axes preserves the number of connected components, so these operations cannot turn one array into the other.

<!-- page -->
## The three new templates

Each code 100u+v denotes **um+v**, with 0 ≤ v < 100. For instance 529 means 5m+29. Take m = q−5 and use the group for the desired offset r. Read the first five rows once. From the row marked P take m rows by adding

    i(1, 1, −2, 1, 1, −2)    for 0 ≤ i < m.

At q = 5 use just the five fixed rows.

    r           A    B    C    D    E    F
    10          0  113    2  216  733  221
    10          1  734    4  528  215  736
    10          5  112  632  109  110  735
    10          3  217  107  841  106  219
    10        631  108  838  114  839  111
    10   P      6  529  416  115  423  421

    11          0  113    1  114    2  424
    11        843  109  841  110  111  112
    11        735    3  422  421  526    6
    11        733    7  423    4  732  216
    11        837    5  839  115  838  108
    11   P      8  528  416  425  116  415

    12          0  115    2  426    1  845
    12          3  427    4  114    5  736
    12        843  110  216    9  839  111
    12        738    6  737  219  732  217
    12        425    7  840  112    8  113
    12   P     10  529  419  116  428  416

For example, at r = 10 the first row is (0, m+13, 2, 2m+16, 7m+33, 2m+21). The first pair has offset T+m+13 = 4m+18 because T = 3m+5. All thirteen templates appear in ordinary arithmetic in `half.py`. The first ten still work at q = 4.

<!-- page -->
## Checking the templates by cancellation

Form a polynomial P in X by adding one monomial X^z for each relative line sum z. Multiplicities are coefficients. The desired identity is

    (1−X²) P = (1+X)(1−X^(12q)).

This can be checked for arbitrary m using only ordered pairs of integers. Store the exponent um+v as (u,v), and add pairs componentwise. For each fixed row form the twelve offsets as above. At each offset z add 1 to the coefficient of z and subtract 1 from that of z+2.

### The variable rows

The singleton offsets have steps 1,1,−2,1,1,−2. Their adjacent sums have steps 2,−1,−1,2,−1,−1. Reverse any decreasing progression by replacing its initial offset z by z+d(m−1) and its negative step d by −d. Now let b be its increasing starting offset.

| Step | Exponents receiving +1 | Exponents receiving −1 |
|---|---|---|
| 1 | b, b+1 | b+m, b+m+1 |
| 2 | b | b+2m |

Indeed, multiplying a geometric progression by 1−X² cancels all its interior terms as shown by these formulas. They also give zero contribution for m = 0.

### The remaining coefficients

In each of the three new templates, after cancellation the only nonzero coefficients are +1 at (0,0) and (0,1) and −1 at (12,60) and (12,61). The short checker `polynomial.py` performs the exact additions. Including the comparison terms, each new template has 82 distinct exponent pairs to check.

For example, the first two moving columns at r = 10 begin at 6 and 5m+29. Their pair offset starts at 8m+40 after adding T = 3m+5. Its step is two, so it contributes +1 at (8,40) and −1 at (10,40).

Substitute any m ≥ 0. Since q = m+5, cancellation of the nonzero polynomial 1−X² gives P = 1+X+…+X^(12q−1). Every offset occurs exactly once. This proves the labeling claim. The Lean proof separately rules out a missing integer in successive intervals.

<!-- page -->
## Multiplying the number of cycles

Suppose q rows cover all offsets from 0 to 12q−1 at start T. Take w = 2h+1 with h ≥ 0. We will produce wq rows at start S = wT−h.

Replace each row by w copies indexed by i = 0,…,w−1. Multiply each original label by w. Add i at positions A, C and E, and j = (i+h) modulo w at the other three positions.

### What happens to the offsets

A singleton offset x produces wx+i or wx+j. Either way its copies cover the interval from wx to wx+w−1.

Every adjacent pair includes one position of each kind. A previous pair offset z = T+x+y gives

    S + (wx+i) + (wy+j) = wz + i+j−h.

For i ≤ h, the term i+j−h is 2i. For i > h it is 2i−w. These are precisely the even and odd residues from 0 through w−1. Every old offset therefore supplies an entire interval of length w. These intervals are adjacent and disjoint.

When wq = k², place the resulting rows in the k² blocks on side 2k. There are 12k² sums and the support is 6k². This proves the stated theorem for odd multipliers.

### Finding applicable starts

Given a side 2k and reflected start t, put Δ = 3k²−t. Test the thirteen offsets r from 12 down to 0 for a positive integer w with

    2Δ+1 = w(2r+1),     w divides k²,     q = k²/w.

Require q ≥ 5, or q = 4 and r ≤ 9. The quotient w is automatically odd. This is a sufficient condition. Failing the test leaves the minimum undetermined by this construction.

### A nonsquare multiplier

At side 46, take k = 23, w = 23, q = 23 and r = 12. The seed start T is 57. Its expansion has 529 cycles at t = 23 × 57−11 = 1,300. The 3,174 occupied cells attain the lower bound. The archive includes `Cube-46-1300.json`.

<!-- page -->
## Verifying every start on side 44

The finite part has 8,703 reflected starts. Each row gives two distinct original starts because the reflection a ↦ −5,807−a has no integer fixed point.

| Reflected start t | Construction | Finite rows |
|---|---|---:|
| −2,903 to −1 and 1 to 1,442 | One long cycle | 4,345 |
| 0 | Separate array | 1 |
| 1,443 to 1,452 | Six-cycle formulas | 10 |
| 1,453 to 5,799 | Alternating bands | 4,347 |
| At least 5,800 | Affine tail | Infinite |

### The long cycle

The 2,904 positions in `cycle.json` have one singleton line each. The other lines are adjacent pairs, including the closing pair. A row in `labels.json.xz` gives the reflected start and the actual signed values in cycle order. For zero use `zero.json`. The exporter sorts the entries by coordinate.

For the search, choose 2,904 distinct nonzero targets summing to one third of the sum of all targets. This equality is necessary since each entry contributes to three lines. Permute labels by swaps and segment reversals to remove repeated or unwanted pair sums. Only the resulting arrays are needed for verification.

### The upper starts

The included generators `bands.py` and `even.py` give 161 periods of 27 starts, each with a band of fourteen followed by one of thirteen. The first band runs from 1,453 to 1,466. The last runs from 5,787 to 5,799. The two verifiers check each array directly.

### Why the tails continue forever

For t ≥ 5,800 assign each listed position in `tail.json` its value v+(t−5800)d. All 3,227 intercepts are positive, each slope d is zero or one, and each line has slope one. The line sums at 5,800 are precisely 5,800 through 11,607. Increasing t shifts them uniformly and keeps every occupied cell positive. Negation gives the other tail.

<!-- page -->
## Expanding a side-44 array

The preceding multiplier acts on the number of six-cycles. A second construction applies directly to a cube whose occupied positions form even cycles, including our single long cycle. Here the multiplier d acts on the side length.

Take any side-44 start a whose reflected start belongs to −2,903 through −1 or 1 through 1,452. There are 4,355 such reflected starts. Each occupied cell lies on one singleton and two pair lines. Color each cycle alternately with two colors.

For any odd d ≥ 3, let W = d² and h = (W−1)/2. The new side, start and exact minimum are

    44d,       Wa−h,       2904W.

### Placing the copies

Replace each occupied cell (x,y,z) of value b by W entries. For 0 ≤ u,v < d, set i = du+v and place an entry at

    (dx+u, dy+v, dz+((u+v) mod d)).

Use value Wb+i−h on one color and Wb+((i+h) mod W)−h on the other. No new value can vanish because |Wb| ≥ W while the correction has absolute value at most h.

### Checking all three directions

Any two small coordinates determine u and v uniquely. Thus every original line gives W new lines with a common index i across its occupied cells, running through 0,…,W−1. A singleton sum b gives Wb−h through Wb+h.

The two colors on a pair give total correction i+((i+h) mod W)−2h. Adding h to this correction gives 2i for i ≤ h and 2i−W otherwise. These values cover 0 through W−1 once. Consequently a pair sum b gives the same interval Wb−h through Wb+h.

These intervals concatenate without gaps. The support equals half the new line count, so the first counting argument proves optimality. For example, d = 3 and a = 1,442 give side 132, start 12,974 and minimum 26,136. The zero-start array is outside the stated construction.

<!-- page -->
## Reproducing the results

From this directory use Python 3.9 or later with the standard library. Coordinates are zero-based. Each sparse entry is `[[x,y,z],value]` and omitted cells are zero.

```sh
sha256sum -c SHA256SUMS
python3 -B side44.py 1442 --check Cube-44-1442.json
python3 -B side44.py 1442 --check Half-44-1442.json
python3 -B side44.py -7249 --cells > reflected.json
python3 -B half.py 46 1300
python3 -B lift.py 1442 3
python3 -B polynomial.py
python3 -B check_half.py
python3 -B check_lift.py
python3 -B check44.py --jobs 4
python3 -B check_lean.py
```

The dense and sparse checks each verify 101,094,048 sums across all 17,406 finite signed cases. The dense checker also rejects a wrong start and an altered cell in every case. Inverse ranges are checked for all 324 support sizes. A null endpoint means that the range is unbounded in that direction.

The family tests verify 6,523 base spectra, 5,050 odd expansions, 2,098 signed cubes and 24 expansions of side-44 arrays. The last command checks the stored Lean replay records and hashes. It does not run Lean.

### Fresh Lean replay

Use a scratch copy of `lean/`, Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` with its dependencies on LEAN_PATH. Run in Bash.

```bash
set -e
cd lean
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts HalfLabels HalfCube HalfScale HalfThirteen
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
```

The new module proves `NumberCube.Half.labelings13`, `minimum13` and `scaled_minimum13`. These include the even-side window and its odd cycle multipliers. The complete side-44 table uses the counting proof, finite certificates and affine tails. The expansion of the side length uses the separate written proof above.
