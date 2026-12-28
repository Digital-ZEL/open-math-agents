# Minimum support for signed integer cubes

**The half-support boundary on every even side, an odd expansion of the cycle count, and exact minima for side 42**

28 December 2026

Fill an n × n × n cube with integers. Require the N = 3n² axis-parallel lines to have distinct sums a, a+1, …, a+N−1. How few nonzero cells suffice? Here a is prescribed. The [original existence question](https://mathoverflow.net/questions/162476/) allows a to vary.

> **At side 42 the sums 1,323 through 6,614 require exactly 2,646 nonzero cells.** Increasing the start by one raises the minimum to 2,647.

Negation sends a to 1−N−a and preserves support. Write t = max(a, 1−N−a) for the reflected start.

## The general result

For every even n ≥ 4 the minimum is N/2 at **all ten starts N/4−9 ≤ t ≤ N/4**. The proof includes a direct placement of every label in the cube. Together with the [previous result](https://github.com/Digital-ZEL/open-math-agents/tree/530b504f6f5a8dcd946f82620ad9a0071e58bc9d/research/sides-40-41), the counting bound is now exact for every even n ≥ 18 and t ≥ N/4−9.

There are further starts below that range. Write n = 2k. Choose an odd positive integer w with k² = wq and q ≥ 4. For 0 ≤ r ≤ 9 the minimum is N/2 when

    t = w(3q−r) − (w−1)/2.

The multiplier acts on cycles, so w can be nonsquare.

| Side | q | w | r | Start t | Minimum |
|---|---:|---:|---:|---:|---:|
| 42 | 441 | 1 | 0 | 1,323 | 2,646 |
| 44 | 44 | 11 | 9 | 1,348 | 2,904 |
| 46 | 23 | 23 | 9 | 1,369 | 3,174 |

## Every start on side 42

For N = 5,292 the answer for any integer a is

    max(2646, 2940 − max(0, ⌊(10585−2t)/27⌋)).

In particular the minimum equals 2,646 exactly for **−6,614 ≤ a ≤ 1,323**. The general minimum over arbitrary side and start remains open.

<!-- page -->
## Why fewer cells cannot work

Call a nonzero cell visible if it is alone on at least one line, and hidden otherwise. No cell can be alone on two lines, since those sums would be equal. If s is the support and v counts visible cells, exactly v lines have a single nonzero cell. At most one line is empty. Counting incidences yields

    3s ≥ 2(N−1) − v,     v ≤ s,     s ≥ ⌊N/2⌋.

This suffices for the new general construction. Here is the stronger bound needed to check the rest of side 42.

### When the smallest target is positive

Reflect first and assume t > 0. No line can be empty. Now v ≥ 2N−3s, hence s ≥ ⌈N/2⌉. Remove the singleton lines and every line through a hidden cell. At least

    N − v − 3(s−v) ≥ 5N−9s

lines remain. Write b for their actual count. When b > 0, select two occupied cells on each such line. Their values are positive because they are also singleton sums. Visible cells have distinct values, and each can be selected at most twice.

Thus the selected values sum to at least twice the sum of the smallest b targets. The sum is at most the sum of the largest b targets, since there are no negative entries on the remaining lines. Consequently

    2(bt + b(b−1)/2) ≤ b(t+N−1) − b(b−1)/2,
    2t + 3b ≤ 2N + 1.

For R = max(0, ⌊(2N+1−2t)/3⌋) we have b ≤ R, including when b = 0. The lower bound for positive t is therefore

    max(⌈N/2⌉, ⌈(5N−R)/9⌉).

### The first jump on side 42

With 2,646 cells one needs b ≥ 2,646. At t = 1,323 the upper bound R is 2,646. At t = 1,324 it is 2,645, ruling out this support. The first fourteen-start construction from the preceding paper supplies 2,647 cells.

For this side 5N/9 = 2,940. Taking the two floors successively in the bound gives the single floor on the first page. The maximum with 2,646 gives that value throughout t ≤ 0 as well.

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

Take q rows of six integers, one per cycle. In the initial construction q = k². Later we build rows for any q ≥ 4 before expanding to a square. Set T = 3q−r, with 0 ≤ r ≤ 9. For a row v put T+v at its six positions. Relative to T the twelve sums from this row are

    v₀, …, v₅,   T+v₀+v₁, …, T+v₅+v₀.

It is enough to obtain each integer from 0 through 12q−1 once over all the rows. In particular, the singleton offsets may be interspersed with the pair offsets. This flexibility removes the need for extra cells to fill gaps.

For the side-42 example, q = 441, r = 0. There are four fixed rows and 437 rows from one arithmetic progression. The 441 blocks have at most 6 × 441 = 2,646 occupied cells. The lower bound forces equality.

<!-- page -->
## The ten templates

Each integer code 100u+v below denotes **um+v**, with 0 ≤ v < 100. For example, 522 means 5m+22. In a section with f fixed rows, let m = q−f. Read the fixed rows once. From the row marked B take m rows by adding i(1,1,−2,1,1,−2) for 0 ≤ i < m. When m = 0 use only the fixed rows.

    r     Six offsets                 r     Six offsets
    0    213 101 622 102 211 517    8    105 111 106   4 107 832
    0    410 106 416 105 412 521    8    728   1 418   0 727 213
    0    414 104 415 519 207 518    8    834 108 726 212 724 109
    0    727   0 520 209 103 208    8    729   2 419 416 110   3
    0  B   1 522 408 107 417 413    8  B   5 522 413 112 420 412

    1    206 507 204 713 203 712    2    205 102   0 510 407 509
    1    205 101 102 610 100 609    2    104 408   1 712 103 815
    1  B   0 509 405 103 407 406    2  B   2 511 404 105 409 405

    3      0 207 103 612 206 714    4      0 208   2 817   1 716
    3      1 104 815   2 511 205    4      3 104 207 105 715 206
    3  B   3 512 406 105 409 407    4  B   4 513 407 410 106 408

    5    103 722 104 108 105 826    6      0 109 105 826   3 722
    5      0 414   1 106   2 721    6    104 108   2 414   1 723
    5    107 413 515 209 210 720    6    106 107 721 211 210 720
    5  B   3 518 409 415 109 410    6  B   4 518 411 110 415 410

    7      0 109   2 416   1 827    9      0 112 107 831 109 835
    7    212   4 826   3 723 210    9      1 113   2 729 214 728
    7    107 108   5 414   6 825    9    106 111 726 110 108 833
    7  B   7 519 412 110 417 409    9      3 419   5 416   4 730
                                    9  B   6 523 414 420 114 413

The formulas are also written out in ordinary arithmetic in `half.py`. They depend only on q and r. The cycle order and the division of the axes into blocks are independent of the labels.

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

For instance the first two singleton columns at r = 0 start at 1 and 5m+22. The adjacent pair starts at 8m+35 after adding T = 3m+12. Its step is 2, so its coefficient changes are +1 at (8,35) and −1 at (10,35).

### The remaining coefficients

For every template the only nonzero coefficients are +1 at (0,0) and (0,1), and −1 at (12,12f) and (12,12f+1). The short program `polynomial.py` performs these exact additions. Including the four terms for the comparison, it encounters 70 different pairs for r = 0, 8, 9, then 46 for r = 1 through 4 and 58 for r = 5 through 7.

Substitute any m ≥ 0. Since q = m+f, cancellation of the nonzero polynomial 1−X² gives P = 1+X+…+X^(12q−1). Every offset occurs exactly once. The Lean proof establishes coverage separately, by ruling out a missing integer in successive intervals.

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

### Finding all applicable representations

Given a side 2k and reflected start t, put Δ = 3k²−t. The formula is equivalent to

    2Δ+1 = w(2r+1),     w divides k²,     k²/w ≥ 4.

It suffices to try r from 9 down to 0. An integer positive quotient w is automatically odd. A failed test leaves this method silent about that start.

### Example with a nonsquare multiplier

At side 46 put k = 23 and t = 1,369. Then Δ = 218 and 2Δ+1 = 437 = 23 × 19. Use w = 23, q = 23 and r = 9. Twenty-three initial cycles have start 60. Expanding gives 529 cycles at start 23 × 60−11 = 1,369. Their 3,174 entries realize the minimum.

<!-- page -->
## Verifying every start on side 42

The reflected start t ranges from −2,645 upwards. The construction splits it into five disjoint cases.

| Reflected start | Witness | Number of finite rows |
|---|---|---:|
| −2,645 to −1 and 1 to 1,313 | One long cycle | 3,958 |
| 0 | Separate array | 1 |
| 1,314 to 1,323 | Ten formulas | 10 |
| 1,324 to 5,279 | Alternating bands | 3,956 |
| 5,280 and above | Affine tail | Infinite |

### The long cycle

The 2,646 positions in `cycle.json` have one singleton line each. All other lines are adjacent pairs, including the closing pair. In `labels.json.xz` each row contains a reflected start and the corresponding cell values in cycle order. These are actual signed values. At zero use the separate witness in `zero.json`.

To search for labels, first choose 2,646 distinct nonzero targets with sum exactly one third of the total of all targets. The other targets must be pair sums. Permuting the labels by swaps and segment reversals can reduce the number of repeated or unwanted pair sums. Verification only needs the resulting arrays.

### The upper starts and tails

The [preceding construction](https://github.com/Digital-ZEL/open-math-agents/tree/530b504f6f5a8dcd946f82620ad9a0071e58bc9d/research/sides-40-41) supplies 147 bands of fourteen starts and 146 bands of thirteen starts. The first covers 1,324–1,337 and the last 5,266–5,279. The generators and tile data are included. Each generated array is checked directly.

For t ≥ 5,280 use entries v+(t−5280)d from the triples in `tail.json`. Each v is positive, d is zero or one, and every line has total slope one. The 5,292 distinct sums at 5,280 thus translate by the same amount. The support remains 2,940. Negating gives the other tail.

### Verification scope

There are 7,925 finite reflected starts, giving 15,850 signed arrays. The dense and sparse checks each evaluate 83,878,200 finite line sums. The dense check rejects one wrong start and one changed entry for every array. These finite checks complement the Lean theorems below.

<!-- page -->
## Reproducing the results

Use Python 3.9 or newer with the standard library, from this directory.

```sh
python3 -B side42.py 1323 --check Cube-42-1323.json
python3 -B side42.py -6614 --cells > reflected.json
python3 -B side42.py 1324
python3 -B half.py 44 1348 --cells > side44.json
python3 -B half.py 46 1369
python3 -B polynomial.py
python3 -B check_half.py
python3 -B check42.py --jobs 4
python3 -B check_lean.py
```

Coordinates are zero-based. Each sparse record has the form `[[x,y,z],value]`. Unlisted cells are zero. The side-42 command also returns all start ranges attaining the same minimum. An endpoint of `null` denotes an unbounded interval.

The formula tests check 5,020 base spectra and 4,000 odd expansions. They also generate 1,686 signed arrays with 14,393,640 line sums per verification method. The final command compares the sources, statements and saved replay records. It does not run Lean.

### Fresh Lean replay

Use a scratch copy of `lean/`, Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` with its dependencies on LEAN_PATH. Run in Bash.

```bash
set -e
cd lean
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts HalfLabels HalfCube HalfScale
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
lean --stdin <<'LEAN'
import HalfScale
#print axioms NumberCube.Half.labelings
#print axioms NumberCube.Half.minimum
#print axioms NumberCube.Half.scaled_minimum
LEAN
```

The three new theorems prove the ten labeling formulas, their realization and optimality on every even side from four, and the odd multiplication theorem. They include the geometry and the lower bound against all signed competitors. The remaining side-42 rows use computational certificates and the affine argument.
