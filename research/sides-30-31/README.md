# Minimum support on sides 30 and 31

**Signed integer cubes with prescribed consecutive line sums · 28 December 2026**

For a cube of side 30, the sums 1,100 through 3,799 require exactly **1,382 nonzero cells**. For side 31, the sums 728 through 3,610 require exactly **1,443**. The second example is exceptional. The counting bound permits 1,442 cells, but that many would force three common neighbors where only two are possible.

Here the entries may be any integers. There are N = 3n² axis-parallel lines. Each of the sums a through a + N − 1 must occur once. We prescribe a and minimize the number s of nonzero entries. [MathOverflow 162476](https://mathoverflow.net/questions/162476/) asks the underlying existence question. This note gives exact minima for these two sides, with no restriction on the first sum.

## The result for every integer start

Negation replaces a by 1 − N − a and preserves the support. Put t = max(a, 1 − N − a) and write F(x) = max(0, ⌊x⌋).

| Side | Reflected start t | Minimum support |
|---|---|---|
| 30 | −1,349 through 675 | 1,350 |
| 30 | 676 and above | 1,500 − F((5,401 − 2t)/27) |
| 31 | −1,441 through 0 | 1,441 |
| 31 | 1 through 727 | 1,442 |
| 31 | 728 | 1,443 |
| 31 | 729 and above | 1,602 − F((5,776 − 2t)/27) |

For the two examples the following are all the possible original starts giving the same minimum, including endpoints.

| Side | Support | Negative starts | Positive starts | Neighboring minima on the positive side |
|---|---|---|---|---|
| 30 | 1,382 | −3,806 to −3,794 | 1,095 to 1,107 | 1,381 at 1,094 and 1,383 at 1,108 |
| 31 | 1,443 | −3,623 to −3,610 | 728 to 741 | 1,442 at 727 and 1,444 at 742 |

## Proof of the lower bound

Call a nonzero cell **visible** if it is alone on some line, and **hidden** otherwise. It cannot be alone on two lines, since these would have equal sums. Thus the number v of visible cells equals the number of singleton lines. At most one line can be empty, since its sum is zero. Counting incidences with the three lines through every occupied cell gives

    3s ≥ 2(N − 1) − v,     v ≤ s,     s ≥ ⌊N/2⌋.

If t is positive every line is occupied. Therefore v ≥ 2N − 3s and s ≥ ⌈N/2⌉. Remove the singleton lines and all lines meeting hidden cells. The number r of remaining lines satisfies

    r ≥ N − v − 3(s − v) ≥ 5N − 9s.

Each remaining line contains at least two visible cells. Their values are positive, distinct singleton sums. Select two cells on each such line. Each visible cell can be selected at most twice because one of its three lines is a singleton. This gives a lower bound of twice the sum of the r smallest targets for the sum of the selected values, with multiplicity. An upper bound is the sum of the r largest targets, since the entire remaining lines contain only positive entries and zeros. For r > 0 we obtain

    2(rt + r(r−1)/2) ≤ r(t+N−1) − r(r−1)/2,
    2t + 3r ≤ 2N + 1.

Consequently, with R = max(0, ⌊(2N + 1 − 2t)/3⌋), the bound for t > 0 is

    s ≥ max(⌈N/2⌉, ⌈(5N − R)/9⌉).

Substitution gives the table apart from one correction. At side 30 and t = 1100, for example, R = 1067. With 1381 cells, at least 1071 lines would remain. The supplied 1382-cell example has 1254 singleton lines, 128 hidden cells and 1062 remaining lines.

### The exception at side 31 and t = 728

Here N = 2883. Suppose s = 1442. Then v ≥ 1440 and r ≥ 1437, while the upper bound gives r ≤ 1437. Equality forces v = 1440, exactly two hidden cells on six distinct lines, and exactly two occupied cells on every nonsingleton line. Since 2t + 3r = 5767 = 2N + 1, the sum comparison is also an equality. Its lower estimate forces the 1437 smallest targets to be selected twice each.

The other three visible cells are never selected. Both nonsingleton lines through each of them must therefore meet a hidden cell. Two distinct cells share at most one line, so each of the three must neighbor both hidden cells. The hidden cells share no line. If they have a common neighbor, they differ in exactly two coordinates. The only possible common neighbors are the other two corners of the rectangle in those coordinates. Three are impossible. This proves the additional unit in the lower bound.

## Attainment

For each finite case, the corresponding row of `side30.json` or `side31.json` is an explicit construction. In a row `[t, [[position, value], ...]]`, position is n²x + ny + z with coordinates starting at zero. All unlisted cells are zero. The verifier builds a dense array, checks the support, sums the lines in each direction and compares the sorted sums with the entire required interval. It also rejects an incorrect start and a changed entry for each signed test.

| Side | Stored t | Rows | Signed checks | Line sums |
|---|---|---:|---:|---:|
| 30 | −1,349 through 2,687 | 4,037 | 8,074 | 21,799,800 |
| 31 | −1,441 through 2,874 | 4,316 | 8,632 | 24,886,056 |
| Total | | 8,353 | 16,706 | 46,685,856 |

The two signs at the center of side 31 have the same start. There are 16,705 distinct finite pairs of side and start.

**Infinite tails.** In `tails.json` the triples are positions, positive intercepts v and slopes d in {0,1}. Take b = 2688 on side 30 or b = 2875 on side 31. For t ≥ b put v + (t − b)d in each listed cell. The verifier checks the required interval at b, that all entries stay positive, and that every line has slope one. Hence every line increases by exactly t − b while support stays at 1500 or 1602. This is the constant part of the lower bound. Negation covers the other tail.

**How the tables were found.** Divide each axis into five groups of six, with one shared coordinate on side 31. A Latin square assigns the third group to each pair of groups. On side 31 extend the diagonal groups by the shared coordinate, giving pairs of shared indices to a single diagonal block. Exchanges between parallel slices can merge cycles of cells. The side-30 example uses 19 blocks with 54 cycle cells each, one with 36, and five with none. The resulting 1062 cycle cells can be assigned singleton values so that their adjacent sums supply the required remaining lines. On side 31 a long path with fixed endpoints handles small positive starts. The search is independent of the check of the final arrays.

## Odd expansions

The [odd-factor construction](https://github.com/Digital-ZEL/open-math-agents/blob/792a32a21dd82bfd402f4211a201cdf55ccad443/research/twelve/PROOF.md) gives additional exact results. For a stored row with start t and support s, choose odd m ≥ 3. Set W = m² and h = (W − 1)/2. The expanded array has side nm, start Wt − h and support Ws. Negation gives its reflection.

For this construction each line of the seed must contain one or two nonzero cells and at least one visible cell. The check succeeds precisely for t ≠ 0 on side 30 and t > 0 on side 31 among the stored rows. Join two visible cells if they share a line. This graph has degree at most two and admits a greedy three-coloring. For 0 ≤ i < W write i = mu + v and put

    A = i − h,    B = i if i ≤ h and i − W otherwise,    C = −A − B.

Each of A and B runs through −h to h once. The two branches of C are h − 2i and h + W − 2i, which cover opposite parities in that interval. Replace each occupied (x,y,z) of value b by entries at

    (mx+u, my+v, mz+((u+v) mod m)).

The new value is Wb plus the offset A, B or C of its color for visible cells, and Wb for hidden cells. It cannot vanish. Any two residue coordinates determine the third, so the occupied cells along a copy of a line share the same i. The total offset on the line is one color or the negative of the remaining color. Thus the W copies of each sum cover the interval of radius h about its multiple by W exactly once. Successive intervals meet end to end.

**When the bound is attained.** If 2s = N, the expansion attains the half-support bound. For the other eligible rows t > 0, 2s > N and 5N − 9s ≥ 0. Define

    δ = 2N + 1 − 2t − 3(5N − 9s) = 27s + 1 − 2t − 39n².

The expanded bound on remaining lines is W(5N − 9s) + ⌊Wδ/3⌋. Thus the second lower bound on support is Ws − ⌊Wδ/27⌋. The half-support term, even with a possible odd-side correction, is strictly below Ws since 2Ws − WN ≥ W ≥ 9. The expansion matches the lower bound exactly when **Wδ < 27**. When it fails the test, optimality would require a different argument.

| Type of seed | Side 30 | Side 31 | Odd factors m ≥ 3 attaining the bound |
|---|---:|---:|---|
| 2s = N | 2,024 | 0 | All |
| δ = 0 and 2s > N | 75 | 79 | All |
| δ = 1 and 2s > N | 74 | 80 | 3 and 5 |
| δ = 2 and 2s > N | 75 | 80 | 3 |

Thus **2,178 seed rows** give exact families for every odd factor, counting a seed and its reflection once. The half-support seeds are the side-30 rows from −1349 to −1 and 1 to 675. The other families have (t,s) = (689 + 27j, 1351 + 2j) for 0 ≤ j ≤ 74 on side 30, or (755 + 27j, 1444 + 2j) for 0 ≤ j ≤ 78 on side 31. At factor three, for example, side 90 at 6197 needs 12159 cells and side 93 at 6791 needs 12996.

## Verification and formal scope

Use Python 3.9 or newer from this directory. The scripts use only the standard library.

```sh
python3 -B verify.py
python3 -B verify.py 30 1100 --check Cube-30-1100.json
python3 -B verify.py 31 728 --summary
python3 -B verify.py 31 -3610 > reflected.json
python3 -B check_lean.py
python3 -B families.py
python3 -B families.py --expand 3
python3 -B families.py --expand 5
python3 -B lift.py 31 755 3
```

The first command checks both finite tables, all inverse ranges, the tail certificates and the example files. The family checks test the geometry and criterion, and the two expansion commands construct and verify all 2,487 and 2,332 matching arrays at factors three and five, respectively.

Lean proves the general lower bound in `NumberCube.corrected_floor_lower`. The two theorems `NumberCube.window30` and `NumberCube.window31` establish exact minima for 1094 ≤ t ≤ 1108 and 727 ≤ t ≤ 742, including both signs. The individual corollaries are `NumberCube.side30_start1100` and `NumberCube.start728`. The complete finite tables use direct computation. The separate scaling theorem gives the lower bound for the stated expansions. Their upper bound follows from the construction above.

The script `check_lean.py` matches all 31 packed arrays and line orders to the tables and checks 12 saved Lean replay records against source files, statements and manifests. It does not invoke Lean. Eleven modules are new and the scaling lemma is included from the earlier work. The receipts concern the named sources relative to their installed imports.

For a fresh check use a scratch copy of `lean/` with Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. The five shared source files come from the [earlier research](https://github.com/Digital-ZEL/open-math-agents/tree/792a32a21dd82bfd402f4211a201cdf55ccad443/research). Run in Bash

```bash
set -e
cd lean
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor ScaledSupport Band30Part{1..5} Window30 Band31Part{1..4} Window31
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
printf 'import ScaledSupport\nimport Window30\nimport Window31\n#print axioms NumberCube.scaled_support_lower\n#print axioms NumberCube.window30\n#print axioms NumberCube.window31\n' | lean --stdin
```
