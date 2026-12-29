# The upper range on every odd side

**Minimum support for prescribed consecutive line sums, with complete answers on sides 51 and 53**

29 December 2026

An n by n by n cube has N = 3n² axis-parallel lines. Fill its cells with arbitrary integers so the line sums are a, a+1, …, a+N−1 in some order. How many nonzero cells are necessary? Write μ(n,a) for the minimum. Negation exchanges a with 1−N−a, so set t = max(a,1−N−a).

> **Theorem.** For every odd n ≥ 51 put L = (N+29)/4, S = (N+3)/2 and K = ⌈5n²/3⌉. For every integer i ≥ 0 with t = L+i,
>
> **μ(n,a) = min(K, S + max(0, ⌊(2i−1)/27⌋)).**

This covers every start from L onward and every reflection. The first two steps have width fourteen. Subsequent widths alternate between thirteen and fourteen until the final value K. Previous constructions covered selected steps near L and all sufficiently large starts. We fill every intervening gap by changing the size of the blocks used between groups of coordinates.

### All starts on side 51

Here t = max(a,−7802−a). The answer is as follows.

| Reflected start t | Minimum |
|---|---:|
| −3,901 through 0 | 3,901 |
| 1 through 1,957 | 3,902 |
| 1,958 through 1,971 | 3,903 |
| 1,972 through 7,790 | 4,335 − ⌊(15,607−2t)/27⌋ |
| 7,791 and above | 4,335 |

For example, moving from 2,012 to 2,013 raises the minimum from 3,906 to 3,907. The two geometric constructions meet between 3,065 and 3,066. Their answers are 3,984 and 3,985. Page eight gives the complete table for side 53.

### Scope

The [source question](https://mathoverflow.net/questions/162476/) allows the interval to vary. We prescribe it and optimize support. The [catalog declaration](https://lefttosolve.com/p/mo-162476/agent.txt) fixes twelve sums. This note does not claim a solution to that declaration. For general odd sides above 53 we leave positive t below L outside the new theorem.

<!-- page -->
## Why the count is sharp from below

For t > 0 reflect first so all targets are positive. Suppose w cells are occupied. A visible cell is alone on a line. It cannot be alone on two lines because its value would repeat as a line sum. There are V singleton lines for V visible cells. All lines are nonempty, so

    3w ≥ 2N−V,       V ≤ w,       w ≥ ⌈N/2⌉.

Discard singleton lines and every line through a hidden occupied cell. The number B left satisfies B ≥ N−V−3(w−V) ≥ 5N−9w. Each survivor contains at least two visible cells. Their values are positive and distinct across cells because each is a singleton sum.

Choose two such cells on each survivor. Each visible cell can occur in at most two choices. The total of the selected values is at least twice the sum of the smallest B targets and at most the sum of the largest B targets. For B > 0 this gives 2t+3B ≤ 2N+1. Consequently

    5N−9w ≤ max(0, ⌊(2N+1−2t)/3⌋).

### The exceptional start L

At t = L, attaining w = (N+1)/2 forces equality throughout, with B = (N−9)/2 and V = B+3. All nonsingleton lines have two occupied cells. Two hidden cells occupy six distinct lines.

Each of the smallest B visible weights must occur twice in the selection. The remaining three visible cells therefore meet a hidden cell on both their nonsingleton lines, necessarily different hidden cells. But two cells sharing no line can have a common neighbor only if they differ in exactly two coordinates. Their only possible common neighbors are the two other corners of that rectangle. This rules out three. See also [the earlier exclusion](https://github.com/Digital-ZEL/open-math-agents/pull/19).

### Consequence

Substitute t = L+i in the count, with the extra cell at i = 0, and round up in w. This gives the lower bound on page one. The Lean theorem `NumberCube.oddStaircase` proves it for signed competitors, proves optimality given a matching finite witness and establishes the final constant range outright. The latter begins at N−12 if 3 divides n, and N−8 otherwise.

<!-- page -->
## Reducing the construction to a block count

Before the constant range write i = 27j+v. Use j = v = 0 at i = 0. Otherwise take j ≥ 0 and 1 ≤ v ≤ 27. Set b = 0 for v ≤ 13 and b = 1 for v ≥ 14. We seek support s and cycle count c given by

    s = S+2j+b,        c = 5N−9s = (N−27)/2−18j−9b.
    e = N−⌊3c/2⌋−t,    N−2c = 27+36j+18b.

For b = 0 we have 0 ≤ e ≤ 12, with e = 13 also possible at i = 0. For b = 1 we have 0 ≤ e ≤ 13. The positive values of c are multiples of six for b = 0, and of the form 6m+9 for b = 1.

### The required incidence pattern

Use cycles with c vertices in total. Each vertex has one singleton line. Its other lines join its two neighbors. Each remaining visible cell, called an anchor, has one singleton line and meets a hidden cell of each of two colors on its other lines. Every hidden cell meets three anchors. Thus there are (N−2c)/3 anchors and one third as many hidden cells of each color. The support is

    c + 5(N−2c)/9 = s.

The file `blocks.json` supplies 36 tiles. For every local tile, `verify_tiles` checks all three projections, all adjacencies and every singleton and hidden neighbor. A hole of size h means that the pairs of coordinates with both indices below h are omitted in each projection. No other pair is omitted.

### Where to change constructions

Write n = 6f+u with u = 1, 3 or 5. Put

    J = (u+2)f+⌊u/2⌋,       C = 18(3f(f−1)+f−1) + 6·[u ≠ 3].

Then (N−27)/2 = C+18J. In particular c = C−9b at j = J. The earlier Latin square construction applies for every j ≥ J before the tail. The next two pages construct all j < J. The theorem `OddUpper.oddJunction` checks the identity and the bounds J ≤ 7f+2 and C ≥ 3,000.

<!-- page -->
## Crossing the outer groups

Take r = ⌊(n−13)/12⌋, k = n−12r, M = 2r. Reserve k central symbols per axis, one distinguished. Split the other k−1 into g groups of six and h leftover symbols, so k−1 = 6g+h and h is 0, 2 or 4.

One exception is needed. For (k,b,j) = (13,1,1), decrease r by one and take k = 25. Recompute M,g,h. Since the first such n is 61 we still have r ≥ 3. In every case 2 ≤ g ≤ M−2, strictly below M−2 if h > 0.

### Inside the groups

Partition the 6M outer symbols into M groups of six with indices modulo M. Combine groups i and i+r for each 0 ≤ i < r. On the resulting twelve symbols and the distinguished symbol use the thirteen-symbol tile with a one-symbol hole. It supplies 42 six-cycles. The center covers every pair inside its own k symbols. The remaining outer pairs have differences other than 0 and r.

### Matching differences

For d = 0,…,M−1 put w = 2d if d < r, and w = 2d+1 otherwise, reduced modulo M. Retain triples of differences d,w,w−d with all three outside {0,r} modulo M. At most four d are lost. Exclude 0, r, M−1, and r/2 for even r or (3r−1)/2 for odd r. The retained w are distinct by parity. The third differences are d below r and d+1 above it, so are distinct too. The arithmetic is checked in `OddUpper.coarseDifferences`.

Choose M−2−g retained triples. For each use every translate (i,i+d,i+w). Each projection now lacks exactly g admissible differences. In each projection biject its missing differences with the g central groups in the omitted coordinate. For a matched difference x use all pairs (i,i+x) with that central group. This places every required pair of groups exactly once, including all outer and central group pairs.

If h > 0, extend the first chosen triple and all its translates by the same h symbols on every axis, using tiles with a hole of size h. Every outer group appears once in each coordinate of this set of translates. Hence the new pairs with the leftover symbols occur once and all pairs inside the center remain untouched.

<!-- page -->
## Obtaining every required loss

For a fixed b start with a center of type p = 0, complete outer clusters, and the densest available cycle tile in every crossing. A center of type p contains

    (3k²−27)/2−9b−18p cycle vertices and 9+6b+12p anchors.

It has one cycle of length 6ℓ+9b and otherwise six-cycles. When b = 0 we have 1 ≤ ℓ ≤ 130. When b = 1 we have 0 ≤ ℓ ≤ 148. The center of side 25 used in the exceptional case has a single cycle of length 897.

With no losses outside the center, all exterior lines are covered by cycles. Thus the initial count is (N−27)/2−9b. We must remove 18j cycle vertices. Each unit of loss replaces eighteen vertices by twelve anchors, four hidden cells of each color and a net increase of two occupied cells.

| Crossing tile | Cycle vertices | Loss in units |
|---|---:|---:|
| Six symbols, full | 54 | 0 |
| Six symbols, three cycles | 18 | 2 |
| Six symbols, empty of cycles | 0 | 3 |
| Six plus h, dense with hole | 54+18h | 0 |
| Six plus h, partial with hole | 36+18h | 1 |

### One unit

For j = 1 and h > 0 choose the partial tile on just one extended translate. When h = 0 use p = 1 in the center. The required centers are 13 for b = 0, 19 for either b and 25 for b = 1. The exceptional change on page four supplies this last possibility.

### All other losses

The number of ordinary boxes is Q = M(M−2+2g−[h > 0]) ≥ M(M+1). Except for the one-unit exception, f ≤ M+3. Thus j < J ≤ 7M+23 ≤ 2Q since M ≥ 6. Write j = 2x+3y by taking x in {0,1,2} congruent to −j modulo three. Then y ≥ 0 for j ≠ 1 and x+y ≤ Q. Use x three-cycle tiles and y empty tiles. This is the allocation proved in `OddUpper.boxAllocation`. It also works at j = 0.

<!-- page -->
## From the junction to the final value

For j ≥ J and s < K we have 0 < c ≤ C−9b. Use an idempotent Latin square of order f. At odd order take the midpoint modulo f. At even order first use the odd square of order f−1. Replace the transversal (i,i+1) by the new symbol and put each displaced value in the new column of its row and the new row of its column. Put the new symbol in the new corner. This preserves both Latin conditions and the diagonal.

### A second allocation

Use f groups of six and u shared symbols. Each Latin square entry chooses one group on each axis by row, column and symbol. On the diagonal add the u shared symbols. The first diagonal block includes their common pairs and carries 9b + 6·[u ≠ 3] cycle vertices. For b = 1 this includes a nine-cycle. Other diagonals omit all common pairs and contribute zero or eighteen vertices each. Each off-diagonal block contributes zero, eighteen or 54.

The remaining count in units of eighteen is an integer from 0 to 3f(f−1)+f−1. First use as many of the f−1 flexible diagonals as possible. For a remainder 3q+d with 0 ≤ d < 3, use q full blocks and d three-cycle blocks. This fits the f(f−1) off-diagonal places except when the remainder is 3f(f−1)−1. Then release one active diagonal and fill every off-diagonal block. This proves sufficiency through the final positive c.

These are the [earlier odd-cycle](https://github.com/Digital-ZEL/open-math-agents/pull/5) and [six-cycle](https://github.com/Digital-ZEL/open-math-agents/pull/6) constructions. The present packet includes the corresponding tiles and row formulas. On the constant tails use the affine construction in `tail`, or directly the Lean theorem `NumberCube.tail_minimum`.

### Room for the long cycle

In the new crossing range, c ≥ C+9 ≥ 3,009. For c = 6m this gives m ≥ 502. Even the longest required join of 130 rows fits within the first ⌊(m−5)/2⌋−2 rows. For c = 6m+9 there are at least 500 six-cycle rows, more than the 148 that may be joined to the nine-cycle.

<!-- page -->
## Labeling the cycles

Every vertex labeled x receives weight t+x. The singleton sums are [t,t+c). Write e = 3q+z with 0 ≤ z ≤ 2, and B = t+N−c−3q. Use half-open intervals below.

### The two row formulas

In the crossing range with c = 6m use the [two-run labeling](https://github.com/Digital-ZEL/open-math-agents/pull/23). Its adjacent label sums cover [3m+z−3,9m+z) with the triple beginning at (4+2z)m+z−3 removed. The verifier `polynomial.py` cancels the endpoint coefficients of the progressions after multiplication by 1−X². The first ℓ six-cycles are joined by the earlier four-edge exchange.

For c = 6m+9 use the [nine-cycle labeling](https://github.com/Digital-ZEL/open-math-agents/pull/21). At z = 0 the adjacent sums cover [3m+4,9m+13). For z = 1 or 2 they cover [3m+1+z,9m+13+z) except the triple starting at 5m+5 or 7m+9 respectively. Join the last ℓ six-cycles to the nine-cycle. Both join operations preserve every edge multiplicity.

### Assigning anchors

Adding 2t to these adjacent sums gives [B−3d,B+c) with d omitted triples, where d is zero or one. The missing targets consist of the middle interval [t+c,B−3d), the omitted triples and the last 3q targets. The middle length N−2c−3q−3d is nonnegative and divisible by three. Give the smallest value of each successive triple to one anchor. With hidden entries 1 and 2 each anchor realizes that triple.

On the Latin side with c even and at least eighteen, use `checked_six_labels` from the earlier six-cycle proof. The same description holds with one or two omitted triples. When c = 6 use the earlier six labels and the special triples in `small_frame`. The second hidden offset is then constant on each group of three anchors meeting that hidden cell. These cases are detailed in [the six-cycle proof](https://github.com/Digital-ZEL/open-math-agents/tree/d1f831dd5a9690f2c9e983a72d62b7baa5bfdf94/research/sides-40-41).

Every occupied entry is positive. Negating the entries proves the reflected cases. This completes the construction for all t ≥ L.

<!-- page -->
## Completing sides 51 and 53

For intervals containing zero use the [zero-interval theorem](https://github.com/Digital-ZEL/open-math-agents/pull/18) and the included `zero.py`. At most one line is empty, so the initial incidence count with N−1 in place of N gives w ≥ ⌊N/2⌋. Here that bound is 3,901.

For 1 ≤ t ≤ 1,957, the positive-interval count requires at least 3,902 cells. The file `paths51.json.xz` contains a common list of 3,902 coordinates and one weight vector for each t in increasing order. Each line of the decompressed file is a JSON array. Checking the projections gives all 7,803 target sums for every vector. The coordinates arose from a path on 3,898 vertices and four additional cells. Only the final arrays are used as evidence. The 58 vectors starting at 1,900 appeared in the earlier packet.

### The complete answer on side 53

Here N = 8,427 and t = max(a,−8426−a). The same counting and zero-interval arguments apply. The file `paths53.json.xz` uses a path on 4,210 vertices and four further cells. Direct verification gives the second row below. The upper-range theorem supplies the rest.

| Reflected start t | Minimum |
|---|---:|
| −4,213 through 0 | 4,213 |
| 1 through 2,113 | 4,214 |
| 2,114 through 2,127 | 4,215 |
| 2,128 through 8,418 | 4,682 − ⌊(16,864−2t)/27⌋ |
| 8,419 and above | 4,682 |

### Independent checks

The sparse checker adds each value to three counters. The dense checker fills a cube, sums independent slices and derives its lower bound from the surviving-line count. Each method checked every reflected start before the tails on sides 51 and 53, both orientations and three tail samples per side in both orientations. Each symmetric interval is tested twice.

The other checks include every crossing start and the next full step pair on odd sides 55 through 63, plus selected starts on ten larger sides. In all, each method verified **588,697,176 sums in 63,896 signed arrays**. Twelve invalid inputs were rejected. The arithmetic test checked 102,982 crossing allocations through side 501, including the exceptional change of center.

The general Lean results cover the lower bound and tails, junction identity, difference arithmetic and box allocation. The geometric assembly uses a written proof and checked tiles. Both path tables use enumeration. The full results are not claimed as single Lean theorems.

<!-- page -->
## Reproduction

Use Python 3.10 or later in the extracted directory. The formula option does not allocate a cube. Each sparse entry is a coordinate triple paired with its integer value. Coordinates begin at zero. Unlisted cells are zero.

```sh
sha256sum -c SHA256SUMS
python3 -B polynomial.py
python3 -B staircase.py 51 2013 --formula
python3 -B staircase.py 61 2839 --check Cube-61-2839.json
python3 -B staircase.py 51 -9815 > reflected.json
python3 -B staircase.py 51 -9815 --check reflected.json
python3 -B audit.py --jobs 4
python3 -B check_lean.py
```

The last command checks source and statement hashes, the recorded receipts and the ten packed arrays. It does not run Lean. The examples below illustrate each exceptional step and both sides of the junction.

| Side | Positive start | Minimum | Construction |
|---:|---:|---:|---|
| 51 | 1 and 1,899 | 3,902 | Path |
| 51 | 2,013 | 3,907 | One three-cycle block |
| 51 | 3,065 | 3,984 | Last crossing start |
| 51 | 3,066 | 3,985 | First Latin start |
| 53 | 1 and 2,113 | 4,214 | Path |
| 53 | 2,114 | 4,215 | First crossing start |
| 59 | 2,659 | 5,226 | Partial tile with a four-symbol hole |
| 61 | 2,839 | 5,586 | Exceptional center of side 25 |

For an independent replay use Lean 4.33.1 with Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. Run this in Bash in a clean copy of the lean directory.

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor \
         IntervalSamples OddStaircase CrossAllocation CoarseDifferences \
         OddJunction Band51At{1,1899,2013,3065,3066} \
         Band53At{1,2113,2114} Band59At2659 Band61At2839
do
    lean -DautoImplicit=false -o "$m.olean" "$m.lean"
    leanchecker -v "$m"
done
```

The clean replay checked all 20 modules. The 15 compiled objects with reviewed receipts matched their recorded hashes. Eleven concrete instances passed, including the start of the side-51 tail.
