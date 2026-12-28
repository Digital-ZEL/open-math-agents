# Minimum support on sides 32 and 33

**Signed integer cubes with prescribed consecutive line sums · 28 December 2026**

For side 32, the sums 1,100 through 4,171 require exactly **1,561 nonzero cells**. For side 33, the sums 824 through 4,090 require exactly **1,635**. The second example needs one more cell than the ordinary counting bound predicts.

Let N = 3n². Fill an n × n × n cube with arbitrary integers, allowing negatives and repeated values. Its N axis-parallel line sums must form the prescribed interval from a to a + N − 1, each once. We minimize the number s of nonzero entries. [MathOverflow 162476](https://mathoverflow.net/questions/162476/) asks for existence with the interval left free. This note extends the [prescribed-interval results through side 31](https://github.com/Digital-ZEL/open-math-agents/tree/af81a3be6b569f6d628e8556453c0e87515ecc14/research/sides-24-31) and gives a construction at odd multiples of the two new sides. The prescribed-interval minimum for general n remains open.

## The result for every integer start

Negation replaces a by 1 − N − a and preserves the support. Put t = max(a, 1 − N − a) and write F(x) = max(0, ⌊x⌋).

| Side | Reflected start t | Minimum support |
|---|---|---|
| 32 | −1,535 through 768 | 1,536 |
| 32 | 769 and above | 1,707 − F((6,154 − 2t)/27) |
| 33 | −1,633 through 0 | 1,633 |
| 33 | 1 through 823 | 1,634 |
| 33 | 824 | 1,635 |
| 33 | 825 and above | 1,815 − F((6,535 − 2t)/27) |

The following are all original starts giving the two example minima. Endpoints are included.

| Side | Support | Negative starts | Positive starts | Neighboring minima on the positive side |
|---|---|---|---|---|
| 32 | 1,561 | −4,177 to −4,164 | 1,093 to 1,106 | 1,560 at 1,092 and 1,562 at 1,107 |
| 33 | 1,635 | −4,103 to −4,090 | 824 to 837 | 1,634 at 823 and 1,636 at 838 |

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

Substitution gives the table apart from one correction. At side 32 and t = 1100, for example, R = 1315. With 1560 cells at least 1320 lines would remain. The 1561-cell example has 1461 singleton lines, 100 hidden cells and 1311 remaining lines.

### The exception at side 33 and t = 824

Here N = 3267. Suppose s = 1634. Then v ≥ 1632 and r ≥ 1629, while the upper bound gives r ≤ 1629. Equality forces v = 1632, two hidden cells on six distinct lines, and exactly two occupied cells on every nonsingleton line. Since 2t + 3r = 6535 = 2N + 1, the sum comparison is also an equality. Its lower estimate requires the smallest 1629 targets to be selected twice each.

The other three visible cells are never selected. Both nonsingleton lines through each of these three must meet a hidden cell. Two distinct cells share at most one line, so each of the three must neighbor both hidden cells. The hidden cells share no line. If they have a common neighbor, they differ in exactly two coordinates. The only possible common neighbors are the other two corners of the rectangle in those coordinates. Three are impossible. Thus at least 1635 cells are required.

## Attainment

The row for each finite case in `side32.json` or `side33.json` is an explicit construction. A row is `[t, [[position, value], ...]]` where position is n²x + ny + z and coordinates start at zero. Omitted entries are zero. The dense verifier builds the whole cube, counts the support, sums each direction separately and compares the sorted sums with the required interval. It also rejects an incorrect start and a changed entry for every signed test.

| Side | Stored t | Rows | Signed checks | Line sums |
|---|---|---:|---:|---:|
| 32 | −1,535 through 3,063 | 4,599 | 9,198 | 28,256,256 |
| 33 | −1,633 through 3,254 | 4,888 | 9,776 | 31,938,192 |
| Total | | 9,487 | 18,974 | 60,194,448 |

The two signs at the center of side 33 have the same start, so there are 18,973 distinct finite pairs of side and start. An independent sparse checker adds each occupied cell to three totals. It checks 30,097,224 finite line sums before reflection and derives the bound directly from N, t and the exceptional condition.

**Infinite tails.** In `tails.json` the triples give position, positive intercept v and slope d in {0,1}. Use b = 3064 on side 32 and b = 3255 on side 33. For t ≥ b put v + (t − b)d in each listed position. The checks establish the target interval at b and slope one on every line. The positions stay occupied and every line sum grows by t − b. Thus the support stays at 1707 or 1815, precisely the permanent value of the lower bound. Negation covers the other tail.

**Finding the tables.** Split each axis into five groups of six coordinates and a shared set of size two or three. An idempotent Latin square specifies the third group for each pair. Add the shared coordinates to all diagonal blocks. Only the first diagonal block covers lines with both fixed coordinates shared. Exchanging cells between parallel slices merges cycles while preserving the line counts. On side 33, a path on 1630 cells with fixed endpoints and four additional cells supplies the small positive starts. For starts near zero, reserving more small singleton targets before choosing the remaining labels improved the search. The proof uses the finished arrays alone.

## Odd expansions

The [odd-factor construction](https://github.com/Digital-ZEL/open-math-agents/blob/792a32a21dd82bfd402f4211a201cdf55ccad443/research/twelve/PROOF.md) gives additional exact results. For a stored row with start t and support s, choose odd m ≥ 3. Set W = m² and h = (W − 1)/2. The expanded array has side nm, start Wt − h and support Ws. Negation gives its reflection.

For this construction each line of the seed must contain one or two nonzero cells and at least one visible cell. The check succeeds precisely for t ≠ 0 on side 32 and t > 0 on side 33 among the stored rows. Join two visible cells if they share a line. This graph has degree at most two and admits a greedy three-coloring. For 0 ≤ i < W write i = mu + v and put

    A = i − h,    B = i if i ≤ h and i − W otherwise,    C = −A − B.

Each of A and B runs through −h to h once. The two branches of C are h − 2i and h + W − 2i, which cover opposite parities in that interval. Replace each occupied (x,y,z) of value b by entries at

    (mx+u, my+v, mz+((u+v) mod m)).

The new value is Wb plus the offset A, B or C of its color for visible cells, and Wb for hidden cells. It cannot vanish. Any two residue coordinates determine the third, so the occupied cells along a copy of a line share the same i. The total offset on the line is one color or the negative of the remaining color. Thus the W copies of each sum cover the interval of radius h about its multiple by W exactly once. Successive intervals meet end to end.

**When the bound is attained.** If 2s = N, the expansion attains the half-support bound. For the other eligible rows t > 0, 2s > N and 5N − 9s ≥ 0. Define

    δ = 2N + 1 − 2t − 3(5N − 9s) = 27s + 1 − 2t − 39n².

The expanded bound on remaining lines is W(5N − 9s) + ⌊Wδ/3⌋. Thus the second lower bound on support is Ws − ⌊Wδ/27⌋. The half-support term, even with a possible odd-side correction, is strictly below Ws since 2Ws − WN ≥ W ≥ 9. The expansion matches the lower bound exactly when **Wδ < 27**. When it fails the test, optimality would require a different argument.

| Type of seed | Side 32 | Side 33 | Odd factors m ≥ 3 attaining the bound |
|---|---:|---:|---|
| 2s = N | 2,303 | 0 | All |
| δ = 0 and 2s > N | 85 | 90 | All |
| δ = 1 and 2s > N | 85 | 90 | 3 and 5 |
| δ = 2 and 2s > N | 85 | 91 | 3 |

Thus **2,478 seed rows** give optimal families for every odd factor, counting reflections once. The half-support rows occur on side 32 for −1535 ≤ t ≤ −1 or 1 ≤ t ≤ 768. The other 175 rows have zero slack. These give more than one optimal start at each expanded side.

## Five starts from one seed

Choose either row of the following table, an integer j in its range, and any odd m ≥ 3. Write W = m² and h = (W − 1)/2.

| n | Seed start t | Seed support s | Range |
|---|---|---|---|
| 32 | 782 + 27j | 1537 + 2j | 0 ≤ j ≤ 84 |
| 33 | 851 + 27j | 1636 + 2j | 0 ≤ j ≤ 89 |

**Theorem.** At side nm the exact minimum is Ws for each start

    T = Wt − h − e,     e ∈ {0, 3, 6, 9, 12},

and for its reflection. This gives 875 seed and shift choices per odd factor, including the 175 unshifted choices. For example, at side 96 the starts 7022, 7025, 7028, 7031 and 7034 require 13833 cells each. At side 99 the corresponding starts 7643, 7646, 7649, 7652 and 7655 require 14724.

**Lower bound.** Set c = 5N − 9s, M = WN and C = Wc. The seed condition is 2t + 3c = 2N + 1. It gives 2T + 3C + 2e = 2M + 1. One fewer cell would require at least C + 9 remaining lines. That would give 2T + 3(C + 9) > 2M + 1 whenever e ≤ 13. All the indicated starts are positive.

**Seed check.** The program `shift.py` verifies the following structure in each of the 175 rows. Visible cells with the lowest c singleton sums lie on disjoint cycles whose edges give the highest c sums. The other visible cells, called anchors, each have a singleton line and two double lines. They meet hidden cells of values 1 and 2 on those double lines. Each hidden cell supplies three such incidences. These properties follow from inspecting every line, independently of the layout search.

**Construction.** Use the same residue positions as in the odd expansion. For the cycle cells use the same three-color values with e subtracted from each. Their singleton sums give the first C targets, starting at T. Each edge loses 2e, so the C edge sums now start at T + M − C − e and end at T + M − 1 − e. The uncovered intervals are

    [T+C, T+M−C−e−1]    and    [T+M−e, T+M−1].

Their lengths are L − e and e, where L = M − 2C = 9W(2s − N). Thus L ≥ 81 and both lengths are multiples of three. Partition each interval into consecutive triples. Keep the hidden values **1 and 2** on every copy. Assign each of the L/3 anchor copies the first member of a distinct triple. Its singleton line and its two double lines then give the three members exactly. Every occupied entry stays positive, completing the construction.

**Reuse on other sides.** The same argument works for any positive-start seed with 0 < 2c < N, 2t + 3c = 2N + 1 and the checked cycle and anchor structure above, whenever T > 0. The two hidden values need only be assignable. For example, join the two hidden neighbors of each anchor by an edge. If the resulting graph is bipartite, assign values 1 and 2 to its two parts. This condition suffices because the construction assigns fresh values to every anchor.

**A limit of this method.** For 28 side-32 seeds and 30 side-33 seeds, C ≥ L. If the cycle sums occupy the two specified intervals and the anchor and hidden incidences stay fixed, the remaining sums can be filled for 0 ≤ e ≤ 13 **only if 3 divides e**, even with arbitrary signed hidden values. This restriction concerns that particular construction.

To see this, subtract T + C from the remaining targets. The blocks become [0,L−e−1] and [L−e+C,L+C−1]. Two values in one block differ by at most C in absolute value. Crossing between blocks requires a difference of at least C + 1. A single hidden value w therefore sends all three incident anchors across in the same direction if |w| > C, and otherwise sends none across. Count the upper-block sums. Before adding hidden offsets, each upper anchor contributes three. Each hidden cell changes the total by 0 or ±3. The final count e must be divisible by three. A different choice of cycle sums or incidences could still attain the bound at other starts.

## Verification and formal scope

From this directory run the following commands with Python 3.9 or newer and its standard library.

```sh
python3 -B audit.py
python3 -B verify.py
python3 -B verify.py 32 1100 --check Cube-32-1100.json
python3 -B verify.py 33 824 --summary
python3 -B verify.py 33 -4090 > reflected.json
python3 -B check_lean.py
python3 -B families.py
python3 -B families.py --expand 3
python3 -B families.py --expand 5
python3 -B lift.py 33 851 3
python3 -B shift.py 32 782 3 12 --cells > side96.json
python3 -B shift.py 33 851 3 12 --reflect
python3 -B shift.py --audit 3
python3 -B shift.py --audit 5
```

The dense verifier checks both tables, inverse ranges, tails and example files. The family tests check geometry and reconstruct 2,829 ordinary expansions at factor three and 2,653 at factor five. The shift audits separately build all 875 arrays at each factor, including the unshifted cases.

Lean proves the general lower bound in `NumberCube.corrected_floor_lower` and the tails in `NumberCube.tail_minimum`. Theorems `NumberCube.window32` and `NumberCube.window33` establish the exact values for 1092 ≤ t ≤ 1107 and 823 ≤ t ≤ 838, respectively, including both signs. The named examples are `NumberCube.side32_start1100` and `NumberCube.side33_start824`. Other finite starts use direct computational verification.

The scaling lower bound is `NumberCube.scaled_support_lower`. The additional theorems `NumberCube.shifted_lower` and `NumberCube.separated_count` prove the shifted lower bound and the divisibility argument for the abstract incidence structure. The expansion constructions and the application to the 175 seeds use the written proof and the checks above.

The script `check_lean.py` matches all 32 packed arrays and line orders to the tables and checks 13 saved Lean replay records against source files, statements and manifests. It does not invoke Lean. Twelve modules are new and the scaling lemma is included from earlier work. Receipts concern the named sources relative to their installed imports.

For a fresh check use a scratch copy of `lean/` with Lean 4.33.1, Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. The five shared source files are included from the [earlier research](https://github.com/Digital-ZEL/open-math-agents/tree/792a32a21dd82bfd402f4211a201cdf55ccad443/research). Run in Bash

```bash
set -e
cd lean
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor ScaledSupport Shifted Separated Band32Part{1..4} Window32 Band33Part{1..4} Window33
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
printf 'import ScaledSupport\nimport Shifted\nimport Separated\nimport Window32\nimport Window33\n#print axioms NumberCube.scaled_support_lower\n#print axioms NumberCube.shifted_lower\n#print axioms NumberCube.separated_count\n#print axioms NumberCube.window32\n#print axioms NumberCube.window33\n' | lean --stdin
```
