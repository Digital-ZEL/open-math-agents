# Minimum support on sides 26 and 27

**Signed integer cubes with a prescribed interval** · 28 December 2026

A signed integer array of side n has N = 3n² lines parallel to the coordinate axes. We require the sums on these lines to be the consecutive integers from a through a + N − 1, each exactly once. The support is the number of nonzero entries. The first sum a is prescribed and can be any integer. This is the interval variant of [MathOverflow 162476](https://mathoverflow.net/questions/162476/).

The minimum is **1,058** on side 26 for sums 1,100 through 3,127. On side 27, sums 554 through 2,740 require **1,095** nonzero cells. Both values are optimal among all signed integer fillings.

## Formula for every integer start

Negation carries a to 1 − N − a without changing support. Put t = max(a, 1 − N − a) and F(x) = max(0, ⌊x⌋).

| Side | Reflected start t | Minimum |
|---|---|---|
| 26 | −1,013 through 507 | 1,014 |
| 26 | 508 and above | 1,127 − F((4,066 − 2t)/27) |
| 27 | −1,093 through 0 | 1,093 |
| 27 | 1 through 553 | 1,094 |
| 27 | 554 | 1,095 |
| 27 | 555 and above | 1,215 − F((4,375 − 2t)/27) |

The two example minima occur on exactly these intervals of original starts, with endpoints included.

| Side | Minimum | Negative starts | Positive starts | Just below and above the positive interval |
|---|---:|---|---|---|
| 26 | 1,058 | −3,128 to −3,116 | 1,089 to 1,101 | 1,057 at 1,088 and 1,059 at 1,102 |
| 27 | 1,095 | −2,753 to −2,740 | 554 to 567 | 1,094 at 553 and 1,096 at 568 |

## Lower bound

Call a nonzero cell visible when it is the only nonzero entry on at least one of its three lines. A cell cannot be alone on two lines because the sums would be equal. Thus the number v of visible cells equals the number of singleton lines. Write s for the support.

At most one line can be empty. Counting incidences between nonzero cells and lines gives 3s ≥ 2(N − 1) − v. Since v ≤ s, we obtain s ≥ ⌊N/2⌋. For positive t, every line is occupied, so v ≥ 2N − 3s and s ≥ ⌈N/2⌉.

For t > 0, discard all singleton lines and all lines through any of the s − v hidden cells. The number r of surviving lines satisfies

    r ≥ N − v − 3(s − v) ≥ 5N − 9s.

Each remaining line contains at least two visible cells. Their values are distinct positive singleton sums. Select two per remaining line. Each visible cell can be selected at most twice. The total of the selected values is at least twice the sum of the r smallest targets and at most the sum of the r largest targets. The upper estimate holds even for signed arrays because every cell on a remaining line is visible, hence positive. When r > 0, this yields

    2(rt + r(r−1)/2) ≤ r(t+N−1) − r(r−1)/2,
    2t + 3r ≤ 2N + 1.

In particular, r ≤ max(0, ⌊(2N+1−2t)/3⌋). Substitute this into the first inequality and round the support up to an integer. Together with the half-support bound this gives the displayed table, with one exception treated below. For side 26 at t = 1100, r ≤ 619. A support of 1057 or less requires r ≥ 627, a contradiction.

### Why 1,094 cells fail on side 27 at t = 554

Here N = 2187. If s = 1094, then v ≥ 1092 and r ≥ 1089. The size bound gives r ≤ 1089, so all inequalities are tight. There are exactly 1092 visible cells, two hidden cells on six distinct lines, and exactly two occupied cells on every nonsingleton line. Equality in the sum comparison forces each of the 1089 smallest target values to occur twice among the selected cells.

The three other visible cells are never selected. Each must meet a hidden cell on both its nonsingleton lines. Distinct cells can share at most one line, so each of the three must neighbor both hidden cells. The hidden cells share no line. If they have a common neighbor they differ in exactly two coordinates, and their only possible common neighbors are the two other corners of that coordinate rectangle. Three are impossible. This proves s ≥ 1095.

## Constructions and checks

Each row of `side26.json` or `side27.json` is `[t, [[position, value], ...]]`. Position is n²x + ny + z in zero-based coordinates. All other cells are zero. The independent verifier fills a dense array, checks the support, sums every line in all three directions, sorts the results and compares them with the full interval. The arrays attain the lower bound in every row.

| Side | Stored t | Rows | Signed checks | Line sums checked |
|---|---|---:|---:|---:|
| 26 | −1,013 to 2,019 | 3,033 | 6,066 | 12,301,848 |
| 27 | −1,093 to 2,174 | 3,268 | 6,536 | 14,294,232 |
| Total | | 6,301 | 12,602 | 26,596,080 |

Both signs of the centered side-27 row have the same start, −1093. Thus 12,601 distinct finite (side, start) pairs were covered. The verifier rejects a changed start and a changed cell for every signed check.

**Both infinite tails.** Set b = 2020 for side 26 or b = 2175 for side 27. Each triple in `tails.json` specifies a position, a positive intercept v and a slope d equal to zero or one. At t ≥ b use v + (t − b)d. The intercepts give the required interval at b. Every line has total slope one. Every occupied cell stays nonzero, so support remains 1127 or 1215 and all sums increase by exactly t − b. This proves attainment for all larger t. Negation supplies the opposite tail.

**How the arrays were found.** Each axis has four groups of six coordinates, with two extra coordinates on side 26 or three on side 27. A Latin square assigns the third group to each pair of groups. The diagonal blocks share the extra coordinates, with pairs entirely in that shared set assigned once. Filling two-by-two Latin subsquares early and exchanging cells between parallel slices made longer cycles available for labeling. Searches along cycles and a path with fixed endpoints supplied singleton values and the required adjacent sums. Verification uses only the resulting arrays.

**Formal scope.** The two Lean theorems `NumberCube.window26` and `NumberCube.window27` prove the exact minimum for 1088 ≤ t ≤ 1102 and 553 ≤ t ≤ 568, respectively, including reflections. Their example corollaries are `NumberCube.side26_start1100` and `NumberCube.start554`. The 31 reflected starts use 12-bit entries and 11-bit or 12-bit line indices, respectively. The general lower bound is `NumberCube.corrected_floor_lower`. The other finite upper bounds use the explicit verified arrays. The all-start result is a computer-assisted proof.

## Which odd expansions attain the lower bound?

Take a stored row of side n, reflected start t and support s. Choose an odd integer m ≥ 3. Put W = m² and h = (W − 1)/2. The [odd-factor construction](https://github.com/Digital-ZEL/open-math-agents/blob/792a32a21dd82bfd402f4211a201cdf55ccad443/research/twelve/PROOF.md) below gives side nm, first sum Wt − h and support Ws whenever the geometry test passes. The reflected starts work as well. The test passes exactly for −1013 ≤ t ≤ −1 and 1 ≤ t ≤ 2019 on side 26, and 1 ≤ t ≤ 2174 on side 27, among these stored rows.

**A criterion.** If 2s = N, then the expansion attains the half-support lower bound. For every other eligible row define

    δ = 2N + 1 − 2t − 3(5N − 9s) = 27s + 1 − 2t − 39n².

The expansion matches the general lower bound exactly when **Wδ < 27**. Indeed these remaining rows have t > 0, 2s > N, 5N − 9s ≥ 0 and δ ≥ 0. At the expanded start, the upper bound on the number of surviving lines is

    ⌊(2WN + 1 − 2(Wt − h))/3⌋ = W(5N − 9s) + ⌊Wδ/3⌋.

Consequently the rounded second lower bound is Ws − ⌊Wδ/27⌋. The half-support term is strictly below Ws, since 2Ws − WN ≥ W ≥ 9. Even the extra unit at an odd-side exception cannot close that gap. This proves the criterion. The Lean theorem `NumberCube.scaled_support_lower` proves the sufficient lower bound under its scale and size hypotheses. The explicit expansion supplies attainment separately. When the criterion fails, another method might still prove optimality.

| Seed type | Side 26 | Side 27 | Odd factors m ≥ 3 attaining the bound |
|---|---:|---:|---|
| 2s = N | 1,520 | 0 | All |
| δ = 0, 2s > N | 56 | 60 | All |
| δ = 1, 2s > N | 56 | 60 | 3 and 5 |
| δ = 2, 2s > N | 56 | 61 | 3 |

Thus **1,636 seed rows give exact families for every odd factor**, counting a seed and its reflection once. At factor 3 there are 1,869 matches, and at factor 5 there are 1,752. All 3,621 of these expansions were constructed and checked. The half-support rows are exactly t = −1013 through −1 and 1 through 507 on side 26. The remaining infinite families are

| n | Integers j | t | s |
|---|---|---|---|
| 26 | 0 through 55 | 521 + 27j | 1015 + 2j |
| 27 | 0 through 59 | 581 + 27j | 1096 + 2j |

For example, side 78 at start 4685 needs exactly 9135 cells, and side 81 at 5225 needs exactly 9864. Side 81 at 4982 illustrates the limitation. Expanding the exceptional side-27 row gives 9855 cells, while the lower bound is 9846.

**Proof of the construction.** For the upper bound, check that every seed line has one or two occupied cells and at least one visible cell. Join visible cells sharing a line. Each has degree at most two, so the graph admits a greedy three-coloring. For 0 ≤ i < W write i = mu + v and put

    A = i − h,    B = i if i ≤ h and i − W otherwise,    C = −A − B.

A and B each run once through −h to h. For i ≤ h, C = h − 2i. For i > h, C = h + W − 2i. These two runs cover the two parities in the same interval. At position (mx+u, my+v, mz+((u+v) mod m)) place W times the original entry plus A, B or C according to its color. Hidden cells receive offset zero. All occupied cells remain nonzero. Any two of the three residues determine the third, so the W copies of a line receive the same index i across its occupied cells. The total offset is a permutation of −h through h, since the sum of any two different colors is the negative of the remaining one. The resulting consecutive intervals meet end to end. This proves attainment.

## Reproduction

From the extracted `cubes` folder use Python 3.9 or later. The scripts require only the standard library.

```sh
python3 -B verify.py
python3 -B verify.py 26 1100 --check Cube-26-1100.json
python3 -B verify.py 27 554 --summary
python3 -B verify.py 26 -3127 > reflected.json
python3 -B check_lean.py
python3 -B families.py
python3 -B families.py --expand 3
python3 -B families.py --expand 5
python3 -B lift.py 27 581 3
```

The first command verifies both tables, tail certificates, inverse ranges and example files. The export format is `[[[x,y,z],value], ...]`. The Lean audit matches the 31 packed arrays and line orders, then checks the 12 recorded replays against their manifests, source hashes and statements. It does not invoke Lean. The default family audit checks geometry and counts and rebuilds all 116 zero-slack examples at factor three. The optional runs check all cases in the counts for factors three and five.

For a fresh Lean check, use a scratch copy of `lean/` with Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. The five shared sources are included from the [preceding research tree](https://github.com/Digital-ZEL/open-math-agents/tree/792a32a21dd82bfd402f4211a201cdf55ccad443/research). The receipts report replay relative to the installed imports. In Bash run

```bash
set -e
cd lean
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor ScaledSupport Band26Part{1..5} Window26 Band27Part{1..4} Window27
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
printf 'import ScaledSupport\nimport Window26\nimport Window27\n#print axioms NumberCube.scaled_support_lower\n#print axioms NumberCube.window26\n#print axioms NumberCube.window27\n' | lean --stdin
```
