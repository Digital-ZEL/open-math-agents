# Minimum support for signed integer cubes

**Complete tables for sides 38 and 39, and a construction for every intermediate odd support on even sides from 18 onward**

28 December 2026

Place integers in an n × n × n array so the N = 3n² axis-parallel lines have distinct sums a, a+1, …, a+N−1. Let s count the nonzero cells. We minimize s with a prescribed. [MathOverflow 162476](https://mathoverflow.net/questions/162476/) asks for existence with a left free.

> At side 38 the sums 1,100 through 5,431 require **2,168 nonzero cells**. At side 39 the sums 1,148 through 5,710 require **2,283**. In the latter case the basic counting argument misses one cell.

## The answer for every integer start

Negation replaces a by 1−N−a and preserves support. Set t = max(a, 1−N−a) and F(x) = max(0, ⌊x⌋). All endpoints are included.

| Side | Reflected start t | Exact minimum |
|---|---|---|
| 38 | −2,165 through 1,083 | 2,166 |
| 38 | 1,084 and above | 2,407 − F((8,674 − 2t)/27) |
| 39 | −2,281 through 0 | 2,281 |
| 39 | 1 through 1,147 | 2,282 |
| 39 | 1,148 | 2,283 |
| 39 | 1,149 and above | 2,535 − F((9,127 − 2t)/27) |

The two example minima occur at exactly the following original starts.

| Side | Minimum | Negative starts | Positive starts |
|---|---:|---|---|
| 38 | 2,168 | −5,441 to −5,429 | 1,098 to 1,110 |
| 39 | 2,283 | −5,723 to −5,710 | 1,148 to 1,161 |

## A result for infinitely many sides

For every even n ≥ 18 and every odd integer s strictly between N/2 and ⌈5N/9⌉, we give fourteen consecutive positive starts and their reflections for which s is optimal. For example, at side 108 the intervals of starts 8,749–8,762 and 8,776–8,789 have respective minima 17,497 and 17,499. The general minimum for arbitrary n and a remains open.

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

Substitution gives the stated lower bounds except for one correction. At side 38 and t = 1100, for example, R = 2155. A support of 2167 would leave at least 2157 lines, which is impossible.

### The exception on side 39

Here N = 4563 and t = 1148. Suppose s = 2282. Then v ≥ 2280 and r ≥ 2277, while R = 2277. Equality forces exactly 2280 visible cells, two hidden cells on six distinct lines and exactly two occupied cells on each nonsingleton line. Since 2t+3r = 9127 = 2N+1, the comparison of sums is also an equality. The smallest 2277 targets must each be selected twice.

The other three visible cells are never selected. Each must meet a hidden cell on each of its two nonsingleton lines. Two distinct cells share at most one line, so all three must neighbor both hidden cells. Those hidden cells share no line. To have any common neighbor they must differ in exactly two coordinates. Only the two other corners of the rectangle can neighbor both. This contradicts the required three and proves s ≥ 2283.

<!-- page -->
## Attaining the complete tables

The XZ-compressed files `side38.json.xz` and `side39.json.xz` each contain a JSON list with one row per reflected start before the permanent tail. Each row is `[t, [[position, value], ...]]`, where position is n²x+ny+z with zero-based coordinates. All omitted cells are zero.

| Side | Stored t | Rows | Signed checks | Line sums |
|---|---|---:|---:|---:|
| 38 | −2,165 to 4,323 | 6,489 | 12,978 | 56,220,696 |
| 39 | −2,281 to 4,550 | 6,832 | 13,664 | 62,348,832 |
| Both | | 13,321 | 26,642 | 118,569,528 |

At the center of side 39 both signs have the same start, so this gives 26,641 distinct finite pairs of side and start. The dense verifier constructs each array, takes slices in all three directions and compares the sorted sums with the full interval. It checks the support and inverse ranges. For each signed array it also rejects a wrong start and an altered nonzero entry.

The independent sparse verifier computes the lower bound directly from N and t, with the odd-side correction. It adds each occupied cell to three totals and checks 59,284,764 line sums before reflection. Both verifiers check for missing cases and repeated cells.

### Infinite tails

The triples in `tails.json` give a position, positive intercept v and slope d in {0,1}. Use b = 4324 for side 38 and b = 4551 for side 39. For t ≥ b fill the listed cells with v+(t−b)d. At b the sums give the required interval. Each line has slope one and no listed entry becomes zero. Thus every sum increases by t−b and the support stays at 2407 or 2535, the permanent lower bound. Negation supplies the opposite tails.

### Finding the witnesses

Six groups of six coordinates on each axis and two or three shared coordinates give the starting blocks. We varied the Latin square and the block carrying the shared lines. The first upper-range searches missed 623 and 322 cases respectively. After retries only side 39 at 2491 remained. The formula at index 76 with shift 7 gives its 2,382 cells.

For side 39 a 2,281-cell cycle serves the negative starts and a 2,278-cell path with four extra cells serves starts 1 through 1147. The searches near zero needed to keep more of the smallest labels fixed at starts −41 on side 38 and −47 and −48 on side 39. The final checks use only the arrays.

<!-- page -->
## Fourteen starts for each odd support

**Theorem.** Let n ≥ 18 be even. For any odd integer s with N/2 < s < ⌈5N/9⌉, put

    c = 5N−9s,     T₀ = N−⌊3c/2⌋.

The minimum is s at every start T₀−13 through T₀ and at each reflection. These fourteen positive starts form one band. Successive bands are 27 apart. For all these sides N/2 is even, and c is odd and divisible by three.

### Indexing the bands

Write n = 6g+h with 0 ≤ h < 6. Put c₀ = 9 for multiples of three and 15 otherwise. Choose c = c₀+18j. For even sides the full range is

    0 ≤ j ≤ J = (N/2−9−c₀)/18.

Indeed the largest eligible odd s gives c₀, and s = N/2+1 gives c = N/2−9. The [earlier construction](https://github.com/Digital-ZEL/open-math-agents/tree/1b7026d1a5a11a9017fc93e81aba36806cbef1f4/research/sides-36-37) stopped at s−N/2 equal to 5, 9 or 15 for h equal to 0, 2 or 4. This extends those three cases by 2, 4 and 7 bands respectively. On odd sides we retain the earlier range 0 ≤ j ≤ 3(g²−g)+g−1 and s = (5N−c)/9.

| Side | j | Positive starts | Minimum |
|---|---:|---|---:|
| 38 | 119 | 1,084 to 1,097 | 2,167 |
| 39 | 76 | 2,485 to 2,498 | 2,382 |
| 40 | 132 | 1,201 to 1,214 | 2,401 |
| 108 | 971 | 8,749 to 8,762 | 17,497 |
| 108 | 970 | 8,776 to 8,789 | 17,499 |

### Minimality

In all cases N−2c ≥ 18. For odd residues h = 1, 3, 5 the smallest values are 108g+9, 180g+45 and 252g+81. Thus T₀−13 is positive. We have 2T₀+3c = 2N+1. For T = T₀−e with 0 ≤ e ≤ 13, using one fewer cell would leave at least c+9 lines, contradicting

    2T+3(c+9) = 2N+1+27−2e > 2N+1.

We next construct the required incidences and assign values to realize the bound.

<!-- page -->
## Cycles, anchors and Latin squares

A cycle vertex has one line to itself and shares its other two lines with its cycle neighbors. An anchor also has one singleton line. On its two remaining lines it meets hidden cells with values 1 and 2, one of each. Each hidden cell meets three anchors. These are all the lines. For c cycle vertices this requires (N−2c)/3 anchors and 2(N−2c)/9 hidden cells. The support is therefore

    c + 5(N−2c)/9 = (5N−c)/9 = s.

The verifier checks all 24 layouts in `tiles.json` against these rules. A hole of size h excludes exactly the lines whose two fixed coordinates both lie among the first h positions.

| Tile | Side | Hole | Cycles |
|---|---:|---:|---|
| Pair | 2 | 0 | One six |
| Empty, nine, three, full | 6 | 0 | None, one nine, three sixes, nine sixes |
| Long | 6 | 0 | One 45 |
| Repair | 10 | 0 | One nine and nineteen sixes |
| Core | 6+h | 0 | One nine, also one six unless h = 3 |
| Holed | 6+h | h | None |
| Partial, odd h | 6+h | h | Three sixes |
| Partial or dense, even h > 0 | 6+h | h | 6+3h or 9+3h sixes |

### Why a Latin square works

Split each axis into groups of equal size. For each row i and column j of a Latin square use the block of groups i, j and L(i,j). Any fixed pair of groups determines the third, so each line belongs to exactly one block.

A Latin subsquare of order b uses b row groups, b column groups and b symbol groups. Its blocks therefore cover exactly the lines belonging to the product of these three larger coordinate sets. We can replace all b² blocks by a single larger tile. Subsquare replacements on disjoint sets of positions do not share lines, even if they share a set of row groups or symbols.

We first use groups of two to reach the lowest odd increments. Groups of six handle the remaining bands and the odd sides.

<!-- page -->
## The first seven odd increments

Put d = s−N/2 and k = n/2 ≥ 9. Filling a Latin square of order k with pair tiles gives k² six-cycles and N/2 cycle vertices. We need to remove exactly 9d cycle vertices. Replacing a subsquare of order three by the long, nine, three or empty tile removes 9, 45, 36 or 54 vertices respectively. The order-five repair replaces 150 vertices by 123.

| d | Replacements | Vertices removed |
|---:|---|---:|
| 1 | Long | 9 |
| 3 | Repair, for k ≥ 10 | 27 |
| 5 | Nine | 45 |
| 7 | Long and empty | 63 |
| 9 | Nine and three | 81 |
| 11 | Nine and empty | 99 |
| 13 | Nine and two three tiles | 117 |

Use the last three rows only for h = 4. Thus k ≥ 11 in those rows. Each pattern leaves one 9- or 45-cycle and otherwise only six-cycles.

### Completing the required subsquares

To place b side-six tiles, use the first three rows. Divide the columns and symbols into b triples and one remaining group. On each group use the first three rows of its cyclic addition table. The remainder is empty or has size at least three except at k = 11 with b = 3. For that case use the six-row rectangle `rect11`. Write A, B, C for the consecutive triples starting at 0, 3, 6. Its three subsquares have row, column and symbol sets (A,A,A), (A,B,B) and (B,C,A). For the repair tile use five rows with group sizes 5 and k−5.

Every resulting Latin rectangle extends to a Latin square. After r complete rows, join each column to the symbols missing in it. This bipartite graph is (k−r)-regular on both sides. When r < k, counting edges from any set of columns proves Hall's condition, so a perfect matching gives another row. Repeat to completion.

### The case k = 9 and d = 3

In `latin9` use subsquares with row, column and symbol sets {0,4,5} and {0,1,2,3}. Put the long tile in the first. Put the side-eight partial tile in the second with its hole over their shared position (0,0). It replaces fifteen pair tiles by twelve six-cycles. The total loss is 9+18 = 27 vertices.

<!-- page -->
## The remaining bands

For even sides use this part for d ≥ 9 when h = 0 or 2, and d ≥ 15 when h = 4. For odd sides it applies throughout the stated range.

Split each axis into g groups of six and h shared coordinates. A Latin square of order g specifies a block for each row and column, with their symbol as third group. For h = 0 use addition modulo g. For h > 0 choose a square with symbol i at (i,i). At odd order take the average modulo g. At even order start with the odd square of order g−1. Replace the transversal (i,i+1) by a new symbol and put each displaced symbol in its row in the new column and in its column in the new row. Put the new symbol in the new corner. The displaced symbols are distinct and the old diagonal is unchanged.

For h > 0 add the shared coordinates to every diagonal block. Place the core on the first diagonal and tiles with holes on the others. Two ordinary fixed coordinates determine the third group uniquely. A shared and an ordinary coordinate determine a diagonal. Two shared coordinates occur together only in the core's line set. For h = 0 put one nine tile in any block. This accounts for c₀ vertices.

### Allocating the remaining cycles

Count in units of three six-cycles, or 18 vertices. The Q ordinary blocks left over each allow 0, 1 or 3 units, with Q = g²−1 for h = 0 and Q = g²−g otherwise. Every total from 0 to 3Q except 3Q−1 is 3q+r with 0 ≤ r ≤ 2 and q+r ≤ Q. Use q full tiles and r three-cycle tiles.

For h > 0 the other g−1 diagonals each allow 0, w−1 or w units, where w is 1 for odd h and 3+h otherwise. Use w on u = min(g−1,⌊j/w⌋) diagonals and zero on the rest. The remainder is at most 3Q since j ≤ 3Q+(g−1)w and w ≤ 7. If it equals 3Q−1, then u = g−1. Reduce one diagonal by one unit and fill all Q ordinary blocks. This handles every required j for h > 0.

For clarity, the maximum j available from these block capacities is 3Q for h = 0 and 3Q+(g−1)w otherwise. Substitution gives d = 5, 9 and 15 at capacity for h = 0, 2 and 4. In the first case we only use d ≥ 9, so j ≤ 3Q−2 and the unavailable total 3Q−1 never occurs. For odd h the capacity is precisely the upper index stated above.

The construction on this page leaves one nine-cycle and m = (c−9)/6 six-cycles. The same labels will also work on the new 45-cycle layouts after a rearrangement.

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

The middle gap has length N−2c−3k, reduced by three for nonzero r. The top gap has length 3k. Both are nonnegative multiples of three since N−2c ≥ 18 and 3k ≤ 12. Split them into consecutive triples and include the missing triple if present. Assign one first value per anchor. Its two hidden neighbors give the next two values, which completes the interval.

<!-- page -->
## Joining cycles without changing the sums

The formulas work with one cycle of length 9+6q and m−q six-cycles for every 0 ≤ q ≤ m. For the long tile take q = 6. Write H for the nine labels and (Aᵢ,Bᵢ,Cᵢ,Dᵢ,Eᵢ,Fᵢ) for the six labels of row i. All indices begin at zero.

When q > 0 replace H and the last q rows by a single cyclic list in the following order.

1. For i increasing from m−q to m−1, append Aᵢ,Cᵢ,Bᵢ.
2. Append the entries of H in order 8,7,6,5,4,3,2,0,1 for ordinary labels or 3,2,1,0,8,7,6,4,5 for modified labels.
3. For i decreasing from m−1 to m−q, append Dᵢ,Fᵢ,Eᵢ. Interchange the last two entries of the whole list.

This uses the same labels once each. For q = 1, the new fifteen edge sums equal the old nine and six edge sums as a multiset. One short way to check the substitution is to number the old edges 0 through 14, listing the nine first. Edge i starts at entry i within each row, with the six edges numbered from 9. The new edge sums occur in these old positions in order.

    Ordinary    8,10,1,7,6,5,4,3,2,11,0,9,12,13,14
    Modified    3,10,5,2,1,0,8,7,6,11,4,9,12,13,14

### Adding one more six-cycle

Let A,…,F be the next row j and a,…,f the already joined row j+1. The previous long cycle starts at a and ends with d,e,f. After the insertion the internal order ends with d,f,e,D,E,F and the new beginning is A,C,B,a. Only four edge sums have to be replaced.

| Removed | Inserted with the same sum |
|---|---|
| d+e | B+a |
| f+a | A+C |
| A+B | e+D |
| C+D | d+f |

Indeed a=A+1, d=D+1, e=E+1 and f=F−2. Both formulas have F=C+1 and A+B=D+E+1. This proves the four identities and hence the induction. Complementing all labels preserves the result. Lean checks the initial and local identities in `JoinCycles.lean` by summing an arbitrary test function over the lists. Point indicators give the multiplicities.

<!-- page -->
## Odd expansions of the two tables

For a seed of side n, start t and support s, let d ≥ 3 be odd, W = d² and h = (W−1)/2. The [odd expansion](https://github.com/Digital-ZEL/open-math-agents/blob/792a32a21dd82bfd402f4211a201cdf55ccad443/research/twelve/PROOF.md) has side nd, start Wt−h and support Ws. It requires one or two occupied cells per line and at least one visible cell on each. These checks succeed precisely at t ≠ 0 on side 38 and t > 0 on side 39 among the stored rows.

Join visible cells that share a line. Their graph has degree at most two, so color greedily with three colors. For 0 ≤ i < W write i = du+v and set A = i−h, B = i for i ≤ h and B = i−W otherwise, C = −A−B. All three permute −h through h. For C the two branches give opposite parities. Replace each cell (x,y,z) of value w by copies at

    (dx+u, dy+v, dz+((u+v) mod d)).

Use Ww plus the color offset for visible cells and Ww for hidden ones. Values stay nonzero. Two residue coordinates determine the third. Thus the copies along one line use the same i, and their total offset is one color or the negative of the unused color. The W copies of every sum fill the interval of radius h about its multiple by W. These intervals meet end to end.

For 2s = N this attains the half-support bound. For the remaining eligible rows define δ = 27s+1−2t−39n². Substitution into the counting bound gives a second term Ws−⌊Wδ/27⌋. The half-support term, even with the odd correction, is smaller than Ws since W ≥ 9. Thus the expansion meets the bound exactly when Wδ < 27.

| Seed type | Side 38 | Side 39 | Sharp odd factors |
|---|---:|---:|---|
| 2s = N | 3,248 | 0 | All |
| δ = 0, 2s > N | 120 | 126 | All |
| δ = 1, 2s > N | 120 | 126 | 3 and 5 |
| δ = 2, 2s > N | 120 | 127 | 3 |

In particular, 3,494 rows attain the bound for every odd factor. Failure of this criterion makes no claim about optimality by other arguments.

<!-- page -->
## Five shifts from every zero-slack seed

Choose either row and any allowed index j. For every odd d ≥ 3 write W = d² and h = (W−1)/2 as before.

| Side n | Start t | Support s | Indices j |
|---|---|---|---|
| 38 | 1097+27j | 2167+2j | 0 through 119 |
| 39 | 1175+27j | 2284+2j | 0 through 125 |

**Claim.** At side nd the minimum is Ws at each T = Wt−h−e for e in {0,3,6,9,12} and at its reflection.

The program `shift.py` checks the cycle and anchor incidences for all 246 rows. The c = 5N−9s cycle singletons give the lowest c targets and the cycle edges give the highest c. The remaining cells comprise anchors and their hidden neighbors of values 1 and 2.

Let M = WN and C = Wc. The identity 2t+3c = 2N+1 implies 2T+3C+2e = 2M+1. The same lower-bound argument as for the fourteen starts applies. Use the residue positions of the ordinary expansion. On cycle cells subtract e from the expanded value. The first C targets remain covered. Every edge loses 2e, leaving exactly the intervals

    [T+C,T+M−C−e)     and     [T+M−e,T+M).

Their lengths are L−e and e, where L = M−2C = 9W(2s−N) ≥ 81. As both lengths are multiples of three, use the first value of each triple for one anchor copy. Retain the hidden values 1 and 2 on all copies. This proves the claim.

### Why that particular method stops at five shifts

For 40 of the side-38 seeds and 42 of the side-39 seeds, C ≥ L. Keep these two uncovered intervals and the anchor incidences fixed. Each hidden offset of absolute value at most C stays in the same interval on all three of its lines, since crossing the gap requires at least C+1. Any larger offset must cross on all three lines in the same direction, since neither interval contains a difference larger than C.

Initially, counting each anchor three times gives a multiple of three in the upper interval. Each hidden cell changes that count by 0 or ±3. Hence e must be divisible by three, even allowing signed offsets. The explicit cycle labelings above change the uncovered intervals, which is why they can cover other shifts.

<!-- page -->
## Verification and formal scope

Run from this directory with Python 3.9 or newer and its standard library, including lzma. The checks below read the saved evidence. Loading an entire table can take several gigabytes of memory.

```sh
python3 -B audit.py
python3 -B verify.py
python3 -B bands.py
python3 -B check_layouts.py
python3 -B check_lean.py
```

To check, reconstruct or export individual arrays, use the following commands.

```sh
python3 -B verify.py 38 1100 --check Cube-38-1100.json
python3 -B verify.py 39 1148 --summary
python3 -B verify.py 39 -5710 > reflected.json
python3 -B bands.py 108 8762 --cells > long.json
python3 -B bands.py 108 8789 --cells > repair.json
python3 -B lift.py 39 1175 3
python3 -B shift.py 38 1097 3 12 --cells > side114.json
```

For d equal to 3 and 5 run `python3 -B families.py --expand d` and `python3 -B shift.py --audit d`, replacing d by its value. These tests reconstruct 7,727 ordinary expansions and 2,460 shifted arrays, counting unshifted cases in both groups.

The band checks cover 24 tiles, 4,352 labelings, every incidence in 3,831 complete layouts on sides 18 through 54 and 131 full bands. The latter yield 3,668 signed arrays and 22,492,176 line sums per method.

### What Lean establishes

In the NumberCube namespace, `corrected_floor_lower` and `tail_minimum` give the lower bound and tails. The theorems `window38` and `window39` establish the exact minima for reflected starts 1097–1111 and 1147–1162. All other finite rows rely on direct computation.

`SixNine.label_sets` proves the four label identities. `SixNine.join_identities` gives the initial join and the four local equalities as multiset identities. `SixNine.minimum` proves optimality under support and line-incidence hypotheses. The induction and geometric assembly are written proofs. The expansion arguments use `scaled_support_lower`, `shifted_lower` and `separated_count`.

The command `check_lean.py` checks the 31 packed arrays, their line orders and 25 saved replay records against sources and manifests. It does not run Lean. Each replay record is relative to the installed imports.

<!-- page -->
## Fresh Lean replay

Use a scratch copy of `lean/` with Lean 4.33.1, Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. The cube-specific imports are included in source form. Run in Bash.

```bash
set -e
cd lean
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor \
    ScaledSupport Shifted Separated ThreeGap SixNine CycleBand \
    JoinCycles Band38Part{1..8} Window38 Band39Part{1..8} Window39
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
lean --stdin <<'LEAN'
import ScaledSupport
import Separated
import CycleBand
import JoinCycles
import Window38
import Window39
#print axioms NumberCube.scaled_support_lower
#print axioms NumberCube.shifted_lower
#print axioms NumberCube.separated_count
#print axioms NumberCube.ThreeGap.minimum
#print axioms NumberCube.SixNine.label_sets
#print axioms NumberCube.SixNine.minimum
#print axioms NumberCube.SixNine.join_identities
#print axioms NumberCube.window38
#print axioms NumberCube.window39
LEAN
```

### Sources

The four core tiles with a nine-cycle and a six-cycle come from the [earlier tile library](https://github.com/Digital-ZEL/open-math-agents/blob/04e096521489d032c15fa671281b773798368d4d/research/staircase/tiles.json).

- [MathOverflow 162476, Number cubes with consecutive line sums](https://mathoverflow.net/questions/162476/)
- [Previous tables for sides 36 and 37, cycle formulas and tiles](https://github.com/Digital-ZEL/open-math-agents/tree/1b7026d1a5a11a9017fc93e81aba36806cbef1f4/research/sides-36-37)
- [Earlier signed cube results and the odd expansion](https://github.com/Digital-ZEL/open-math-agents/tree/792a32a21dd82bfd402f4211a201cdf55ccad443/research)
