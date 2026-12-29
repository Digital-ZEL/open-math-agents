# Consecutive line sums on side 43

**The minimum number of nonzero cells for every prescribed integer interval**

29 December 2026

Fill a 43 × 43 × 43 cube with integers. The sums along its 5,547 axis-parallel lines must be exactly a, a+1, …, a+5,546. Entries may repeat and may be negative. We prescribe a and minimize the number of nonzero cells. The [original existence question](https://mathoverflow.net/questions/162476/) allows the first sum to vary.

> **The interval 1,394 through 6,940 requires exactly 2,775 nonzero cells.** Starting one unit earlier requires 2,774. The ordinary counting bound misses this change by one.

## Exact answer

Negating all entries sends a to −5,546−a without changing the support. Use the larger of these two starts, t = max(a, −5,546−a). Then t ≥ −2,773.

| Reflected start t | Minimum support |
|---|---:|
| −2,773 through 0 | 2,773 |
| 1 through 1,393 | 2,774 |
| 1,394 | 2,775 |
| 1,395 and above | 3,082 − max(0, ⌊(11,104−2t)/27⌋) |

For example, the first four possible supports occur on these original intervals. All endpoints are included.

| Nonzero cells | Starts a |
|---:|---|
| 2,773 | −5,546 through 0 |
| 2,774 | −6,939 through −5,547 or 1 through 1,393 |
| 2,775 | −6,953 through −6,940 or 1,394 through 1,407 |
| 2,776 | −6,967 through −6,954 or 1,408 through 1,421 |

The final value 3,082 holds for a ≤ −11,085 or a ≥ 5,539. Together with the [previous results](https://github.com/Digital-ZEL/open-math-agents/pull/7), this settles the prescribed-interval minimum on every side from 2 through 43. The general minimum for arbitrary side and start remains open.

<!-- page -->
## Why 1,394 requires another cell

Put N = 5,547 and write s for the support. A nonzero cell is visible if it is alone on some line and hidden otherwise. No cell is alone on two lines, since their sums would coincide. Thus the number v of visible cells equals the number of singleton lines. At most one line is empty. Counting incidences gives

    3s ≥ 2(N−1) − v,     v ≤ s,     s ≥ 2,773.

For t > 0 no line is empty, so v ≥ 2N−3s and s ≥ 2,774. Discard singleton lines and all lines through hidden cells. The remaining b lines satisfy

    b ≥ N − v − 3(s−v) ≥ 5N−9s.

Each remaining line contains at least two visible cells. Their values are positive, distinct singleton sums. Choose two per line. Each visible cell can be chosen at most twice because one of its lines is a singleton. Thus the chosen values sum to at least twice the sum of the smallest b targets. The sum cannot exceed that of the largest b targets. When b > 0,

    2bt + b(b−1) ≤ b(t+N−1) − b(b−1)/2,
    2t + 3b ≤ 2N+1.

Hence with R = max(0, ⌊(2N+1−2t)/3⌋) the lower bound is max(2,774, ⌈(5N−R)/9⌉). Since 5N = 9·3,082−3, the second term is 3,082−⌊(R+3)/9⌋. Substituting R gives the floor in the answer.

### The exceptional start

Take t = 1,394 and suppose s = 2,774. We have v ≥ 2,772 and b ≥ 2,769, while R = 2,769. Equality forces exactly 2,772 visible and two hidden cells, with the hidden cells on six different lines. Every nonsingleton line has exactly two occupied cells.

Since 2t+3b = 11,095 = 2N+1, the selected values must use the smallest 2,769 targets twice each. The three other visible cells therefore meet hidden cells on both their nonsingleton lines. Two distinct points share at most one line, so each of the three must neighbor both hidden cells.

The hidden cells share no line. For a common neighbor to exist they must differ in exactly two coordinates. There are then only two possible common neighbors, the two remaining corners of the coordinate rectangle. This contradicts the three required neighbors and raises the bound to 2,775.

<!-- page -->
## Matching the lower bound

The upper bounds are constructive. The compressed file `side43.json.xz` contains a JSON list ordered by reflected start. Each row is `[t, [[position, value], ...]]`. A position encodes the zero-based coordinates as 1,849x+43y+z. Omitted cells are zero.

| Certificate | Coverage |
|---|---:|
| Stored rows, −2,773 through 5,538 | 8,312 |
| Finite checks including both signs | 16,624 |
| Line sums in those checks | 92,213,328 |
| Distinct finite original starts | 16,623 |

Both signs at t = −2,773 give the same first sum. Every row attains the support in the opening table. The dense verifier explicitly fills the grid and computes the three sets of slices. It also tests the inverse ranges, changes the requested start and corrupts one cell. Both alterations must be rejected.

The independent sparse audit accumulates three line sums per occupied cell. It recomputes the bound directly from N, including the exception, and checks all 46,106,664 finite sums before reflection. It checks row coverage and uniqueness of positions separately from the dense verifier.

### All remaining starts

The file `tails.json` gives positions with positive intercepts v and slopes d equal to zero or one. For t ≥ 5,539 give each listed cell the value v+(t−5,539)d. The intercept sums are 5,539 through 11,085. Exactly 1,849 cells have slope one, and every line contains exactly one of them. The sums increase uniformly, and all 3,082 listed cells stay positive. Negation gives the opposite tail.

### Finding the certificates

A cycle of 2,773 cells serves the negative reflected starts. The zero start uses the earlier uniform construction. Positive starts below the exception use four extra cells together with a path on 2,770 vertices, or a path on 2,716 vertices and a 54-cycle. The longer path resolves the last start before the exception. For larger starts we used the [existing bands](https://github.com/Digital-ZEL/open-math-agents/pull/6) and additional layouts with seven groups of six coordinates and one shared coordinate. Switching cells between parallel slices joined short cycles. Only the final arrays enter the certificate checks.

<!-- page -->
## Consequences for odd multiples of 43

For every odd d ≥ 3 put W = d² and h = (W−1)/2. For each j from 0 to 152 let t = 1,421+27j and s = 2,776+2j. On side 43d the minimum equals **Ws** at all five starts

    T = Wt−h−e,     e ∈ {0, 3, 6, 9, 12},

and at their reflections. For instance, side 129 needs 24,984 cells at starts 12,773, 12,776, 12,779, 12,782 and 12,785.

### Expanding a seed

In every stored positive row each line contains one or two occupied cells, with at least one visible cell. Join visible cells that share a line. The graph has maximum degree two, so a greedy three-coloring works. For 0 ≤ i < W write i = du+v. Use the three offsets A = i−h, B = i if i ≤ h and B = i−W otherwise, and −A−B. Each permutes the integers from −h through h. For the last one the two branches give opposite parities.

Replace a cell at (x,y,z) of value w by copies at (dx+u, dy+v, dz+((u+v) mod d)). Give each copy value Ww plus its color offset, or Ww for hidden cells. Any two residues determine the third. The sum on a lifted line therefore has either one color offset or the negative of the unused one. The W sums over each original line fill the interval of radius h around its multiple by W. These intervals are consecutive.

### Shifting the expanded sums

For these 153 seeds, c = 5N−9s and 2t+3c = 2N+1. The program `shift.py` checks that the c lowest sums come from cycle cells and the c highest from cycle edges. Every other visible cell is an anchor meeting hidden values 1 and 2.

Put M = WN and C = Wc. Subtract e from each expanded cycle entry. The remaining targets form the half-open intervals [T+C,T+M−C−e) and [T+M−e,T+M). Their lengths M−2C−e and e are nonnegative multiples of three. Give one anchor copy the first value of each consecutive triple, and keep hidden copies at 1 and 2. This covers every target once. Finally 2T+3C+2e = 2M+1. One fewer cell would require at least C+9 surviving lines, impossible since 27 > 2e.

<!-- page -->
## Reproduction and proof scope

Run from this directory with Python 3.9 or later and the standard library. The sparse audit loads the table as JSON and may use several gigabytes of memory. Use fewer workers on smaller machines.

```sh
sha256sum -c SHA256SUMS
python3 -B verify.py 43 1394 --summary
python3 -B verify.py 43 1394 --check Cube-43-1394.json
python3 -B verify.py 43 -6940 > reflected.json
python3 -B verify.py --jobs 4
python3 -B audit.py
python3 -B check_lean.py
python3 -B shift.py 43 1421 3 12
```

Use `families.py --expand 3` and `shift.py --audit 3`, then repeat with 5. The ordinary expansion meets the counting bound when Wδ < 27, with δ = 2N+1−2t−3(5N−9s). Indeed the second term of the lower bound becomes Ws−⌊Wδ/27⌋, and the half-support term including its possible correction is strictly smaller than Ws. The 153 seeds with δ = 0 work for all odd d ≥ 3. Another 154 each have δ = 1 or 2. The scripts test 461 ordinary expansions at factor three and 307 at factor five, plus all 765 shifted examples at each factor.

### Lean verification

The eight `Band43Part` modules certify two arrays each by kernel reduction. `NumberCube.window43` proves the exact minimum for every integer a with 1,393 ≤ max(a,−5,546−a) ≤ 1,408. The special case `NumberCube.side43_start1394` gives 2,775. The rest of the table uses computational certificates and the affine argument. The odd expansions use the written proof and incidence checks.

The Python record checker matches the packed arrays, inverse line orders, source files, statements and saved replay receipts. To run Lean afresh, use a scratch copy of `lean/`, Lean 4.33.1 and Mathlib `0df444a360eaa60ab8c11dca51a86af692955474` with its dependencies on LEAN_PATH. Run in Bash.

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor \
         Band43Part{1..8} Window43
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
```
