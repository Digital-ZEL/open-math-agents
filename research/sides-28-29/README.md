# Minimum support on sides 28 and 29

**Signed integer cubes with a prescribed interval** · 28 December 2026

A signed integer array of side n has N = 3n² lines parallel to the coordinate axes. We require the sums on these lines to be the consecutive integers from a through a + N − 1, each exactly once. The support is the number of nonzero entries. The first sum a is prescribed and can be any integer. This is the interval variant of [MathOverflow 162476](https://mathoverflow.net/questions/162476/).

The minimum is **1,214** on side 28 for sums 1,100 through 3,451. On side 29, sums 638 through 3,160 require **1,263** nonzero cells. Both values are optimal among all signed integer fillings.

## Formula for every integer start

Negation carries a to 1 − N − a without changing support. Put t = max(a, 1 − N − a) and F(x) = max(0, ⌊x⌋).

| Side | Reflected start t | Minimum |
|---|---|---|
| 28 | −1,175 through 588 | 1,176 |
| 28 | 589 and above | 1,307 − F((4,714 − 2t)/27) |
| 29 | −1,261 through 0 | 1,261 |
| 29 | 1 through 637 | 1,262 |
| 29 | 638 | 1,263 |
| 29 | 639 and above | 1,402 − F((5,056 − 2t)/27) |

The two example minima occur on exactly these intervals of original starts, with endpoints included.

| Side | Minimum | Negative starts | Positive starts | Just below and above the positive interval |
|---|---:|---|---|---|
| 28 | 1,214 | −3,452 to −3,440 | 1,089 to 1,101 | 1,213 at 1,088 and 1,215 at 1,102 |
| 29 | 1,263 | −3,173 to −3,160 | 638 to 651 | 1,262 at 637 and 1,264 at 652 |

## Lower bound

Call a nonzero cell visible when it is the only nonzero entry on at least one of its three lines. A cell cannot be alone on two lines because the sums would be equal. Thus the number v of visible cells equals the number of singleton lines. Write s for the support.

At most one line can be empty. Counting incidences between nonzero cells and lines gives 3s ≥ 2(N − 1) − v. Since v ≤ s, we obtain s ≥ ⌊N/2⌋. For positive t, every line is occupied, so v ≥ 2N − 3s and s ≥ ⌈N/2⌉.

For t > 0, discard all singleton lines and all lines through any of the s − v hidden cells. The number r of surviving lines satisfies

    r ≥ N − v − 3(s − v) ≥ 5N − 9s.

Each remaining line contains at least two visible cells. Their values are distinct positive singleton sums. Select two per remaining line. Each visible cell can be selected at most twice. The total of the selected values is at least twice the sum of the r smallest targets and at most the sum of the r largest targets. The upper estimate holds even for signed arrays because every cell on a remaining line is visible, hence positive. When r > 0, this yields

    2(rt + r(r−1)/2) ≤ r(t+N−1) − r(r−1)/2,
    2t + 3r ≤ 2N + 1.

In particular, r ≤ max(0, ⌊(2N+1−2t)/3⌋). Substitute this into the first inequality and round the support up to an integer. Together with the half-support bound this gives the displayed table, with one exception treated below. For side 28 at t = 1100, r ≤ 835. A support of 1213 or less requires r ≥ 843, a contradiction.

### Why 1,262 cells fail on side 29 at t = 638

Here N = 2523. If s = 1262, then v ≥ 1260 and r ≥ 1257. The size bound gives r ≤ 1257, so all inequalities are tight. There are exactly 1260 visible cells, two hidden cells on six distinct lines, and exactly two occupied cells on every nonsingleton line. Equality in the sum comparison forces each of the 1257 smallest target values to occur twice among the selected cells.

The three other visible cells are never selected. Each must meet a hidden cell on both its nonsingleton lines. Distinct cells can share at most one line, so each of the three must neighbor both hidden cells. The hidden cells share no line. If they have a common neighbor they differ in exactly two coordinates, and their only possible common neighbors are the two other corners of that coordinate rectangle. Three are impossible. This proves s ≥ 1263.

## Constructions and checks

Each row of `side28.json` or `side29.json` is `[t, [[position, value], ...]]`. Position is n²x + ny + z in zero-based coordinates. All other cells are zero. The independent verifier fills a dense array, checks the support, sums every line in all three directions, sorts the results and compares them with the full interval. The arrays attain the lower bound in every row.

| Side | Stored t | Rows | Signed checks | Line sums checked |
|---|---|---:|---:|---:|
| 28 | −1,175 to 2,343 | 3,519 | 7,038 | 16,553,376 |
| 29 | −1,261 to 2,514 | 3,776 | 7,552 | 19,053,696 |
| Total | | 7,295 | 14,590 | 35,607,072 |

Both signs of the centered side-29 row have the same start, −1261. Thus 14,589 distinct finite (side, start) pairs were covered. The verifier rejects a changed start and a changed cell for every signed check.

**Both infinite tails.** Set b = 2344 for side 28 or b = 2515 for side 29. Each triple in `tails.json` specifies a position, a positive intercept v and a slope d equal to zero or one. At t ≥ b use v + (t − b)d. The intercepts give the required interval at b. Every line has total slope one. Every occupied cell stays nonzero, so support remains 1307 or 1402 and all sums increase by exactly t − b. This proves attainment for all larger t. Negation supplies the opposite tail.

**How the arrays were found.** Each axis has four groups of six coordinates, with four extra coordinates on side 28 or five on side 29. A Latin square assigns the third group to each pair of groups. The diagonal blocks share the extra coordinates, with pairs entirely in that shared set assigned once. Filling two-by-two Latin subsquares early and exchanging cells between parallel slices made longer cycles available for labeling. Searches along cycles and a path with fixed endpoints supplied singleton values and the required adjacent sums. Verification uses only the resulting arrays.

**Formal scope.** The two Lean theorems `NumberCube.window28` and `NumberCube.window29` prove the exact minimum for 1088 ≤ t ≤ 1102 and 637 ≤ t ≤ 652, respectively, including reflections. Their example corollaries are `NumberCube.side28_start1100` and `NumberCube.start638`. The 31 reflected starts use 12-bit entries and 12-bit line indices on both sides. The general lower bound is `NumberCube.corrected_floor_lower`. The other finite upper bounds use the explicit verified arrays. The all-start result is a computer-assisted proof.

## Which odd expansions attain the lower bound?

Take a stored row of side n, reflected start t and support s. Choose an odd integer m ≥ 3. Put W = m² and h = (W − 1)/2. The [odd-factor construction](https://github.com/Digital-ZEL/open-math-agents/blob/792a32a21dd82bfd402f4211a201cdf55ccad443/research/twelve/PROOF.md) below gives side nm, first sum Wt − h and support Ws whenever the geometry test passes. The reflected starts work as well. The test passes exactly for −1175 ≤ t ≤ −1 and 1 ≤ t ≤ 2343 on side 28, and 1 ≤ t ≤ 2514 on side 29, among these stored rows.

**A criterion.** If 2s = N, then the expansion attains the half-support lower bound. For every other eligible row define

    δ = 2N + 1 − 2t − 3(5N − 9s) = 27s + 1 − 2t − 39n².

The expansion matches the general lower bound exactly when **Wδ < 27**. Indeed these remaining rows have t > 0, 2s > N, 5N − 9s ≥ 0 and δ ≥ 0. At the expanded start, the upper bound on the number of surviving lines is

    ⌊(2WN + 1 − 2(Wt − h))/3⌋ = W(5N − 9s) + ⌊Wδ/3⌋.

Consequently the rounded second lower bound is Ws − ⌊Wδ/27⌋. The half-support term is strictly below Ws, since 2Ws − WN ≥ W ≥ 9. Even the extra unit at an odd-side exception cannot close that gap. This proves the criterion. The Lean theorem `NumberCube.scaled_support_lower` proves the sufficient lower bound under its scale and size hypotheses. The explicit expansion supplies attainment separately. When the criterion fails, another method might still prove optimality.

| Seed type | Side 28 | Side 29 | Odd factors m ≥ 3 attaining the bound |
|---|---:|---:|---|
| 2s = N | 1,763 | 0 | All |
| δ = 0, 2s > N | 65 | 69 | All |
| δ = 1, 2s > N | 65 | 70 | 3 and 5 |
| δ = 2, 2s > N | 65 | 70 | 3 |

Thus **1,897 seed rows give exact families for every odd factor**, counting a seed and its reflection once. At factor 3 there are 2,167 matches, and at factor 5 there are 2,032. All 4,199 of these expansions were constructed and checked. The half-support rows are exactly t = −1175 through −1 and 1 through 588 on side 28. The remaining infinite families are

| n | Integers j | t | s |
|---|---|---|---|
| 28 | 0 through 64 | 602 + 27j | 1177 + 2j |
| 29 | 0 through 68 | 665 + 27j | 1264 + 2j |

For example, side 84 at start 5414 needs exactly 10593 cells, and side 87 at 5981 needs exactly 11376. Side 87 at 5738 illustrates the limitation. Expanding the exceptional side-29 row gives 11367 cells, while the lower bound is 11358.

**Proof of the construction.** For the upper bound, check that every seed line has one or two occupied cells and at least one visible cell. Join visible cells sharing a line. Each has degree at most two, so the graph admits a greedy three-coloring. For 0 ≤ i < W write i = mu + v and put

    A = i − h,    B = i if i ≤ h and i − W otherwise,    C = −A − B.

A and B each run once through −h to h. For i ≤ h, C = h − 2i. For i > h, C = h + W − 2i. These two runs cover the two parities in the same interval. At position (mx+u, my+v, mz+((u+v) mod m)) place W times the original entry plus A, B or C according to its color. Hidden cells receive offset zero. All occupied cells remain nonzero. Any two of the three residues determine the third, so the W copies of a line receive the same index i across its occupied cells. The total offset is a permutation of −h through h, since the sum of any two different colors is the negative of the remaining one. The resulting consecutive intervals meet end to end. This proves attainment.

## A support theorem for all side lengths

There is a useful separation between the placement of cells and the assignment of values. The following theorem solves the placement question in the full range where the counting bound on surviving lines is nonnegative.

**Theorem.** Let n ≥ 2, N = 3n² and ⌈N/2⌉ ≤ s ≤ ⌊5N/9⌋. Except for (n,s) = (3,14), one can place exactly s occupied cells so that every line contains one or two of them, no cell is alone on more than one line, and no line joins two hidden cells. Such a placement has exactly 2N − 3s singleton lines, 4s − 2N hidden cells and **5N − 9s surviving lines**. It admits positive integer values at most 3N − 8 giving distinct line sums at most 6N − 16. Gaps are allowed in this last conclusion.

Thus the inequality r ≥ 5N − 9s cannot be improved using only these incidence conditions. Requiring the sums to be consecutive imposes further restrictions. The side-29 exception at 638 illustrates this distinction.

### Finite ingredients

The file `positions.json` lists cells by position n²x + ny + z. Its 301 complete templates cover all asserted sizes at n = 2 through 17. The checker verifies each directly, including every intermediate size at n = 6. These templates are extracted from the earlier cube tables and checked independently of their original labels.

For h = 0 through 5 there are two more templates on side 6 + h. They omit precisely the lines whose two fixed indices both lie in the first h coordinates. Every remaining line obeys the three conditions of the theorem. With M = 3((6 + h)² − h²) = 108 + 36h active lines, their sizes are M/2 = 54 + 18h and 5M/9 = 60 + 20h. The checker verifies these 12 templates and the omitted lines directly.

Here is a way to obtain the smaller partial templates. Split the six unshared indices into three pairs indexed by 0, 1, 2. Use the nine triples of pairs (i, j, i + j mod 3). For each fixed difference j − i mod 3, the triples use every pair once in each direction. Distribute the h shared indices among the three differences in groups of at most two. With no shared index, use a two-cube with two opposite corners removed. With one, use the side-three template with a one-index hole. With two, insert that pair in each of the three directions in turn, using a two-cube with opposite corners removed in each of those three blocks. These blocks cover all required index pairs exactly once. The archived templates include subsequent exchanges of cells that preserve the incidence conditions.

### Assembly for all n ≥ 18

Write n = 6m + h with 0 ≤ h ≤ 5 and m ≥ 3. Use m disjoint groups of six on each axis plus h shared coordinates. Choose an idempotent Latin square L of order m, so L(i,i) = i. At odd order use (i + j)/2 modulo m. At even order start with the odd square of order m − 1. The cells (i, i + 1) form a transversal disjoint from the diagonal. Replace them by a new symbol and move each old symbol to the new column in its row and the new row in its column. Put the new symbol in the final corner. This preserves the Latin and diagonal conditions.

For i ≠ j use a complete side-six template on groups (i, j, L(i,j)). On the diagonal, augment each group with the shared coordinates. Use a complete template on the first augmented group and a partial one on each of the other m − 1 groups. Each pair of fixed coordinates belongs to one block. The Latin square handles two unshared coordinates, the relevant diagonal handles a mixed pair, and the first diagonal owns every fully shared pair. Consequently every line takes all its occupied cells from one template, preserving visibility and the three conditions.

With every component at its smaller endpoint the total is ⌈N/2⌉. With every component at its larger endpoint it is ⌊5N/9⌋. Only the first diagonal block needs rounding. The m(m − 1) off-diagonal blocks allow every extra count from zero through R = 6m(m − 1) ≥ 36, since each allows 54 through 60 cells. Changing the first diagonal from its smaller to its larger endpoint adds at most 19. Changing any other diagonal adds 6 + 2h ≤ 16. Switch these diagonals in succession. The resulting integer intervals of width R overlap, so every support size between the two endpoints occurs.

For each placement 3s = 2N − v, where v is the number of singleton lines. The hidden cells occupy disjoint triples of lines, giving r = N − v − 3(s − v) = 5N − 9s, as claimed.

### The one exception

On side three every three-by-three slice must have one or two occupied cells per row and column. Exactly 102 of its 512 masks qualify. Of the ordered triples of qualifying masks, 50,787 have total support 14 and one or two cells on every line in the third direction. In every such triple some cell is alone on two lines. The exhaustive check in `layouts.py` tests these conditions directly. The stronger previously established theorem `NumberCube.three_nonzero` also rules out 14 cells for distinct nonzero line sums.

### Giving the lines distinct sums

Process the occupied cells in any order. Maintain the property that different sets of processed cells on two lines have different sums. Initially all sets are empty. At each cell three lines increase by the same new value. Pairs of lines that both change or both stay fixed preserve the property. Each pair with just one changing line forbids at most one value. There are 3(N − 3) such pairs, so some integer between 1 and 3(N − 3) + 1 works. Finally the line supports are distinct. Two different lines can share at most one cell, and equal singleton supports were excluded. There are at most two occupied cells per line, proving the asserted bound on the sums.

The new Lean theorem `NumberCube.bounded_distinct_labels` proves the labeling step for any finite set of lines where each point belongs to three lines and the line supports are distinct. The assembly argument above and the template checks establish the required geometry. Neither part asserts that these particular positive labels give a consecutive interval.

## Reproduction

From the extracted `cubes` folder use Python 3.9 or later. The scripts require only the standard library.

```sh
python3 -B verify.py
python3 -B verify.py 28 1100 --check Cube-28-1100.json
python3 -B verify.py 29 638 --summary
python3 -B verify.py 28 -3451 > reflected.json
python3 -B check_lean.py
python3 -B layouts.py
python3 -B layouts.py 30 1382 --positions > positions30.json
python3 -B families.py
python3 -B families.py --expand 3
python3 -B families.py --expand 5
python3 -B lift.py 29 665 3
```

The first command verifies both tables, tail certificates, inverse ranges and example files. The export format is `[[[x,y,z],value], ...]`. The Lean audit matches the 31 packed arrays and line orders, then checks the 13 recorded replays against their manifests, source hashes and statements. It does not invoke Lean. Twelve of the replays are new and the scaling theorem is carried over from the side-26 and side-27 work. The layout checker tests the finite templates, the exceptional case and 2,238 assembled supports. Its optional --distinct flag permits gaps. The default family audit checks geometry and counts and rebuilds all 134 zero-slack examples at factor three. The optional runs check all cases in the counts for factors three and five.

For a fresh Lean check, use a scratch copy of `lean/` with Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. The five shared sources are included from the [preceding research tree](https://github.com/Digital-ZEL/open-math-agents/tree/792a32a21dd82bfd402f4211a201cdf55ccad443/research). The receipts report replay relative to the installed imports. In Bash run

```bash
set -e
cd lean
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor DistinctLabels ScaledSupport Band28Part{1..5} Window28 Band29Part{1..4} Window29
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
printf 'import DistinctLabels\nimport ScaledSupport\nimport Window28\nimport Window29\n#print axioms NumberCube.bounded_distinct_labels\n#print axioms NumberCube.scaled_support_lower\n#print axioms NumberCube.window28\n#print axioms NumberCube.window29\n' | lean --stdin
```
