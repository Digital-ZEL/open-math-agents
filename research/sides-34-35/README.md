# Minimum support on sides 34 and 35

**Signed integer cubes with prescribed consecutive line sums · 28 December 2026**

For side 34, the sums 1,100 through 4,567 require exactly **1,752 nonzero cells**. For side 35, the sums 926 through 4,600 require exactly **1,839**. The second example needs one more cell than the ordinary counting bound predicts.

Let N = 3n². Fill an n × n × n cube with arbitrary integers, allowing negatives and repeated values. Its N axis-parallel line sums must form the prescribed interval from a to a + N − 1, each once. We minimize the number s of nonzero entries. [MathOverflow 162476](https://mathoverflow.net/questions/162476/) asks for existence with the interval left free. The four larger examples on sides 96, 99, 102 and 105 each attain the lower bound for fourteen consecutive starts.

This note extends the [prescribed-interval results through side 33](https://github.com/Digital-ZEL/open-math-agents/tree/b37b635e9701aad1b023e689c5daaa70bd35a9d7/research/sides-32-33) and gives a construction at odd multiples of the two new sides. The prescribed-interval minimum for general n remains open.

## The result for every integer start

Negation replaces a by 1 − N − a and preserves the support. Put t = max(a, 1 − N − a) and write F(x) = max(0, ⌊x⌋).

| Side | Reflected start t | Minimum support |
|---|---|---|
| 34 | −1,733 through 867 | 1,734 |
| 34 | 868 and above | 1,927 − F((6,946 − 2t)/27) |
| 35 | −1,837 through 0 | 1,837 |
| 35 | 1 through 925 | 1,838 |
| 35 | 926 | 1,839 |
| 35 | 927 and above | 2,042 − F((7,360 − 2t)/27) |

The following are all original starts giving the two example minima. Endpoints are included.

| Side | Support | Negative starts | Positive starts | Neighboring minima on the positive side |
|---|---|---|---|---|
| 34 | 1,752 | −4,577 to −4,565 | 1,098 to 1,110 | 1,751 at 1,097 and 1,753 at 1,111 |
| 35 | 1,839 | −4,613 to −4,600 | 926 to 939 | 1,838 at 925 and 1,840 at 940 |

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

Substitution gives the table apart from one correction. At side 34 and t = 1100, for example, R = 1579. With 1751 cells at least 1581 lines would remain. The 1752-cell example has 1680 singleton lines, 72 hidden cells and 1572 remaining lines.

### The exception at side 35 and t = 926

Here N = 3675. Suppose s = 1838. Then v ≥ 1836 and r ≥ 1833, while the upper bound gives r ≤ 1833. Equality forces v = 1836, two hidden cells on six distinct lines, and exactly two occupied cells on every nonsingleton line. Since 2t + 3r = 7351 = 2N + 1, the sum comparison is also an equality. Its lower estimate requires the smallest 1833 targets to be selected twice each.

The other three visible cells are never selected. Both nonsingleton lines through each of these three must meet a hidden cell. Two distinct cells share at most one line, so each of the three must neighbor both hidden cells. The hidden cells share no line. If they have a common neighbor, they differ in exactly two coordinates. The only possible common neighbors are the other two corners of the rectangle in those coordinates. Three are impossible. Thus at least 1839 cells are required.

## Attainment

The tables use gzip compression. The row for each finite case in `side34.json.gz` or `side35.json.gz` is an explicit construction. A row is `[t, [[position, value], ...]]` where position is n²x + ny + z and coordinates start at zero. Omitted entries are zero. The dense verifier builds the whole cube, counts the support, sums each direction separately and compares the sorted sums with the required interval. It also rejects an incorrect start and a changed entry for every signed test.

| Side | Stored t | Rows | Signed checks | Line sums |
|---|---|---:|---:|---:|
| 34 | −1,733 through 3,459 | 5,193 | 10,386 | 36,018,648 |
| 35 | −1,837 through 3,666 | 5,504 | 11,008 | 40,454,400 |
| Total | | 10,697 | 21,394 | 76,473,048 |

The two signs at the center of side 35 have the same start, so there are 21,393 distinct finite pairs of side and start. An independent sparse checker adds each occupied cell to three totals. It checks 38,236,524 finite line sums before reflection and derives the bound directly from N, t and the exceptional condition.

**Infinite tails.** In `tails.json` the triples give position, positive intercept v and slope d in {0,1}. Use b = 3460 on side 34 and b = 3667 on side 35. For t ≥ b put v + (t − b)d in each listed position. The checks establish the target interval at b and slope one on every line. The positions stay occupied and every line sum grows by t − b. Thus the support stays at 1927 or 2042, precisely the permanent value of the lower bound. Negation covers the other tail.

**Finding the tables.** Split each axis into five groups of six coordinates and a shared set of size four or five. An idempotent Latin square specifies the third group for each pair. Add the shared coordinates to all diagonal blocks. Only the first diagonal block covers lines with both fixed coordinates shared. Exchanging cells between parallel slices merges cycles while preserving the line counts. On side 35, a path on 1834 cells with fixed endpoints and four additional cells supplies the small positive starts. For starts near zero, reserving more small singleton targets before choosing the remaining labels improved the search. The proof uses the finished arrays alone.

## Odd expansions

The [odd-factor construction](https://github.com/Digital-ZEL/open-math-agents/blob/792a32a21dd82bfd402f4211a201cdf55ccad443/research/twelve/PROOF.md) gives additional exact results. For a stored row with start t and support s, choose odd m ≥ 3. Set W = m² and h = (W − 1)/2. The expanded array has side nm, start Wt − h and support Ws. Negation gives its reflection.

For this construction each line of the seed must contain one or two nonzero cells and at least one visible cell. The check succeeds precisely for t ≠ 0 on side 34 and t > 0 on side 35 among the stored rows. Join two visible cells if they share a line. This graph has degree at most two and admits a greedy three-coloring. For 0 ≤ i < W write i = mu + v and put

    A = i − h,    B = i if i ≤ h and i − W otherwise,    C = −A − B.

Each of A and B runs through −h to h once. The two branches of C are h − 2i and h + W − 2i, which cover opposite parities in that interval. Replace each occupied (x,y,z) of value b by entries at

    (mx+u, my+v, mz+((u+v) mod m)).

The new value is Wb plus the offset A, B or C of its color for visible cells, and Wb for hidden cells. It cannot vanish. Any two residue coordinates determine the third, so the occupied cells along a copy of a line share the same i. The total offset on the line is one color or the negative of the remaining color. Thus the W copies of each sum cover the interval of radius h about its multiple by W exactly once. Successive intervals meet end to end.

**When the bound is attained.** If 2s = N, the expansion attains the half-support bound. For the other eligible rows t > 0, 2s > N and 5N − 9s ≥ 0. Define

    δ = 2N + 1 − 2t − 3(5N − 9s) = 27s + 1 − 2t − 39n².

The expanded bound on remaining lines is W(5N − 9s) + ⌊Wδ/3⌋. Thus the second lower bound on support is Ws − ⌊Wδ/27⌋. The half-support term, even with a possible odd-side correction, is strictly below Ws since 2Ws − WN ≥ W ≥ 9. The expansion matches the lower bound exactly when **Wδ < 27**. When it fails the test, optimality would require a different argument.

| Type of seed | Side 34 | Side 35 | Odd factors m ≥ 3 attaining the bound |
|---|---:|---:|---|
| 2s = N | 2,600 | 0 | All |
| δ = 0 and 2s > N | 96 | 101 | All |
| δ = 1 and 2s > N | 96 | 102 | 3 and 5 |
| δ = 2 and 2s > N | 96 | 102 | 3 |

Thus **2,797 seed rows** give optimal families for every odd factor, counting reflections once. The half-support rows occur on side 34 for −1733 ≤ t ≤ −1 or 1 ≤ t ≤ 867. The other 197 rows have zero slack. These give more than one optimal start at each expanded side.

## Five starts from one seed

Choose either row of the following table, an integer j in its range, and any odd m ≥ 3. Write W = m² and h = (W − 1)/2.

| n | Seed start t | Seed support s | Range |
|---|---|---|---|
| 34 | 881 + 27j | 1735 + 2j | 0 ≤ j ≤ 95 |
| 35 | 953 + 27j | 1840 + 2j | 0 ≤ j ≤ 100 |

**Theorem.** At side nm the exact minimum is Ws for each start

    T = Wt − h − e,     e ∈ {0, 3, 6, 9, 12},

and for its reflection. This gives 985 seed and shift choices per odd factor, including the 197 unshifted choices. At side 102 the starts 7913, 7916, 7919, 7922 and 7925 require 15615 cells each. At side 105 the corresponding starts 8561, 8564, 8567, 8570 and 8573 require 16560. The next section fills the intervening starts and one more at the lower end.

**Lower bound.** Set c = 5N − 9s, M = WN and C = Wc. The seed condition is 2t + 3c = 2N + 1. It gives 2T + 3C + 2e = 2M + 1. One fewer cell would require at least C + 9 remaining lines. That would give 2T + 3(C + 9) > 2M + 1 whenever e ≤ 13. All the indicated starts are positive.

**Seed check.** The program `shift.py` verifies the following structure in each of the 197 rows. Visible cells with the lowest c singleton sums lie on disjoint cycles whose edges give the highest c sums. The other visible cells, called anchors, each have a singleton line and two double lines. They meet hidden cells of values 1 and 2 on those double lines. Each hidden cell supplies three such incidences. These properties follow from inspecting every line, independently of the layout search.

**Construction.** Use the same residue positions as in the odd expansion. For the cycle cells use the same three-color values with e subtracted from each. Their singleton sums give the first C targets, starting at T. Each edge loses 2e, so the C edge sums now start at T + M − C − e and end at T + M − 1 − e. The uncovered intervals are

    [T+C, T+M−C−e−1]    and    [T+M−e, T+M−1].

Their lengths are L − e and e, where L = M − 2C = 9W(2s − N). Thus L ≥ 81 and both lengths are multiples of three. Partition each interval into consecutive triples. Keep the hidden values **1 and 2** on every copy. Assign each of the L/3 anchor copies the first member of a distinct triple. Its singleton line and its two double lines then give the three members exactly. Every occupied entry stays positive, completing the construction.

**Reuse on other sides.** The same argument works for any positive-start seed with 0 < 2c < N, 2t + 3c = 2N + 1 and the checked cycle and anchor structure above, whenever T > 0. The two hidden values need only be assignable. For example, join the two hidden neighbors of each anchor by an edge. If the resulting graph is bipartite, assign values 1 and 2 to its two parts. This condition suffices because the construction assigns fresh values to every anchor.

**A limit of this method.** For 32 side-34 seeds and 33 side-35 seeds, C ≥ L. If the cycle sums occupy the two specified intervals and the anchor and hidden incidences stay fixed, the remaining sums can be filled for 0 ≤ e ≤ 13 **only if 3 divides e**, even with arbitrary signed hidden values. This restriction concerns that particular construction.

To see this, subtract T + C from the remaining targets. The blocks become [0,L−e−1] and [L−e+C,L+C−1]. Two values in one block differ by at most C in absolute value. Crossing between blocks requires a difference of at least C + 1. A single hidden value w therefore sends all three incident anchors across in the same direction if |w| > C, and otherwise sends none across. Count the upper-block sums. Before adding hidden offsets, each upper anchor contributes three. Each hidden cell changes the total by 0 or ±3. The final count e must be divisible by three. A different choice of cycle sums or incidences could still attain the bound at other starts.

## Fourteen consecutive starts at four larger sides

The divisibility restriction above leaves nine starts uncovered. We can attain all nine by changing the edge sums. The table gives the **exact minimum throughout each listed interval** and at every reflected start. It makes no claim about the minimum at the next smaller start.

| Side | Positive starts | Minimum | Cycle cells c | Anchors | Hidden cells |
|---|---|---:|---:|---:|---:|
| 96 | 7,021 through 7,034 | 13,833 | 13,743 | 54 | 36 |
| 99 | 7,642 through 7,655 | 14,724 | 14,499 | 135 | 90 |
| 102 | 7,912 through 7,925 | 15,615 | 15,525 | 54 | 36 |
| 105 | 8,560 through 8,573 | 16,560 | 16,335 | 135 | 90 |

**Two permutations suffice.** Here n is the larger side, N = 3n² and s is the claimed minimum. Set c = 5N − 9s = 3q and h = (c−1)/2. For each row c is odd, N − 2c ≥ 15, and the largest listed start T₀ satisfies 2T₀ + 3c = 2N + 1. At T = T₀ − e with 0 ≤ e ≤ 13, one fewer cell would require at least c + 9 remaining lines. But 2T + 3(c + 9) = 2N + 1 + 27 − 2e > 2N + 1. This proves the lower bound.

Each file `band<n>.json.gz` supplies a support with disjoint cycles and an anchor arrangement of the kind described above. Every cycle vertex has one singleton line and shares its other two lines with its two neighbors. Every anchor has a singleton and meets a hidden 1 and a hidden 2 on its other two lines. The verifier checks these incidences directly. Flatten the cycles in file order. Two permutations of 0 through c − 1 label the same vertices. For adjacent labels u,v write y = u + v − h. The lists of y, including closing edges, are exactly

- **ordinary** — the integers 0 through c − 1,
- **modified** — the integers −2 through c, omitting q − 2, q − 1 and q.

The omitted triple is forced if one seeks a single three-term gap in that longer range. The total of all y is independent of the permutation, since each vertex occurs twice. The three added values −2, −1 and c sum to c − 3, so the omitted triple must have mean q − 1. This identity specifies a target for the search. It does not guarantee a permutation.

**Filling the gaps.** Write e = 3k + r with 0 ≤ r ≤ 2. Use the ordinary labels for r = 0, the modified labels for r = 1 and their complements c − 1 − u for r = 2. Put T + u at each cycle vertex with chosen label u. The first c targets are the singleton sums. The edge sums are 2T + h + y. Complementation replaces y by c − 1 − y.

Set b = T + N − c − 3k. The identity above gives 2T + h = b − r. In half-open interval notation the edge sums are therefore

| r | Span | Omitted interval |
|---|---|---|
| 0 | [b, b+c) | None |
| 1 | [b−3, b+c) | [b+q−3, b+q) |
| 2 | [b−3, b+c) | [b+2q−3, b+2q) |

For example, on side 96 at T = 7033 we have c = 13743, q = 4581, b = 20938 and r = 1. The first 13743 targets end at 20775. The next 159 targets form 53 triples. The edge sums run from 20935 through 34680 except for 25516, 25517 and 25518. The last anchor gives exactly this triple.

In general the interval between the singletons and the edge span has length N − 2c − 3k, reduced by three if r ≠ 0. The top interval has length 3k. These lengths are nonnegative multiples of three, and the omitted interval, when present, has length three. Together they give (N − 2c)/3 triples. Assign their first values to the anchors in order, keeping the hidden values 1 and 2. Every target now occurs once. Negation proves the reflected cases.

The program `bands.py` validates the geometry, permutations and adjacent sums before rebuilding each array. Two independent summation routines check all 112 signed arrays, each evaluating 3,397,464 line sums. Lean also proves the lower bound for all four intervals and their reflections in `NumberCube.large_band_lower`, without assuming the constructions. The general implication from the line-coverage hypotheses to minimality is formalized in `NumberCube.ThreeGap.minimum`. The four concrete geometries and labelings are checked by computation. A construction of such permutations for every eligible cycle layout remains open here.

## Verification and formal scope

From this directory run the following commands with Python 3.9 or newer and its standard library.

```sh
python3 -B audit.py
python3 -B verify.py
python3 -B verify.py 34 1100 --check Cube-34-1100.json
python3 -B verify.py 35 926 --summary
python3 -B verify.py 35 -4600 > reflected.json
python3 -B check_lean.py
python3 -B families.py
python3 -B families.py --expand 3
python3 -B families.py --expand 5
python3 -B lift.py 35 953 3
python3 -B shift.py 34 881 3 12 --cells > side102.json
python3 -B shift.py 35 953 3 12 --reflect
python3 -B shift.py --audit 3
python3 -B shift.py --audit 5
python3 -B bands.py
python3 -B bands.py 96 7033 --cells > side96.json
```

The dense verifier checks both tables, inverse ranges, tails and example files. The family tests check geometry and reconstruct 3,193 ordinary expansions at factor three and 2,995 at factor five. The shift audits separately build all 985 arrays at each factor, including the unshifted cases.

Lean proves the general lower bound in `NumberCube.corrected_floor_lower` and the tails in `NumberCube.tail_minimum`. Theorems `NumberCube.window34` and `NumberCube.window35` establish the exact values for 1097 ≤ t ≤ 1111 and 925 ≤ t ≤ 940, respectively, including both signs. The named examples are `NumberCube.side34_start1100` and `NumberCube.side35_start926`. Other finite starts use direct computational verification.

The scaling lower bound is `NumberCube.scaled_support_lower`. The additional theorems `NumberCube.shifted_lower` and `NumberCube.separated_count` prove the shifted lower bound and the divisibility argument for the abstract incidence structure. The expansion constructions and the application to the 197 seeds use the written proof and the checks above.

The script `check_lean.py` matches all 31 packed arrays and line orders to the tables and checks 15 saved Lean replay records against source files, statements and manifests. It does not invoke Lean. Twelve modules are new. The scaling, shifted lower bound and separated-block lemmas come from earlier work. Receipts concern the named sources relative to their installed imports.

For a fresh check use a scratch copy of `lean/` with Lean 4.33.1, Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. The five shared source files are included from the [earlier research](https://github.com/Digital-ZEL/open-math-agents/tree/792a32a21dd82bfd402f4211a201cdf55ccad443/research). Run in Bash

```bash
set -e
cd lean
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor ScaledSupport Shifted Separated ThreeGap BandLower Band34Part{1..4} Window34 Band35Part{1..4} Window35
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
printf 'import ScaledSupport\nimport Shifted\nimport Separated\nimport ThreeGap\nimport BandLower\nimport Window34\nimport Window35\n#print axioms NumberCube.scaled_support_lower\n#print axioms NumberCube.shifted_lower\n#print axioms NumberCube.separated_count\n#print axioms NumberCube.ThreeGap.minimum\n#print axioms NumberCube.large_band_lower\n#print axioms NumberCube.window34\n#print axioms NumberCube.window35\n' | lean --stdin
```
