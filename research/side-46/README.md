# Consecutive line sums on side 46

**The minimum number of nonzero integer cells for every prescribed interval**

29 December 2026

A cube of side 46 has 97,336 cells and 6,348 lines parallel to its axes. Prescribe an integer a. We require the line sums to be a, a+1, …, a+6,347 in some order. Cell values may be positive, zero or negative. Call the number of nonzero cells the support.

> **The sums 1,572 through 7,919 require exactly 3,174 nonzero cells.** One cycle of occupied positions gives all 6,348 sums. Each position supplies one sum by itself and contributes to two more with its neighbors.

## Exact answer

Negating the array takes the first sum a to −6,347−a and preserves the support. Put t = max(a, −6,347−a), so that t ≥ −3,173. The minimum support is

    max(3174, 3527 − max(0, ⌊(12706−2t)/27⌋)).

The first increases and the final threshold are as follows. All endpoints are inclusive.

| Minimum support | All first sums a with this minimum |
|---:|---|
| 3,174 | −7,934 through 1,587 |
| 3,175 | −7,948 through −7,935 or 1,588 through 1,601 |
| 3,176 | −7,961 through −7,949 or 1,602 through 1,614 |
| 3,526 | −12,686 through −12,674 or 6,327 through 6,339 |
| 3,527 | At most −12,687 or at least 6,340 |

Together with the [previous results](https://github.com/Digital-ZEL/open-math-agents/pull/11), this gives an exact answer on every side from 2 through 46. The prescribed-start minimum remains open in general. The [original question](https://mathoverflow.net/questions/162476/) allows the first sum to vary and asks about existence.

## How to read the evidence

The counting argument below rules out smaller supports. A finite collection of arrays, reflection and an affine construction attain the bound for every integer start. Lean also proves the full transition for 1,572 ≤ t ≤ 1,602. The written expansion argument gives exact answers on infinitely many larger sides.

<!-- page -->
## Why fewer cells cannot work

Write N = 6,348. Let s be the support. Call an occupied cell visible if some line contains it and no other occupied cell. Call the other occupied cells hidden.

A visible cell is alone on exactly one line. Two such lines would have the same sum, namely the cell value. Thus if v cells are visible, exactly v lines contain a single occupied cell. Distinct visible cells have distinct values.

At most one line can be empty. Each occupied cell belongs to three lines. Counting incidences gives

    3s ≥ v + 2(N−1−v) = 2(N−1) − v.

Since v ≤ s and N is even, integrality gives s ≥ N/2 = 3,174. This bound also applies when some entries are negative.

### A stronger count for positive targets

Reflect first. Suppose t > 0. Now no line is empty, so v ≥ 2N−3s. Remove every singleton line and every line containing a hidden cell. The number b of remaining lines satisfies

    b ≥ N − v − 3(s−v) ≥ 5N − 9s.

Each remaining line has at least two occupied cells, all visible. Their values are positive since they also occur as singleton sums. For b > 0 select two cells on each of these b lines. Each selected cell can appear at most twice, because its third line was a singleton.

The 2b selected values therefore sum to at least twice the sum of the b smallest targets. Positivity bounds that same sum above by the sum of the b largest targets. Consequently

    2(bt + b(b−1)/2) ≤ b(t+N−1) − b(b−1)/2,
    2t + 3b ≤ 2N+1.

Set R = max(0, ⌊(2N+1−2t)/3⌋). Then b ≤ R, including the case b = 0. Hence s ≥ ⌈(5N−R)/9⌉. Since 5N = 9 × 3,527 − 3, the last ceiling equals 3,527 − ⌊(R+3)/9⌋. Substitution and the half-support bound give the formula on the first page as a lower bound. For t ≤ 0 the displayed formula reduces to 3,174.

At t = 1,587 the count permits b = 3,174. At 1,588 we have R = 3,173. Keeping the same support would require b ≥ 3,174, which explains the first increase.

<!-- page -->
## How to attain the bound

The finite part has 9,513 reflected starts from −3,173 through 6,339. The bundled program constructs a witness for each. Every occupied position is listed once as a triple of coordinates and a nonzero integer value.

| Reflected starts t | Count | Construction |
|---|---:|---|
| −3,173 to −1 and 1 to 1,572 | 4,745 | A single cycle of length 3,174 |
| 0 | 1 | The array in `zero.json` |
| 1,573 to 1,587 | 15 | 529 cycles of length six |
| 1,588 to 6,339 | 4,752 | 176 periods of 27 starts |

### A shared cycle

The ordered positions in `cycle.json` give 3,174 singleton lines, one at each position. The other 3,174 lines contain pairs of consecutive positions, including the last and first. These incidences can be checked directly from the coordinates. With labels bᵢ, the line sums are exactly the bᵢ and the bᵢ+bᵢ₊₁ with cyclic indices.

To find the positions, we used seven groups of six coordinates and four shared coordinates on each axis. We joined short cycles by exchanges between parallel slices. To find labels, we chose distinct nonzero targets summing to one third of the sum of all targets. Swaps and reversals then changed the neighboring pairs. Verification uses only the finished positions and label rows in `labels.json.xz`.

For instance, at 1,572 the occupied cells on the x-line with y = z = 0 are (0,0,0) and (20,0,0). Their values 1,596 and 4,254 give the sum 5,850.

### The higher starts and the tails

The [fifteen-start construction](https://github.com/Digital-ZEL/open-math-agents/pull/10) gives the next 15 rows. Each subsequent period uses `bands.py` for 14 starts and `even.py` for 13. The verifiers recompute the sums for every generated array.

For t ≥ 6,340 the 3,527 entries in `tail.json` take the form v+(t−6340)d. Every v is positive. Exactly 2,116 slopes d are one, the rest zero. The sums at 6,340 cover 6,340 through 12,687, and every line contains exactly one entry of slope one. All sums rise together and the support stays fixed. Negation covers the opposite tail.

<!-- page -->
## Exact starts on odd multiples of 46

Every nonzero reflected start from −3,173 through 1,587 gives an optimal construction on each side 46d for odd d ≥ 3. These 4,760 seeds and their reflections have one singleton line and two pair lines at each occupied cell. Each cycle has even length. Color its cells alternately with two colors.

Let W = d² and h = (W−1)/2. If a is the original first sum, the new first sum and exact minimum are

    A = Wa − h,           minimum = 3174W.

For example, d = 3 and a = 1,572 give side 138. The 57,132 sums start at 14,144 and require exactly 28,566 occupied cells.

### Coordinates and labels

Replace each occupied cell (x,y,z) of value b by W copies. For 0 ≤ u,v < d write i = du+v. Place one copy at

    (dx+u, dy+v, dz+((u+v) mod d)).

Assign value Wb+i−h on one color and Wb+((i+h) mod W)−h on the other. These values never vanish, since |Wb| ≥ W and the correction has magnitude at most h.

Any two of the three small coordinates determine u and v. Thus each old line gives W new lines, each with the same i across its occupied cells. All indices 0 through W−1 occur once. A singleton sum b gives the interval Wb−h through Wb+h.

For a pair, adding h to the combined correction gives

    i + ((i+h) mod W) − h
      = 2i       for 0 ≤ i ≤ h,
      = 2i − W   for h < i < W.

The first branch gives the even residues in order, the second the odd residues. Each pair sum therefore yields the same interval pattern as a singleton. Intervals arising from consecutive old sums meet without gaps or overlaps because 2h+1 = W.

The support is half the new line count. The incidence proof works for every even side and proves optimality. The reflected start zero is outside this expansion. The program `check_lift.py` checks the common cycle and the fifteen six-cycle layouts, then recomputes 24 signed expansions at factors three and five.

<!-- page -->
## Reproduction and proof scope

Run from the extracted directory with Python 3.9 or later and its standard library. Coordinates start at zero. Each sparse entry is `[[x,y,z],value]`. Omitted entries are zero.

```sh
sha256sum -c SHA256SUMS
python3 -B side46.py 1572 --check Cube-46-1572.json
python3 -B side46.py -7919 --cells > reflected.json
python3 -B side46.py 1588
python3 -B check46.py --jobs 4
python3 -B lift.py 1572 3
python3 -B check_lift.py
python3 -B check_lean.py
```

The dense verifier materializes the cube and sums its slices. The sparse verifier adds each occupied value to three line counters. Each checks 120,777,048 sums across 19,026 signed arrays. The dense test rejects a wrong start and a changed entry for each array. The audit checks every endpoint for all 354 support sizes. A null endpoint indicates an unbounded range.

### The Lean theorem

`NumberCube.window46` proves the exact minimum for all a with 1,572 ≤ max(a,−6,347−a) ≤ 1,602. It combines `Half.minimum15` for 1,573 through 1,587 with sixteen individual certificates. The corollary `NumberCube.side46_start1572` proves the motivating case.

Each certificate assigns a distinct line to each target. Up to two sampled cell values on that line already reach the target. The entries are nonnegative and three times their total equals the sum of all targets, forcing equality on every line. The signed lower bound proves minimality. Outside the window the complete table uses the counting argument, finite checks and affine construction.

The Python replay check matches records and regenerates the individual sources. To run Lean itself, use a copy of `lean/` with Lean 4.33.1, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. In Bash run

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor \
         IntervalSamples HalfLabels HalfCube HalfScale HalfThirteen \
         HalfFifteen Band46At1572 Band46At{1588..1602} Window46
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
```
