# Consecutive line sums on side 45

**Minimum support for every prescribed integer interval**

29 December 2026

Fill a 45 × 45 × 45 cube with integers. Its 6,075 axis-parallel lines must have sums a, a+1, …, a+6,074 in some order. For a given a, how few cells can be nonzero? Entries may repeat and may be negative. The [original existence question](https://mathoverflow.net/questions/162476/) lets the interval vary.

> **The sums 1,526 through 7,600 require exactly 3,039 nonzero cells.** Starting one unit earlier requires only 3,038. A geometric obstruction accounts for the increase one step before the ordinary counting bound rises.

## The exact minimum

Negating all entries sends a to −6,074−a and preserves the number of nonzero cells, called the support. Put t = max(a, −6,074−a). The following four cases cover all integers a.

| Reflected start t | Minimum support |
|---|---:|
| −3,037 through 0 | 3,037 |
| 1 through 1,525 | 3,038 |
| 1,526 | 3,039 |
| 1,527 and above | 3,375 − max(0, ⌊(12,151−2t)/27⌋) |

Here are the first four support sizes and the eventual maximum, expressed in terms of the original start. Both endpoints of each range are included.

| Nonzero cells | All starts a giving this minimum |
|---:|---|
| 3,037 | −6,074 through 0 |
| 3,038 | −7,599 through −6,075 or 1 through 1,525 |
| 3,039 | −7,613 through −7,600 or 1,526 through 1,539 |
| 3,040 | −7,627 through −7,614 or 1,540 through 1,553 |
| 3,375 | At most −12,137 or at least 6,063 |

Together with [the earlier tables](https://github.com/Digital-ZEL/open-math-agents/pull/9), this determines every prescribed-start minimum on sides 2 through 45. The general question for arbitrary side and start remains open.

<!-- page -->
## Why the extra cell is necessary

Let N = 6,075 and let s denote the support. Call an occupied cell visible if it is the only occupied cell on some line. Call it hidden otherwise. A cell cannot be alone on two lines because their sums would coincide. So the number v of visible cells equals the number of singleton lines. At most one line is empty. Counting incidences gives

    3s ≥ 2(N−1) − v,     v ≤ s,     s ≥ 3,037.

Reflect first. If t > 0, no line is empty. Then v ≥ 2N−3s, so s ≥ 3,038. Discard the singleton lines and every line through a hidden cell. The number b of surviving lines satisfies

    b ≥ N − v − 3(s−v) ≥ 5N−9s.

On each survivor choose two occupied cells. Their values are distinct positive singleton sums. Each visible cell can be chosen at most twice because one of its lines is a singleton. The 2b choices therefore sum to at least twice the sum of the smallest b targets. They sum to at most the sum of the largest b targets, since all entries on these lines are nonnegative. For b > 0 this gives

    2bt + b(b−1) ≤ b(t+N−1) − b(b−1)/2,
    2t + 3b ≤ 2N+1.

Put R = max(0, ⌊(2N+1−2t)/3⌋). Thus s ≥ ⌈(5N−R)/9⌉. Since 5N = 9·3,375, this is the floor expression in the first table.

### Equality fails at 1,526

Suppose t = 1,526 and s = 3,038. Then v ≥ 3,036 and b ≥ 3,033 = R. Equality throughout forces v = 3,036, exactly two hidden cells and six distinct lines through them. Every nonsingleton line has exactly two occupied cells.

Now 2t+3b = 12,151 = 2N+1. The chosen cells must supply each of the smallest 3,033 targets twice. The three remaining visible cells must each meet a hidden cell on both of their nonsingleton lines. Since two distinct points share at most one line, each must meet both hidden cells.

The hidden cells share no line. To have a common neighbor they must differ in exactly two coordinates. Only the other two corners of that coordinate rectangle can be common neighbors. Three are required, a contradiction. Thus s ≥ 3,039.

<!-- page -->
## How to verify the upper bounds

The matching arrays are in `side45.json.xz`, a compressed JSON list. Each row is `[t, [[position, value], ...]]`. Number the coordinates from 0 through 44. A position encodes (x,y,z) as 2,025x+45y+z. Omitted cells are zero.

| Evidence | Coverage |
|---|---:|
| Stored rows, −3,037 through 6,062 | 9,100 |
| Finite checks including both signs | 18,200 |
| Line sums checked by each method | 110,565,000 |
| Distinct finite original starts | 18,199 |

Both signs at t = −3,037 give the same interval. The dense verifier fills the grid and sums slices along each axis. It checks all inverse ranges. For each signed case, it also changes one cell and separately shifts the requested start by one. Both alterations must fail.

The independent sparse verifier reads one row at a time. Each occupied cell contributes its value to three counters. This verifier derives the lower bound directly from N and recomputes both signs, checking all positions and the complete sequence of starts.

### A shorter Lean certificate

For a nonnegative start and nonnegative entries, the new theorem `IntervalSamples.sharp` avoids scanning every empty cell. For each target, give a line, its inverse index and up to two contributing cells. The inverse makes this assignment a bijection. Each sample sum bounds its full line sum from below. If each sample reaches its target, and three times the total cell weight equals the total of the targets, every line is exact. The general lower bound then proves minimality when the number of listed cells matches it.

### Infinitely many remaining intervals

In `tails.json` each listed position has a positive intercept v and a slope d equal to zero or one. For t ≥ 6,063 give the cell value v+(t−6,063)d. The intercepts give sums 6,063 through 12,137. Exactly 2,025 slopes are one and every line contains one of them. Thus each line sum rises by one per step, and all 3,375 cells stay occupied. Negation covers the other tail.

### Finding the arrays

For negative reflected starts we used one cycle of 3,037 occupied cells. At zero we used the existing uniform construction. Below the positive jump a path of 3,034 cells and four extra cells sufficed. Above it we used the [earlier constructions](https://github.com/Digital-ZEL/open-math-agents/pull/6) and additional layouts with seven groups of six coordinates and three shared coordinates. Switching cells between parallel slices joined short cycles before labeling. The checks use only the finished arrays.

<!-- page -->
## Five starts on odd multiples of 45

For odd d ≥ 3 put W = d² and h = (W−1)/2. For any j from 0 through 167 set t = 1,553+27j and s = 3,040+2j. On side 45d the minimum is **Ws** at all five starts

    T = Wt−h−e,     e ∈ {0, 3, 6, 9, 12},

and at their reflections. For example, side 135 needs 27,360 cells at starts 13,961, 13,964, 13,967, 13,970 and 13,973.

### Expanding the cube

In each stored row with t > 0 every line contains one or two occupied cells, with at least one visible cell. Join two visible cells if they share a line. The graph has maximum degree two, so it admits a greedy three-coloring. For 0 ≤ i < W put

    A = i−h,     B = i if i ≤ h and i−W otherwise,     D = −A−B.

Each offset permutes −h through h. For D the two branches list h,h−2,…,−h and h−1,h−3,…,1−h.

Write i = du+v. Replace each occupied cell at (x,y,z) of value w by copies at (dx+u, dy+v, dz+((u+v) mod d)). Give a visible copy value Ww plus its color offset and a hidden copy value Ww. Any two residues determine the third. Each lifted line thus receives one color offset or the negative of the unused offset. The sums above each old line fill the interval of radius h around W times its sum. These intervals are consecutive.

### Moving the expanded sums

For each of the 168 seeds, c = 5N−9s and 2t+3c = 2N+1. The program `shift.py` checks that cycle cells give the c smallest sums and their edges give the c largest. Each other visible cell is an anchor meeting hidden values 1 and 2.

Put M = WN and C = Wc. Subtract e from each expanded cycle entry. Its singleton sum falls by e and each edge sum by 2e. The uncovered targets are [T+C,T+M−C−e) and [T+M−e,T+M). Their lengths M−2C−e and e are nonnegative multiples of three. Assign the first number of each consecutive triple to one anchor copy and reset the hidden copies to 1 and 2. This covers every target. Finally 2T+3C+2e = 2M+1. One fewer cell would require at least C+9 surviving lines, impossible since 2e < 27.

<!-- page -->
## Reproduction and proof scope

Use Python 3.9 or later and the standard library. Run from the extracted directory. The sparse audit streams the table. For a smaller memory footprint, run the dense check with one worker.

```sh
sha256sum -c SHA256SUMS
python3 -B verify.py 45 1526 --summary
python3 -B verify.py 45 1526 --check Cube-45-1526.json
python3 -B verify.py 45 -7600 > reflected.json
python3 -B verify.py --jobs 4
python3 -B audit.py
python3 -B check_lean.py
python3 -B shift.py 45 1553 3 12
```

For the expansion checks run `families.py --expand 3` and `shift.py --audit 3`, then repeat with 5. Put δ = 2N+1−2t−3(5N−9s). The ordinary expansion meets the counting bound precisely when Wδ < 27. The second term becomes Ws−⌊Wδ/27⌋, and the half-support term including any correction is strictly smaller than Ws. The 168 seeds with δ = 0 work for all odd d ≥ 3. Another 168 have δ = 1 and 169 have δ = 2. The checks cover 505 ordinary expansions at factor three, 336 at factor five and 840 shifted examples at each factor.

### What Lean proves

The sixteen `Band45At` modules each certify one array by kernel reduction. The theorem `NumberCube.window45` proves the exact minimum for every a with 1,525 ≤ max(a,−6,074−a) ≤ 1,540. Its corollary `NumberCube.side45_start1526` gives 3,039. The other starts rely on the counting proof, finite checks and affine argument. The odd expansions use the written proof and incidence checks.

The Python record checker regenerates each certificate and matches the sources, statements and replay receipts. For example, `python3 encode.py 45 1526 Cube-45-1526.json` prints the Lean source for that row. The encoder accepts positive entries with at most two per line. The output is a proof candidate until Lean verifies it. For a fresh Lean run, work in a copy of `lean/` with Lean 4.33.1, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. Use Bash.

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor \
         IntervalSamples Band45At{1525..1540} Window45
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
```
