# Minimum support for signed integer cubes

**Sides 36 and 37 for every prescribed interval, and fourteen consecutive starts in an infinite family**

28 December 2026

Place arbitrary integers in an n × n × n array. The N = 3n² axis-parallel lines must have distinct sums a, a+1, …, a+N−1. Let s be the number of nonzero cells. We ask for its minimum with a prescribed. [MathOverflow 162476](https://mathoverflow.net/questions/162476/) asks for existence with the interval left free.

> Side 36 requires exactly **1,954 cells** for the sums 1,100 through 4,987. Side 37 requires exactly **2,055 cells** for 1,034 through 5,140. In the second example the usual counting bound misses one cell.

## The result for every integer start

Negating all entries sends a to 1−N−a and preserves s. Set t = max(a, 1−N−a) and F(x) = max(0, ⌊x⌋). Endpoints are included.

| Side | Reflected start t | Minimum support |
|---|---|---|
| 36 | −1,943 through 972 | 1,944 |
| 36 | 973 and above | 2,160 − F((7,777 − 2t)/27) |
| 37 | −2,053 through 0 | 2,053 |
| 37 | 1 through 1,033 | 2,054 |
| 37 | 1,034 | 2,055 |
| 37 | 1,035 and above | 2,282 − F((8,224 − 2t)/27) |

The following ranges give every original start with the two example minima.

| Side | Minimum | Negative starts | Positive starts |
|---|---:|---|---|
| 36 | 1,954 | −4,994 to −4,982 | 1,095 to 1,107 |
| 37 | 2,055 | −5,153 to −5,140 | 1,034 to 1,047 |

At side 36 the adjacent minima are 1,953 at 1,094 and 1,955 at 1,108. At side 37 they are 2,054 at 1,033 and 2,056 at 1,048.

## An infinite family

For every n ≥ 18 we also construct bands of fourteen consecutive positive starts with a common exact minimum, together with their reflections. At side 96, for example, every start from 7,264 through 7,277 requires 13,851 cells. The construction uses two explicit formulas for labeling cycles. It extends the method of the [previous four examples](https://github.com/Digital-ZEL/open-math-agents/tree/04e096521489d032c15fa671281b773798368d4d/research/sides-34-35) to a family with unbounded side and cycle count. The minimum for arbitrary n and a remains open.

<!-- page -->
## Why fewer cells cannot work

Call a nonzero cell visible if it is alone on at least one line, and hidden otherwise. It cannot be alone on two lines because they would have equal sums. Thus the number v of visible cells equals the number of lines containing exactly one nonzero entry. At most one line is empty. Counting the three line incidences of each occupied cell gives

    3s ≥ 2(N−1) − v,     v ≤ s,     s ≥ ⌊N/2⌋.

For t > 0 every line is occupied, so v ≥ 2N−3s and s ≥ ⌈N/2⌉. Remove the singleton lines and all lines through hidden cells. The remaining line count r satisfies

    r ≥ N − v − 3(s−v) ≥ 5N − 9s.

Each remaining line has at least two visible cells. Their values are distinct positive singleton sums. Select two cells per remaining line. No cell is selected more than twice, since one of its own lines is a singleton. The 2r selected values therefore sum to at least twice the sum of the r smallest targets. Only positive entries and zeros occur on these lines, so the selected sum is at most the sum of the r largest targets. For r > 0,

    2(rt + r(r−1)/2) ≤ r(t+N−1) − r(r−1)/2,
    2t + 3r ≤ 2N + 1.

Consequently for t > 0, with R = max(0, ⌊(2N+1−2t)/3⌋),

    s ≥ max(⌈N/2⌉, ⌈(5N−R)/9⌉).

Substitution gives the stated lower bounds except for one correction. At side 36 and t = 1100, for example, R = 1859. A support of 1953 would leave at least 1863 lines, which is impossible.

### The exception on side 37

Here N = 4107 and t = 1034. Suppose s = 2054. Then v ≥ 2052 and r ≥ 2049, while R = 2049. Equality forces exactly 2052 visible cells, two hidden cells on six distinct lines and exactly two occupied cells on each nonsingleton line. Since 2t+3r = 8215 = 2N+1, the comparison of sums is also an equality. The smallest 2049 targets must each be selected twice.

The other three visible cells are never selected. Each must meet a hidden cell on each of its two nonsingleton lines. Two distinct cells share at most one line, so all three must neighbor both hidden cells. Those hidden cells share no line. To have any common neighbor they must differ in exactly two coordinates. Only the two other corners of the rectangle can neighbor both. This contradicts the required three and proves s ≥ 2055.

<!-- page -->
## Attaining the two complete tables

The compressed files `side36.json.gz` and `side37.json.gz` contain a row for each finite case. A row is `[t, [[position, value], ...]]` with position n²x+ny+z. Coordinates start at zero. Omitted entries are zero.

| Side | Stored t | Rows | Signed checks | Line sums |
|---|---|---:|---:|---:|
| 36 | −1,943 to 3,875 | 5,819 | 11,638 | 45,248,544 |
| 37 | −2,053 to 4,098 | 6,152 | 12,304 | 50,532,528 |
| Both | | 11,971 | 23,942 | 95,781,072 |

The two signs at the center of side 37 have the same start. Thus there are 23,941 distinct finite pairs of side and start. The dense checker builds every cube, sums each direction separately and compares the sorted sums with the prescribed interval. It verifies support and inverse ranges. For every signed check it also rejects a wrong start and an altered cell.

The independent sparse checker adds each occupied entry to its three line totals and derives the lower bound directly from N and t, including the odd-side correction. It checks 47,890,536 finite sums before reflection.

### Infinite tails

In `tails.json` the triples list position, positive intercept v and slope d in {0,1}. Use b = 3876 on side 36 and b = 4099 on side 37. For t ≥ b put v+(t−b)d in each listed cell. The checks establish the target interval at b and slope one on every line. All listed cells stay positive, and every sum increases by t−b. Thus the support remains 2160 or 2282, the permanent value of the lower bound. Negation handles the opposite tail.

### How the arrays were found

On side 36 split each axis into six groups of six. On side 37 add a shared coordinate to each diagonal block. A Latin square specifies the third group for each pair of groups. Only one diagonal block covers the lines whose two fixed coordinates are shared. Exchanges between parallel slices help join short cycles into longer ones.

An initial layout missed 255 and 721 upper-range starts respectively. Arranging several two-by-two Latin subsquares to share one position and changing the distinguished diagonal block closed the gaps in later searches. On side 37 a 2053-cell cycle supplies the negative rows and a 2050-cell path with four additional cells supplies the small positive rows. The verification needs only the arrays.

<!-- page -->
## Fourteen consecutive starts at every side n ≥ 18

Write n = 6g+h, 0 ≤ h < 6. Define J and c₀ by the following table.

| h | c₀ | J |
|---|---:|---|
| 0 | 9 | 3(g²−1) |
| 1 or 5 | 15 | 3(g²−g) + g−1 |
| 2 or 4 | 15 | 3(g²−g) + (g−1)(3+h) |
| 3 | 9 | 3(g²−g) + g−1 |

**Theorem.** Choose any integer j from 0 through J, inclusive. Put

    c = c₀+18j,     s = (5N−c)/9,     T₀ = N−⌊3c/2⌋.

The exact minimum is s at every start T₀−13 through T₀ and at every reflected start. Each side has J+1 such disjoint positive bands because successive endpoints differ by 27.

| Side | j | Positive starts | Minimum |
|---|---:|---|---:|
| 38 | 112 | 1,273 to 1,286 | 2,181 |
| 40 | 122 | 1,471 to 1,484 | 2,421 |
| 96 | 754 | 7,264 to 7,277 | 13,851 |
| 108 | 969 | 8,803 to 8,816 | 17,501 |
| 108 | 968 | 8,830 to 8,843 | 17,503 |
| 111 | 918 | 12,151 to 12,164 | 18,698 |

Here c is odd and divisible by three, and 5N−c is divisible by nine. At j = J the values of N−2c in order of h are 90, 108g+9, 162, 180g+45, 270 and 252g+81. In particular all the indicated starts are positive. Because 2T₀+3c = 2N+1, one fewer cell would leave at least c+9 lines and force

    2(T₀−e) + 3(c+9) = 2N+1+27−2e > 2N+1

for 0 ≤ e ≤ 13. This proves the lower bound.

The construction has one nine-cycle and m = (c−9)/6 six-cycles. A cycle vertex has a singleton line and shares its other two lines with its cycle neighbors. The remaining cells are anchors, each with one singleton, and hidden cells of values 1 and 2. Each anchor meets one of each value on its two other lines. Each hidden cell meets three anchors. Thus there are (N−2c)/3 anchors, 2(N−2c)/9 hidden cells, and c+5(N−2c)/9 = s occupied cells.

<!-- page -->
## Building the geometry

The file `tiles.json` gives 22 layouts. For each, the verifier checks the cycles, anchors and two sets of hidden cells against all lines in the block. A hole of size h excludes exactly the lines whose two fixed coordinates both lie among the first h positions.

| Tile | Side | Hole | Cycles |
|---|---:|---:|---|
| Pair | 2 | 0 | One six |
| Empty, nine, three, full | 6 | 0 | None, one nine, three sixes, nine sixes |
| Core | 6+h | 0 | One nine, also one six unless h = 3 |
| Holed | 6+h | h | None |
| Partial, odd h | 6+h | h | Three sixes |
| Partial or dense, even h > 0 | 6+h | h | 6+3h or 9+3h sixes |

Split each axis into g groups of six and h shared coordinates. A Latin square of order g specifies a block for each row and column, with their symbol as third group. For h = 0 use addition modulo g. For h > 0 choose a square with symbol i at (i,i). At odd order take the average modulo g. At even order start with the odd square of order g−1. Replace the transversal (i,i+1) by a new symbol and put each displaced symbol in its row in the new column and in its column in the new row. Put the new symbol in the new corner. The displaced symbols are distinct and the old diagonal is unchanged.

For h > 0 add the shared coordinates to every diagonal block. Place the core on the first diagonal and tiles with holes on the others. Two ordinary fixed coordinates determine the third group uniquely. A shared and an ordinary coordinate determine a diagonal. Two shared coordinates occur together only in the core's line set. For h = 0 put one nine tile in any block. This accounts for c₀ vertices.

### Allocating the remaining cycles

Count in units of three six-cycles, or 18 vertices. The Q ordinary blocks left over each allow 0, 1 or 3 units, with Q = g²−1 for h = 0 and Q = g²−g otherwise. Every total from 0 to 3Q except 3Q−1 is 3q+r with 0 ≤ r ≤ 2 and q+r ≤ Q. Use q full tiles and r three-cycle tiles.

For h > 0 the other g−1 diagonals each allow 0, w−1 or w units, where w is 1 for odd h and 3+h otherwise. Use w on u = min(g−1,⌊j/w⌋) diagonals and zero on the rest. The remainder is at most 3Q since J = 3Q+(g−1)w and w ≤ 7. If it equals 3Q−1, then u = g−1. Reduce one diagonal by one unit and fill all Q ordinary blocks. This handles every j for h > 0.

<!-- page -->
## The penultimate band on multiples of six

When h = 0, only j = J−1 remains. For example, side 108 has J = 969. At j = 968 the construction below gives a minimum of 17,503 cells for every start from 8,830 to 8,843.

Use k = 3g groups of two on each axis. We need a Latin square of order k with subsquares on the same rows, columns and symbols indexed by

    A = {0,1,2,3},     B = {0,4,5}.

The subsquares meet only at the origin. With a pair tile at each position of the full square there would be k² six-cycles. Replace the nine positions of B × B by one side-six nine tile. Replace the remaining fifteen positions of A × A by the side-eight partial tile with a hole of size two. It has twelve six-cycles. The hole removes exactly the lines already assigned at the shared position. The subsquare property ensures that all fixed pairs in any two directions are covered once.

The result has one nine-cycle and k²−9−15+12 = k²−12 six-cycles. Thus c = 9+6(k²−12) = 9+18(J−1), as required.

### Constructing the Latin square

The four squares of orders 9, 12, 15 and 21 are in `tiles.json`. The verifier checks their rows, columns and both subsquares. For every other multiple k of three at least nine, let m be 9 for even k and 12 for odd k. Then d = k−m is odd and d ≥ m. Keep the order-m square in the first m rows and columns.

For 0 ≤ i,j < m and 0 ≤ u,v < d fill the remaining positions as follows. Brackets [x] denote the residue in 0 through d−1.

    L(i,m+v)   = m + [2v−i]
    L(m+u,j)   = m + [2u+j]
    L(m+u,m+v) = r if r < m, otherwise m + [u+v],
                  where r = [v−u].

The first two rules complete the old rows and columns since doubling permutes residues modulo d. In each new row or column, r runs through all residues. The first m values give the old symbols. In new row u the omitted new symbols have residues [2u+r] for 0 ≤ r < m, supplied by the left block. In new column v they have residues [2v−r], supplied by the upper block. This proves the Latin property and leaves both subsquares intact.

<!-- page -->
## Two formulas for arbitrarily many cycles

Let c = 6m+9, p = c/3 and H = (c−1)/2. In each labeling use the first row for the nine-cycle and the second for each six-cycle, with 0 ≤ i < m. Include the edge joining the last label back to the first.

**Ordinary labels**

    2m+5, 2m+1, 5m+6, 2m+2, 5m+7, 2m+3, 6m+8, 2m+4, m
    i, 5m+8+i, 4m+4−2i, 4m+6+i, m+1+i, 4m+5−2i

**Modified labels**

    4m+3, 4m+6, 4m+4, m, 2m+2, 2m+1, 5m+7, 4m+5, 5m+8
    i, 5m+9+i, 4m+1−2i, 4m+7+i, m+1+i, 4m+2−2i

Both lists permute 0 through c−1. For adjacent labels u,v set y = u+v−H. The ordinary values of y are 0 through c−1. The modified values run from −2 through c with p−2, p−1 and p omitted. These identities follow by splitting the variable columns into intervals and the two interleaved parity classes. For example the ordinary six-cycle sums start at 5m+8, 9m+12, 8m+10, 5m+7, 5m+6 and 4m+5, with respective steps 2, −1, −1, 2, −1, −1. The modified six-cycle sums start at 5m+9, 9m+10, 8m+8, 5m+8, 5m+3 and 4m+2 with the same steps. In each case the fixed row supplies the remaining nine values. Lean proves all four set identities for every m ≥ 0. The target sets have size c, so there are no repeats.

At T = T₀−e write e = 3k+r, 0 ≤ r ≤ 2. For r = 0 use the ordinary labeling, for r = 1 the modified labeling, and for r = 2 replace every modified label u by c−1−u. Put T plus the chosen label at each cycle vertex. The singletons give the first c targets. Complementing sends y to c−1−y. With b = T+N−c−3k we have 2T+H = b−r, giving the following half-open intervals.

| r | Edge span | Missing triple |
|---|---|---|
| 0 | [b,b+c) | None |
| 1 | [b−3,b+c) | [b+p−3,b+p) |
| 2 | [b−3,b+c) | [b+2p−3,b+2p) |

The middle gap has length N−2c−3k, reduced by three for nonzero r. The top gap has length 3k. Both are nonnegative multiples of three. Split them into consecutive triples and include the missing triple if present. Assign one first value per anchor. Its two hidden neighbors give the next two values, which completes the interval.

<!-- page -->
## Odd expansions of the two tables

For a seed of side n, start t and support s, let d ≥ 3 be odd, W = d² and h = (W−1)/2. The [odd expansion](https://github.com/Digital-ZEL/open-math-agents/blob/792a32a21dd82bfd402f4211a201cdf55ccad443/research/twelve/PROOF.md) has side nd, start Wt−h and support Ws. It requires one or two occupied cells per line and at least one visible cell on each. These checks succeed precisely at t ≠ 0 on side 36 and t > 0 on side 37 among the stored rows.

Join visible cells that share a line. Their graph has degree at most two, so color greedily with three colors. For 0 ≤ i < W write i = du+v and set A = i−h, B = i for i ≤ h and B = i−W otherwise, C = −A−B. All three permute −h through h. For C the two branches give opposite parities. Replace each cell (x,y,z) of value w by copies at

    (dx+u, dy+v, dz+((u+v) mod d)).

Use Ww plus the color offset for visible cells and Ww for hidden ones. Values stay nonzero. Two residue coordinates determine the third. Thus the copies along one line use the same i, and their total offset is one color or the negative of the unused color. The W copies of every sum fill the interval of radius h about its multiple by W. These intervals meet end to end.

For 2s = N this attains the half-support bound. For the remaining eligible rows define δ = 27s+1−2t−39n². Substitution into the counting bound gives a second term Ws−⌊Wδ/27⌋. The half-support term, even with the odd correction, is smaller than Ws since W ≥ 9. Thus the expansion meets the bound exactly when Wδ < 27.

| Seed type | Side 36 | Side 37 | Sharp odd factors |
|---|---:|---:|---|
| 2s = N | 2,915 | 0 | All |
| δ = 0, 2s > N | 108 | 113 | All |
| δ = 1, 2s > N | 107 | 114 | 3 and 5 |
| δ = 2, 2s > N | 108 | 114 | 3 |

In particular, 3,136 rows attain the bound for every odd factor. Failure of this criterion makes no claim about optimality by other arguments.

<!-- page -->
## Five shifts from every zero-slack seed

Choose either row and any allowed index j. For every odd d ≥ 3 write W = d² and h = (W−1)/2 as before.

| Side n | Start t | Support s | Indices j |
|---|---|---|---|
| 36 | 986+27j | 1945+2j | 0 through 107 |
| 37 | 1061+27j | 2056+2j | 0 through 112 |

**Claim.** At side nd the minimum is Ws at each T = Wt−h−e for e in {0,3,6,9,12} and at its reflection.

The program `shift.py` checks the cycle and anchor incidences for all 221 rows. The c = 5N−9s cycle singletons give the lowest c targets and the cycle edges give the highest c. The remaining cells comprise anchors and their hidden neighbors of values 1 and 2.

Let M = WN and C = Wc. The identity 2t+3c = 2N+1 implies 2T+3C+2e = 2M+1. The same lower-bound argument as for the fourteen starts applies. Use the residue positions of the ordinary expansion. On cycle cells subtract e from the expanded value. The first C targets remain covered. Every edge loses 2e, leaving exactly the intervals

    [T+C,T+M−C−e)     and     [T+M−e,T+M).

Their lengths are L−e and e, where L = M−2C = 9W(2s−N) ≥ 81. As both lengths are multiples of three, use the first value of each triple for one anchor copy. Retain the hidden values 1 and 2 on all copies. This proves the claim.

### Why that particular method stops at five shifts

For 36 of the side-36 seeds and 37 of the side-37 seeds, C ≥ L. Keep these two uncovered intervals and the anchor incidences fixed. Each hidden offset of absolute value at most C stays in the same interval on all three of its lines, since crossing the gap requires at least C+1. Any larger offset must cross on all three lines in the same direction, since neither interval contains a difference larger than C.

Initially, counting each anchor three times gives a multiple of three in the upper interval. Each hidden cell changes that count by 0 or ±3. Hence e must be divisible by three, even allowing signed offsets. The explicit cycle labelings above change the uncovered intervals, which is why they can cover other shifts.

<!-- page -->
## Verification and formal scope

From this directory use Python 3.9 or newer with its standard library. The first four commands audit the evidence. The following commands export or check individual examples.

```sh
python3 -B audit.py
python3 -B verify.py
python3 -B bands.py
python3 -B check_lean.py
python3 -B verify.py 36 1100 --check Cube-36-1100.json
python3 -B verify.py 37 1034 --summary
python3 -B verify.py 37 -5140 > reflected.json
python3 -B bands.py 96 7277 --cells > side96.json
python3 -B bands.py 108 8843 --cells > side108-8843.json
python3 -B lift.py 37 1061 3
python3 -B shift.py 36 986 3 12 --cells > side108.json
```

For both d = 3 and d = 5 run `python3 -B families.py --expand d` and `python3 -B shift.py --audit d`, replacing d by its value. Together the tests rebuild 6,936 ordinary expansions and 2,210 shifted ones, counting unshifted choices in both groups. The band audit checks 22 tiles, 99 Latin squares and both labelings at 304 cycle counts. It rebuilds 73 bands including both signs, checking 2,044 arrays and 9,286,956 line sums per method.

### What Lean establishes

In the NumberCube namespace, `corrected_floor_lower` and `tail_minimum` give the general lower bound and the tails. Theorems `window36` and `window37` establish the exact minima for 1094 ≤ t ≤ 1108 and 1033 ≤ t ≤ 1048. Other finite starts use the independent computational checks.

`SixNine.label_sets` proves the two label and two edge-sum identities for all m ≥ 0. `SixNine.minimum` uses them and `ThreeGap.minimum` to prove minimality assuming the stated support and line incidences of the supplied array. The geometric construction uses the written argument and the checked tiles. The expansion bounds use `scaled_support_lower` and `shifted_lower`. The abstract divisibility lemma is `separated_count`.

The script `check_lean.py` compares 31 packed arrays and line orders with the tables and checks 18 saved replay records against source files, statements and manifests. It does not run Lean. The receipts apply to the reviewed sources relative to their installed imports.

<!-- page -->
## Fresh Lean replay

Use a scratch copy of `lean/` with Lean 4.33.1, Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. The cube-specific imports are included in source form. Run in Bash.

```bash
set -e
cd lean
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor \
    ScaledSupport Shifted Separated ThreeGap SixNine CycleBand \
    Band36Part{1..4} Window36 Band37Part{1..6} Window37
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
lean --stdin <<'LEAN'
import ScaledSupport
import Separated
import CycleBand
import Window36
import Window37
#print axioms NumberCube.scaled_support_lower
#print axioms NumberCube.shifted_lower
#print axioms NumberCube.separated_count
#print axioms NumberCube.ThreeGap.minimum
#print axioms NumberCube.SixNine.label_sets
#print axioms NumberCube.SixNine.minimum
#print axioms NumberCube.window36
#print axioms NumberCube.window37
LEAN
```

### Sources

The four core tiles with a nine-cycle and a six-cycle come from the [earlier tile library](https://github.com/Digital-ZEL/open-math-agents/blob/04e096521489d032c15fa671281b773798368d4d/research/staircase/tiles.json).

- [MathOverflow 162476, Number cubes with consecutive line sums](https://mathoverflow.net/questions/162476/)
- [Previous tables for sides 34 and 35 and four large examples](https://github.com/Digital-ZEL/open-math-agents/tree/04e096521489d032c15fa671281b773798368d4d/research/sides-34-35)
- [Earlier signed cube results and the odd expansion](https://github.com/Digital-ZEL/open-math-agents/tree/792a32a21dd82bfd402f4211a201cdf55ccad443/research)
