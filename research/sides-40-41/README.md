# Minimum support for signed integer cubes

**Exact tables for sides 40 and 41 and the complete range above half support on every even side from 18 onward**

28 December 2026

Fill an n × n × n cube with integers. The N = 3n² axis-parallel lines must have distinct sums a, a+1, …, a+N−1. Write s for the number of nonzero cells. We minimize s for a prescribed first sum a. The [original question](https://mathoverflow.net/questions/162476/) allows the first sum to vary and asks for existence.

> At side 40 the sums 1,215 through 6,014 require **2,402 nonzero cells**. At side 41 the sums 1,268 through 6,310 require **2,523**. In the latter case a geometric obstruction raises the elementary bound by one.

## Exact minima for every integer start

Negating every entry replaces a by 1−N−a and preserves support. Set t = max(a, 1−N−a) and F(x) = max(0, ⌊x⌋). All endpoints below are included.

| Side | Reflected start t | Minimum |
|---|---|---|
| 40 | −2,399 through 1,200 | 2,400 |
| 40 | 1,201 and above | 2,667 − F((9,610 − 2t)/27) |
| 41 | −2,521 through 0 | 2,521 |
| 41 | 1 through 1,267 | 2,522 |
| 41 | 1,268 | 2,523 |
| 41 | 1,269 and above | 2,802 − F((10,096 − 2t)/27) |

These are all original starts for the two highlighted minima.

| Side | Minimum | Negative starts | Positive starts |
|---|---:|---|---|
| 40 | 2,402 | −6,026 to −6,014 | 1,215 to 1,227 |
| 41 | 2,523 | −6,323 to −6,310 | 1,268 to 1,281 |

## An infinite family

For every even n ≥ 18 and every t > N/4 the counting bound on the next page is exact. On side 108, the thirteen starts 8,763–8,775 require 17,498 nonzero cells, filling the interval between the previously established minima 17,497 and 17,499. The general minimum at arbitrary n and a remains open.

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

Substitution gives the lower bounds in the table apart from one correction. At side 40 and t = 1215 we have R = 2390. Using 2401 cells would leave at least 2391 lines, which is impossible.

### The exception on side 41

Here N = 5043 and t = 1268. Suppose s = 2522. Then v ≥ 2520 and r ≥ 2517, while R = 2517. Equality forces exactly 2520 visible cells, two hidden cells on six distinct lines and exactly two occupied cells on every nonsingleton line. Since 2t+3r = 10087 = 2N+1, the comparison of sums is an equality too. The smallest 2517 targets must each be selected twice.

The other three visible cells are never selected. Each meets a hidden cell on both its nonsingleton lines. Two distinct cells can share at most one line, so all three must neighbor both hidden cells. Those hidden cells share no line, and a common neighbor requires them to differ in exactly two coordinates. Only the two other corners of that rectangle can neighbor both. This contradicts the required three and proves s ≥ 2523.

<!-- page -->
## Attaining both tables

Each compressed file, `side40.json.xz` or `side41.json.xz`, contains a JSON list of rows before the permanent tail. Each row is `[t, [[position, value], ...]]`. The position is n²x+ny+z for zero-based coordinates. Omitted cells are zero.

| Side | Stored t | Rows | Signed checks | Signed line sums |
|---|---|---:|---:|---:|
| 40 | −2,399 to 4,791 | 7,191 | 14,382 | 69,033,600 |
| 41 | −2,521 to 5,034 | 7,556 | 15,112 | 76,209,816 |
| Both | | 14,747 | 29,494 | 145,243,416 |

At the center of side 41 both signs yield the same start. Thus there are 29,493 distinct finite pairs of side and start. For each sign the dense verifier reconstructs the grid, evaluates all three families of slices and compares the sorted sums to the interval. It checks support and inverse ranges and rejects a wrong start and an altered entry.

An independent sparse verifier recomputes the lower bound directly from N and t, including the geometric correction. It accumulates three sums per occupied cell and checks 72,621,708 totals before reflection. Both programs check for missing rows and repeated cells.

### Infinite tails

The triples in `tails.json` give position, positive intercept v and slope d in {0,1}. Use b = 4792 for side 40 and b = 5035 for side 41. For t ≥ b use v+(t−b)d. The sums at b give the required interval. Every line has slope one, and every listed value stays positive. Hence every sum increases by t−b and support stays at the permanent bound, 2667 or 2802 respectively. Negation gives the other tails.

### Finding the arrays

Six groups of six coordinates on each axis and four or five shared coordinates supply starting layouts. Each layout describes cycles of cells and a set of additional cells called the frame. A 2400-cell cycle serves the nonzero starts through 1200 on side 40. On side 41 a 2521-cell cycle serves the negative reflected starts, and a path with 2518 vertices and four extra cells serves starts 1–1267.

After using the earlier formulas, the first upper-range layouts missed 24 and 229 starts respectively. Changing the Latin square and the diagonal that carries the shared lines helped. The new formulas directly supplied 105 of the remaining side-41 rows during the retries. The last gap at 2420 closed on the sixth layout. Verification uses the final arrays alone.

<!-- page -->
## Closing the gaps between consecutive minima

Put S = ⌈5N/9⌉. For each candidate support s < S define

    c = 5N−9s,     B = N−⌊3c/2⌋.

A band means the interval of positive starts with a given candidate minimum. The [previous result](https://github.com/Digital-ZEL/open-math-agents/tree/c033e3f512db0984c5c9740cd074a6a8c9e475d6/research/sides-38-39) provided fourteen starts B−13 through B for odd c in the range below. We now provide all thirteen starts B−12 through B for even c in that range. Negation supplies the reflections.

**Theorem.** Take n ≥ 18, set g = ⌊n/6⌋ and put b = 0 if 3 divides n, 6 otherwise. The minimum is s on its entire band whenever c = 5N−9s is positive and

- n is even and c ≤ N/2−9, or
- n is odd and c ≤ b+9+18(3g(g−1)+g−1).

These are every support N/2 < s < S on even sides and a terminal range of supports on odd sides. On consecutive supports c drops by 9. The resulting alternating bands are adjacent. For even n the first one starts at N/4+1. After the last band the [uniform tail theorem](https://github.com/Digital-ZEL/open-math-agents/tree/792a32a21dd82bfd402f4211a201cdf55ccad443/research) gives S. Thus the minimum throughout t > N/4 on even sides is

    ⌈(5N − max(0, ⌊(2N+1−2t)/3⌋))/9⌉.

| Side | c | Positive starts | Minimum |
|---|---:|---|---:|
| 41 | 1,716 | 2,457–2,469 | 2,611 |
| 108 | 17,487 | 8,749–8,762 | 17,497 |
| 108 | 17,478 | 8,763–8,775 | 17,498 |
| 108 | 17,469 | 8,776–8,789 | 17,499 |

### The lower bound on a band

For T = B−e we have 2T+3c = 2N+(c mod 2)−2e. With one fewer cell at least c+9 lines would remain, yet 2T+3(c+9) > 2N+1 for all e in the stated ranges. The rest of the construction treats even c.

<!-- page -->
## Building the cycles and the frame

A cycle vertex is alone on one line and shares each other line with one cycle neighbor. An anchor is alone on one line and shares each other line with one hidden cell. The hidden cells come in two classes. Every anchor meets one of each class and every hidden cell meets three anchors. These are all the lines. Thus c vertices require (N−2c)/3 anchors and 2(N−2c)/9 hidden cells. The support is

    c + 5(N−2c)/9 = (5N−c)/9 = s.

Here c is a multiple of six and all cycles have length six. Write n = 6g+h. Split each axis into g ordinary groups of six and h shared coordinates. Use a Latin square L of order g, placing a block on groups i, j, L(i,j). Each pair of groups determines the third.

### Shared coordinates

For h = 0 use addition modulo g. If h > 0 use a square with L(i,i) = i. At odd order take the average modulo g. For even order start with that square of order g−1. Replace the transversal (i,i+1) by the new symbol and place the displaced symbol at the end of its row and at the foot of its column. Put the new symbol in the new corner. The displaced symbols are distinct, and the old diagonal is unchanged.

Enlarge every diagonal block by the h shared coordinates. A hole of size h omits exactly the lines with both fixed coordinates shared. Lines with two ordinary coordinates are assigned by L. A shared and an ordinary coordinate determine a diagonal. The shared pairs are covered once, either in a separate cube or on the first diagonal.

### The tiles

The lists of positions in `tiles.json` and `cores.json` are finite certificates. The checker enumerates all required lines, compares all double lines with the cycle edges and anchor incidences, and verifies exactly one singleton per visible cell. Counts below are in units of 18 vertices, except where individual vertices are specified.

| Tile | Allowed counts |
|---|---|
| Ordinary side six | 0, 1 or 3 units |
| Diagonal with even hole h = 2, 4 | 0, 2+h or 3+h units |
| Diagonal with odd hole h | 0 or 1 unit |
| Core side 7, 10 or 11 | 6 vertices |
| Core side 9 | 0 vertices |
| Side-two pair | 6 vertices |

<!-- page -->
## Allocating the six-cycles

For Q ordinary positions, every total from 0 to 3Q except 3Q−1 is 3a+b with 0 ≤ b ≤ 2 and a+b ≤ Q. Use a full tiles and b one-unit tiles. When h = 0 we have Q = g². The missing total corresponds to s = N/2+2, treated below.

For h > 0 put Q = g(g−1). Use the following choices.

- For odd h put the core on the first diagonal, contributing b = 0 or 6 vertices according as h = 3 or h ≠ 3. Each of the remaining g−1 diagonals allows up to w = 1 unit. The maximum is b+18(3Q+g−1).
- For even h > 0 tile the shared cube separately with (h/2)² pairs using addition modulo h/2 on groups of two. Each of the g diagonals allows up to w = 3+h units. The total capacity is 6(h/2)²+18(3Q+gw) = N/2. The one case below this base, h = 4 and c = 6, uses the side-ten core and zero units elsewhere.

In each case subtract the base and call the number of units still needed j. Use w on as many diagonals as possible, stopping at ⌊j/w⌋, and zero on the others. The remainder is at most 3Q. If it is 3Q−1 then all available diagonals have been used, since w ≤ 7 and Q ≥ 6. Reduce one diagonal from w to w−1 and fill all Q ordinary positions. This proves the claimed range.

### The missing total for h = 0

Let k = n/2 ≥ 9. Use a Latin square on k pairs, with a subsquare of order four. To produce it, start with four rows of cyclic addition separately on sets of size 4 and k−4. Complete this Latin rectangle one row at a time. After r rows the bipartite graph joining columns to their missing symbols is (k−r)-regular. Counting edges gives Hall's condition, so a perfect matching supplies the next row.

Place a pair tile in every position. The subsquare's sixteen tiles fill all lines on three sets of eight coordinates. Keep the position (0,0) and replace the other fifteen tiles by the side-eight tile with a hole of size two and twelve six-cycles. Its omitted lines are exactly those at (0,0). This loses 18 vertices and gives c = N/2−18 as required.

<!-- page -->
## Three labelings for the thirteen starts

For c ≥ 18 set e = B−T = 3k+r with r in {0,1,2}. Write c = 6m+30−6r. First suppose m ≥ 0. For each six-cycle use one row of six labels. Each row closes back to its first entry. Use the fixed rows below, followed by m rows obtained from the indicated base by adding i times (1,1,−2,1,1,−2) for 0 ≤ i < m.

**Remainder zero**

    2m+13, m+2, 2m+11, m+3, 2m+9, 2m+7
    4m+8, 4m+23, 4m+10, 5m+28, 1, 5m+29
    4m+12, 4m+20, 4m+14, 4m+21, 4m+15, 5m+27
    0, 5m+24, 4m+16, 5m+25, 4m+18, 5m+26
    m+4, 4m+17, m+5, 4m+22, m+6, 4m+19
    Base    2, 5m+30, 4m+6, 4m+24, m+7, 4m+13

**Remainder one**

    4m+6, 4m+19, 4m+7, m+5, 4m+8, 5m+23
    4m+9, 4m+18, 4m+10, 0, 4m+11, 5m+21
    5m+22, 4m+12, m+2, 4m+16, m+1, 4m+14
    m+3, 4m+13, 5m+20, 4m+15, m+4, 4m+17
    Base    1, 5m+24, 4m+4, 4m+20, m+6, 4m+5

**Remainder two**

    2m+12, 5m+13, 2m+11, 2m+4, m+3, 6m+16
    6m+17, 2m+9, m, 2m+5, m+1, 2m+10
    m+2, 2m+6, 5m+14, 2m+7, 5m+15, 2m+8
    Base    0, 5m+16, 4m+12, 4m+13, m+4, 4m+11

Each labeling permutes the integers 0 through c−1. The adjacent sums cover the following half-open intervals with consecutive triples removed. Each entry in the last column starts one omitted triple.

| r | Adjacent sums before removing triples | Triple starts |
|---|---|---|
| 0 | [3m+12, 9m+45) | 4m+17 |
| 1 | [3m+7, 9m+37) | 4m+7, 5m+22 |
| 2 | [3m+5, 9m+29) | 4m+12, 7m+16 |

<!-- page -->
## Why the labels work

The variable labels in each column form an interval or a parity class. Adjacent sums have successive steps 2, −1, −1, 2, −1, −1 down the rows. For example, when r = 0 their initial values are 5m+32, 9m+36, 8m+30, 5m+31, 5m+20 and 4m+15. The two step-two columns interlace. Taking the union with the 30 fixed sums gives the first line of the table. The same interval calculation for all three cases is proved for every m ≥ 0 in `EvenSix.lean`. The sets each have c elements, so there are no repetitions.

### Three short lists

When m < 0 the only possibilities with c ≥ 18 are the following. The first two columns specify c and r. Vertical bars separate cycles. Each case omits one triple, starting at 9, 16 and 13 respectively.

    18  0   16 4 3 11 14 10 | 12 0 6 9 7 1 | 13 5 17 2 15 8
    18  1   14 5 6 16 11 12 | 0 7 1 8 2 13 | 15 9 3 17 4 10
    24  0   23 11 12 18 14 5 | 16 19 3 15 1 10
            20 13 7 2 22 9 | 0 21 6 4 8 17

In all cases, if there are p omitted triples, the adjacent sums before the omissions span [c/2+r−3p, 3c/2+r). This also follows by direct addition in the three short lists.

### From the labels to an array

Put T plus the assigned label at each cycle vertex. The singleton sums fill [T,T+c). Adding 2T to the adjacent sums, and using T = N−3c/2−3k−r, shows that the edges fill

    [T+N−c−3k−3p, T+N−3k)

except for the omitted triples translated by 2T. The middle gap has length N−2c−3k−3p and the top gap has length 3k. The former is nonnegative since N−2c ≥ 36, k ≤ 4 and p ≤ 2. Both lengths are divisible by three. Split the gaps into consecutive triples and include the omitted triples. Their number is exactly (N−2c)/3. Give each anchor the first value of its triple and assign the two hidden classes values 1 and 2. This fills every remaining target once.

<!-- page -->
## A single six-cycle

For c = 6 use labels 0, 2, 1, 5, 3, 4. As before, put T plus the label on each vertex. Relative to T, the singletons give 0 through 5. Set H = N−7−e. The edges give H through H+6 with H+3 omitted. The unused targets relative to T are

    [6,H)    together with    {H+3}    and    [N−e,N).

As before e = 3k+r. In the next display each pair (u,w) represents the triple H+u, H+u+1, H+u+w.

    r = 0    (−17,2) (−14,5) (−12,2) (−8,5) (−6,2) (−2,5)

    r = 1    (−25,2) (−22,2) (−19,10) (−17,2) (−14,4)
             (−12,4) (−7,10) (−5,4) (−3,10)

    r = 2    (−24,2) (−21,2) (−18,12) (−16,9) (−14,9)
             (−12,2) (−9,12) (−4,12) (−2,9)

Let u₀ be the first offset on the chosen row. Direct addition shows that these triples fill [H+u₀,H), the singleton H+3 and [N−e,N−e+r). The remaining two intervals [6,H+u₀) and [N−e+r,N) have nonnegative lengths divisible by three. Split both into consecutive triples, with w = 2.

### Assigning the hidden values

Each width w occurs a multiple of three times. This holds in the display, and the total number of triples is (N−12)/3 = n²−4, divisible by three since c = 6 implies 3 does not divide n. Thus the number of added triples is also divisible by three.

Give the first class of hidden cells value 1. Group triples of equal width in threes. Assign one group to each hidden cell in the second class, giving it value w. Its three lines identify the three anchors to use for that group. Each anchor occurs on exactly one such line. Give it T plus the first relative value of its assigned triple. Its singleton line and its two lines shared with hidden cells yield precisely the three requested sums. This completes the construction.

<!-- page -->
## Odd expansions of the two tables

For a seed of side n, start t and support s, let d ≥ 3 be odd, W = d² and h = (W−1)/2. The [odd expansion](https://github.com/Digital-ZEL/open-math-agents/blob/792a32a21dd82bfd402f4211a201cdf55ccad443/research/twelve/PROOF.md) has side nd, start Wt−h and support Ws. It requires one or two occupied cells per line and at least one visible cell on each. These checks succeed precisely at t ≠ 0 on side 40 and t > 0 on side 41 among the stored rows.

Join visible cells that share a line. Their graph has degree at most two, so color greedily with three colors. For 0 ≤ i < W write i = du+v and set A = i−h, B = i for i ≤ h and B = i−W otherwise, C = −A−B. All three permute −h through h. For C the two branches give opposite parities. Replace each cell (x,y,z) of value w by copies at

    (dx+u, dy+v, dz+((u+v) mod d)).

Use Ww plus the color offset for visible cells and Ww for hidden ones. Values stay nonzero. Two residue coordinates determine the third. Thus the copies along one line use the same i, and their total offset is one color or the negative of the unused color. The W copies of every sum fill the interval of radius h about its multiple by W. These intervals meet end to end.

For 2s = N this attains the half-support bound. For the remaining eligible rows define δ = 27s+1−2t−39n². Substitution into the counting bound gives a second term Ws−⌊Wδ/27⌋. The half-support term, even with the odd correction, is smaller than Ws since W ≥ 9. Thus the expansion meets the bound exactly when Wδ < 27.

| Seed type | Side 40 | Side 41 | Sharp odd factors |
|---|---:|---:|---|
| 2s = N | 3,599 | 0 | All |
| δ = 0, 2s > N | 133 | 139 | All |
| δ = 1, 2s > N | 133 | 140 | 3 and 5 |
| δ = 2, 2s > N | 133 | 140 | 3 |

In particular, 3,871 rows attain the bound for every odd factor. Failure of this criterion makes no claim about optimality by other arguments.

<!-- page -->
## Five shifts from every zero-slack seed

Choose either row and any allowed index j. For every odd d ≥ 3 write W = d² and h = (W−1)/2 as before.

| Side n | Start t | Support s | Indices j |
|---|---|---|---|
| 40 | 1214+27j | 2401+2j | 0 through 132 |
| 41 | 1295+27j | 2524+2j | 0 through 138 |

**Claim.** At side nd the minimum is Ws at each T = Wt−h−e for e in {0,3,6,9,12} and at its reflection.

The program `shift.py` checks the cycle and anchor incidences for all 272 rows. The c = 5N−9s cycle singletons give the lowest c targets and the cycle edges give the highest c. The remaining cells comprise anchors and their hidden neighbors of values 1 and 2.

Let M = WN and C = Wc. The identity 2t+3c = 2N+1 implies 2T+3C+2e = 2M+1. The same lower-bound argument as for the fourteen starts applies. Use the residue positions of the ordinary expansion. On cycle cells subtract e from the expanded value. The first C targets remain covered. Every edge loses 2e, leaving exactly the intervals

    [T+C,T+M−C−e)     and     [T+M−e,T+M).

Their lengths are L−e and e, where L = M−2C = 9W(2s−N) ≥ 81. As both lengths are multiples of three, use the first value of each triple for one anchor copy. Retain the hidden values 1 and 2 on all copies. This proves the claim.

### Why that particular method stops at five shifts

For 44 of the side-40 seeds and 46 of the side-41 seeds, C ≥ L. Keep these two uncovered intervals and the anchor incidences fixed. Each hidden offset of absolute value at most C stays in the same interval on all three of its lines, since crossing the gap requires at least C+1. Any larger offset must cross on all three lines in the same direction, since neither interval contains a difference larger than C.

Initially, counting each anchor three times gives a multiple of three in the upper interval. Each hidden cell changes that count by 0 or ±3. Hence e must be divisible by three, even allowing signed offsets. The explicit cycle labelings above change the uncovered intervals, which is why they can cover other shifts.

<!-- page -->
## Verification and scope

Use Python 3.9 or later with the standard library and lzma. Run from this directory. The independent sparse audit may use several gigabytes of memory.

```sh
python3 -B audit.py
python3 -B verify.py
python3 -B check_even.py
python3 -B bands.py
python3 -B check_layouts.py
python3 -B check_lean.py
```

To check an example, list all starts with a given minimum, or export an array, use these commands.

```sh
python3 -B verify.py 40 1215 --check Cube-40-1215.json
python3 -B verify.py 41 1268 --summary
python3 -B verify.py 41 -6310 > reflected.json
python3 -B bands.py 108 8762 --cells > left.json
python3 -B even.py 108 8763 --cells > middle.json
python3 -B bands.py 108 8789 --cells > right.json
python3 -B lift.py 41 1295 3
python3 -B shift.py 40 1214 3 12 --cells > side120.json
```

For d equal to 3 and 5 run `python3 -B families.py --expand d` and `python3 -B shift.py --audit d`, replacing d by its value. These rebuild 8,561 ordinary expansions and 2,720 shifted arrays, counting the unshifted choice in both groups.

The new construction checks cover 912 labeling cases, all incidences in 3,818 layouts on sides 18–54 and 114 full bands. The latter give 2,964 signed arrays and 21,488,688 sums per method. The earlier fourteen-start checks cover an additional 3,831 layouts and 3,668 signed arrays from 131 bands.

### Formal scope

In the NumberCube namespace, `corrected_floor_lower` and `tail_minimum` give the general bound and tails. The theorems `window40` and `window41` establish the exact minima for reflected starts 1214–1228 and 1267–1282. Other finite rows use computational certificates.

`EvenSix.label_sets` proves the six set identities. `EvenSix.minimum` proves optimality for the parametric rows given the specified support and line incidences. The geometric assembly, short lists and single six-cycle use written arguments with independent checks. The command `check_lean.py` compares 31 packed arrays, their line orders and 27 saved replay records with sources and manifests. It does not execute Lean. Each replay is relative to the installed imports.

<!-- page -->
## Fresh Lean replay

Use a scratch copy of `lean/` with Lean 4.33.1, Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. The cube-specific imports are included in source form. Run in Bash.

```bash
set -e
cd lean
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor \
    ScaledSupport Shifted Separated ThreeGap SixNine CycleBand \
    JoinCycles EvenSix EvenBand \
    Band40Part{1..8} Window40 Band41Part{1..8} Window41
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
lean --stdin <<'LEAN'
import ScaledSupport
import Separated
import CycleBand
import JoinCycles
import EvenBand
import Window40
import Window41
#print axioms NumberCube.scaled_support_lower
#print axioms NumberCube.shifted_lower
#print axioms NumberCube.separated_count
#print axioms NumberCube.ThreeGap.minimum
#print axioms NumberCube.SixNine.label_sets
#print axioms NumberCube.SixNine.minimum
#print axioms NumberCube.SixNine.join_identities
#print axioms NumberCube.EvenSix.label_sets
#print axioms NumberCube.EvenSix.minimum
#print axioms NumberCube.window40
#print axioms NumberCube.window41
LEAN
```

### Sources

- [MathOverflow 162476, Number cubes with consecutive line sums](https://mathoverflow.net/questions/162476/)
- [Earlier fourteen-start bands, tiles and tables for sides 38 and 39](https://github.com/Digital-ZEL/open-math-agents/tree/c033e3f512db0984c5c9740cd074a6a8c9e475d6/research/sides-38-39)
- [Earlier tile library and constructions used for the four additional cores](https://github.com/Digital-ZEL/open-math-agents/tree/04e096521489d032c15fa671281b773798368d4d/research/staircase)
- [General lower bounds, uniform tail and odd expansion](https://github.com/Digital-ZEL/open-math-agents/tree/792a32a21dd82bfd402f4211a201cdf55ccad443/research)
