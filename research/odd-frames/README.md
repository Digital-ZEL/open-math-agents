# One support for every odd side from five

**Optimal signed integer cubes with prescribed consecutive line sums**

29 December 2026

An n by n by n integer cube has N = 3n² lines parallel to the axes. Require their sums to be a, a+1, …, a+N−1 in some order. Let μ(n,a) be the minimum number of nonzero cells. Negation exchanges a and 1−N−a. Write t = max(a,1−N−a).

> **Theorem 1.** For each odd n ≥ 5 there is a single set of (3n²+1)/2 cells that realizes **every** 1 ≤ t ≤ (n²+3)/4. Only the weights change. They can all be positive for a = t. In particular μ(n,a) = (3n²+1)/2 throughout this range, even among signed competitors.

**Theorem 2.** On side 57 one support works through t = 2,443. The minimum changes at 2,444. Page five gives μ(57,a) for every integer a.

| Side | Last t guaranteed by Theorem 1 | Occupied cells | First sum after reflection at that endpoint |
|---:|---:|---:|---:|
| 57 | 813 | 4,874 | −10,559 |
| 59 | 871 | 5,222 | −11,313 |
| 63 | 993 | 5,954 | −12,899 |
| 67 | 1,123 | 6,734 | −14,589 |
| 99 | 2,451 | 14,702 | −31,853 |

### Lower bound

For t positive no line can be empty. A cell cannot be alone on two lines since their sums would be equal. Thus w occupied cells permit at most w singleton lines. Counting incidences gives 3w ≥ 2N−w. Since N is odd, w ≥ (N+1)/2.

### What makes a fixed support possible

The [two row families](https://github.com/Digital-ZEL/open-math-agents/pull/30) label a 22-cycle, a 15-cycle and any number of six-cycles. The challenge is fitting exactly those cycles into the cube. Seven finite arrangements let us do this in all six odd residue classes modulo twelve. Smaller sides have explicit certificates. The endpoint in Theorem 1 need not be a jump. For example, on side 57 the same 4,874 positions work over three times as far as the general guarantee.

<!-- page -->
## Seven frames around a five-symbol core

A cycle is an ordered list of distinct cells. Each cell has one line to itself. Its two other lines each contain exactly one neighbor, the preceding or following cell in cyclic order. In each projection, a pair of coordinates names a line. Disjoint sets of projected pairs allow us to combine arrangements without changing any of their lines.

A **frame (m,h)** uses m outer symbols and h inner symbols on each axis. It covers exactly those projected pairs that have at least one outer symbol, in all three directions. It consists of q = m(m+2h)/4 six-cycles. Each six-cycle accounts for six singleton lines and six neighbor lines.

| Outer m | Inner h | Cycles in coordinate planes | Cycles on boxes | Total q |
|---:|---:|---:|---:|---:|
| 12 | 5 | 12 | 54 | 66 |
| 12 | 7 | 12 | 66 | 78 |
| 16 | 5 | 12 | 92 | 104 |
| 18 | 5 | 18 | 108 | 126 |
| 20 | 5 | 15 | 135 | 150 |
| 22 | 5 | 33 | 143 | 176 |
| 26 | 5 | 39 | 195 | 234 |

### How to read and verify the finite certificates

The ordered triples in `shells.json` give every cell, with inner symbols last. For a planar cycle take a triple A of symbols and a constant w. Use the six points (x,y,w) with x,y distinct in A. A box uses two symbols on each axis and the six corners other than 000 and 111. For m = 22 and 26 a useful choice of planar cycles came from overlapping triples. With r = m/2 take A = {i,i+1,i+3} modulo r and w = r+i for every i below r, then include the three cyclic placements of the coordinates.

For each table, `tiles` checks every projected pair and the exact neighbors at each vertex. The Lean theorem `NumberCube.Geometry.OddFrames.tiles` supplies a ring arrangement avoiding inner pairs in each of the seven sizes. Its singleton and successor lines are distinct across vertices by their incidences and the cycle lengths. Their number 12q exhausts the permitted pairs.

### The core

Use the two rows under `core` in the same file on the last five symbols. They form cycles of lengths 22 and 15. Of 75 lines just (x,0,0) is absent in local coordinates. The insertion on page four fills it.

<!-- page -->
## Assembling all six residue classes

Let n be odd and at least 57. In the table choose c congruent to n modulo 12 and put r = (n−c)/12. Then r ≥ 3. A center of size c consists of the core and a frame (c−5,5). This accounts for every pair of center symbols except the one missing line.

| n modulo 12 | Center c | Shared h | Remaining center pairs k = (c−h)/2 |
|---:|---:|---:|---:|
| 1 | 25 | 7 | 9 |
| 3 | 27 | 7 | 10 |
| 5 | 17 | 5 | 6 |
| 7 | 31 | 7 | 12 |
| 9 | 21 | 7 | 7 |
| 11 | 23 | 7 | 8 |

### Outer groups

Group the first 12r symbols into M = 6r consecutive pairs, indexed modulo M. Each residue class of indices modulo r has twelve symbols. On these and the last h center symbols place a frame (12,h). The frames use all projections within a group and between it and the shared symbols. They leave all center-to-center pairs untouched. The remaining center symbols form k pairs on each axis.

### Differences between groups

Choose M−6−k differences d from 0,…,M−1 for which d, p and p−d are all nonzero modulo r. Take p = 2d when d < 3r and p = 2d+1 otherwise, reduced modulo M. The p values are distinct by parity and injectivity on each half. The values p−d are d and d+1 on the two halves. Their only collision modulo M requires d = 0, which is excluded.

At most twelve differences fail. Six are multiples of r. The upper half loses at most three more to p−d. For p, an even r permits three additional exclusions in the lower half and none in the upper. An odd r permits none in the lower half and three in the upper. Thus 6 ≤ k ≤ 12 and M ≥ 18 guarantee enough choices and a nonnegative count.

### Completing the projections

Take all translates of (0,d,p) on pair indices. In each projection exactly k eligible differences remain unused. Match them bijectively to the k center pairs on the missing axis. For each match use all translates of the outer pair of indices with the fixed center pair. These cover all remaining pairs once. Each triple of pairs receives one box cycle. Now every line except the core hole occurs. Counting gives N = 75+12q, so q = (n²−25)/4 six-cycles.

<!-- page -->
## Varying weights on the same cells

A cycle with weights w₁,…,wₗ has one mark wᵢ and one mark wᵢ+wᵢ₊₁ at each vertex, with wraparound. Insert weight t at (1,0,0) in the five-symbol core. It supplies the missing line, and t is added to the two edge marks starting at positions 7 and 12 of the 15-cycle, counting from zero. The checked core fixes these two edges for every start.

### Starts 7 through q+7

Take v = t−7 and u = q−v. Both counts are nonnegative. Use the following fixed cycles, replacing each x by F(x) = x+u·A(x)+v·(1+B(x)), where A(x) and B(x) count cuts at most x in their respective lists, including repetitions.

    A   10 10 19 28 34 44 49 58 63 73 82 82
    B   14 14 24 30 37 44 48 55 61 69 78 78
    22   8 63 9 34 16 41 36 40 30 28 26 21 18 62 13 61 17 29 44 20 32 19
    15  14 35 31 22 45 24 55 10 25 56 12 48 11 15 23

For 0 ≤ i < u use row A with D = 8+2u+v−2i. For 0 ≤ i < v use row B with D = 12+2u+3v−2i.

    A   D, 19+2u+3v+i, 63+8u+10v+i, D+1, 34+4u+5v+i, 49+6u+8v+i
    B   D, 24+3u+3v+i, 55+7u+8v+i, D+1, 30+4u+4v+i, 48+6u+7v+i

The fixed marks are F(8),…,F(81), as checked coefficient by coefficient. Each A cut opens a gap of u integers and each B cut one of v. Sort all cuts together, A first at 44. The gap at c starts at c+v plus the lengths of earlier gaps. A final cut at 82 is allowed. Here are the sources in cut order within each family. Single numbers are vertices and pairs are edges, numbered from one.

    A   1,4   2   1–2   5   4–5   6   6–1   3   3–4   2–3,5–6
    B   1,4   2    5   1–2  4–5   6    3   6–1  3–4   2–3,5–6

Direct addition gives unit steps in the single gaps. In a double gap the two progressions have step size two and opposite parities. Empty families contribute no gaps. The [row proof](https://github.com/Digital-ZEL/open-math-agents/pull/30) and `NumberCube.TwoRows.coverage` give every integer from 7+v through 81+12u+13v. This is N integers on N lines, hence there is no repeat.

### Starts 1 through 6

Use the first six [insertion patterns](https://github.com/Digital-ZEL/open-math-agents/pull/28) with j = 0 in `first.json`. All use the same insertion. For parameters a,b,c,e,f let z = min(b+c,e+f). Add q to each fixed weight x for each cut at most x in the following ordered list.

    a+2, a+2, b, a+b+1, e, a+e+2, f, a+f+1, c, a+c+2, z, z

The 74 adjusted marks give precisely the similarly shifted integers t+1 through t+74. The checker compares both coefficients of each affine mark. Use the row (D,2q+b+i,8q+c+i,D+1,4q+e+i,6q+f+i) with D = 2q+a−2i for 0 ≤ i < q. The entries D and D+1 interleave in the first double gap. The two edges between increasing entries interleave in the last since |b+c−e−f| = 1. The other eight progressions fill the single gaps with unit steps. No cell moves.

<!-- page -->
## Smaller sides and the full answer on side 57

### Completing Theorem 1 below 57

For n = 17, 21, 23, 25, 27 and 31 use the center by itself. For 53 use the same assembly with r = 3 and c = 17. The other nineteen odd sides from 5 through 55 use the tables in `small/`. For each n, write s = (3n²+1)/2. The decompressed file begins with s little-endian 32-bit unsigned cell indices (xn+y)n+z. Each successive start has s little-endian 16-bit unsigned weights in that same order. No row has a separate choice of positions.

The tables include 5,731 weight vectors. We used earlier arrays where their supports already agreed, and generated new common layouts for 33 and 43. The program `audit_small.py` checks every start through (n²+3)/4 in both orientations for all 26 sides, including those covered by formulas. It verifies the positions are constant, all required weights are strictly positive before reflection and every sum occurs once. This proves the finite part of Theorem 1.

### All first sums on side 57

Here N = 9,747 and t = max(a,−9,746−a). The minimum is

| Reflected first sum t | μ(57,a) |
|---|---:|
| −4,873 through 0 | 4,873 |
| 1 through 2,443 | 4,874 |
| 2,444 through 2,457 | 4,875 |
| 2,458 through 9,734 | 5,415 − ⌊(19,495−2t)/27⌋ |
| 9,735 and above | 5,415 |

The [zero-interval theorem](https://github.com/Digital-ZEL/open-math-agents/pull/18) supplies the first row. The incidence lower bound and a common support for 2,443 positive weight vectors give the second. The file `paths57.json.xz` starts with 4,874 coordinate triples. Each subsequent line is a weight vector, beginning at t = 1. The search used a path of 4,870 vertices and four additional cells. The verification uses the resulting arrays directly.

For t ≥ 2,444 substitute n = 57 into the [odd upper range](https://github.com/Digital-ZEL/open-math-agents/pull/26). Its exception at t = (N+29)/4 excludes support 4,874. The first step lasts fourteen starts. The formula reaches its constant value at N−12 because 3 divides 57. This proves Theorem 2.

<!-- page -->
## Verification and scope

The [source question](https://mathoverflow.net/questions/162476/) allows a choice of interval. This note prescribes the interval and optimizes support. The [catalog declaration](https://lefttosolve.com/p/mo-162476/agent.txt) fixes twelve sums and remains on hold. The results here concern the separate optimization problem.

### Generating and checking witnesses

Use Python 3.10 or later. Each entry gives a zero-based coordinate triple and an integer weight. All other entries are zero. Use `common.py` for Theorem 1 and the longer common support on 57. Use `staircase.py` for every integer start on 57. The frame construction alone is available in `two_rows.py`.

```sh
sha256sum -c SHA256SUMS
python3 -B common.py 43 463 > example.json
python3 -B common.py 43 463 --check example.json
python3 -B common.py 67 1123 --check Cube-67-1123.json
python3 -B staircase.py 57 2444 --check Cube-57-2444.json
python3 -B audit_small.py --jobs 4
python3 -B audit_frames.py --jobs 4
python3 -B audit57.py --jobs 4
python3 -B check_lean.py
```

Each audit accumulates sparse sums and separately sums slices of a dense cube. Every row below counts one pass by each method. The runs overlap. The side-57 audit checks both signs for each t from −4,873 to 9,736 and a large tail example, counting the central reflection twice.

| Audit | Signed arrays | Sums per method |
|---|---:|---:|
| All smaller sides through 55 | 14,664 | 82,653,480 |
| Frame construction on 42 sides | 15,300 | 186,859,836 |
| Side 57 across the five ranges | 29,222 | 284,826,834 |

### Lean checks

Lean verifies seven frame arrangements, the two row families and the exact minima on side 57 at 1, 2,443, 2,444 and 2,458. Assembly uses the written argument. The full finite tables use direct arithmetic checks. The Python receipt checker compares source data, statements and hashes. For a fresh kernel replay, use Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` on LEAN_PATH in a clean copy of the lean directory.

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in TwoRows UniformStarts OddFrames CubeIntervals DenseNine Odd SharpFloor \
         IntervalSamples Band57At1 Band57At2443 Band57At2444 Band57At2458
do
    lean -DautoImplicit=false -o "$m.olean" "$m.lean"
    leanchecker -v "$m"
done
```
