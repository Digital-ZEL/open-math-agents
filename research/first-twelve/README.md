# Twelve starts beyond zero

**Optimal signed integer cubes for every odd side from five, and a complete answer on side 55**

29 December 2026

An n by n by n array of integers has N = 3n² lines parallel to the axes. Require their sums to be the consecutive integers a, a+1, …, a+N−1 in some order. Write μ(n,a) for the least number of nonzero cells. Negating the entries exchanges starts a and 1−N−a. Put t = max(a,1−N−a).

> **Theorem 1.** If n is odd, n ≥ 5 and 1 ≤ t ≤ 12, then μ(n,a) = (3n²+1)/2. In the positive orientation all the nonzero entries can be chosen positive.

On side 99, for example, each start from 1 to 12 needs exactly **14,702 cells**. This also holds for starts −29,414 through −29,403. Side three is exceptional. It requires fifteen cells at these starts, by `NumberCube.three_minimum` in UniformStarts.

### Why one additional cell suffices

When zero is among the targets, the earlier construction on large odd sides leaves one line empty and uses (N−1)/2 cells. We insert a cell with value t on that line. It changes two other lines. Two choices of position let us control exactly which sums change. A family of 72 finite labelings works for arbitrarily many additional six-cycles. Each cycle describes a list of cells in which consecutive cells share a line, including the last and the first.

### Why fewer cells cannot work

For t positive, every line is nonempty. A cell cannot be the sole occupied cell on two lines, since their sums would coincide. With w occupied cells there are at most w singleton lines. Counting incidences gives 3w ≥ 2N−w, hence w ≥ ⌈N/2⌉. This permits all signed competitors.

### Scope

The [MathOverflow question](https://mathoverflow.net/questions/162476/) allows the interval to vary. Here we prescribe its first sum and minimize support. The [catalog declaration](https://lefttosolve.com/p/mo-162476/agent.txt) fixes twelve sums and remains on hold. This is a separate optimization result.

<!-- page -->
## The two places to insert a cell

Use the [zero-interval layout](https://github.com/Digital-ZEL/open-math-agents/pull/18). Before insertion every occupied cell lies alone on one line and shares each of its two other lines with a neighbor on a cycle. The only empty line is parallel to the x axis. There is a 22-cycle, a 15-cycle, 3j four-cycles and q six-cycles, where

    0 ≤ j ≤ 5,        N = 75+24j+12q.

Number the vertices consecutively from zero in this order. Vertex i has label wᵢ and successor σ(i) in its cycle. Before any changes, its marks are the singleton wᵢ and the sum wᵢ+wσ(i). Represent the empty line as (x,o,o).

### Placement D on two double lines

Put t at (o+1,o,o). Its y and z lines formerly held pairs {29,30} and {34,35}, in some order. The two edge sums now gain t. Use the vertex labels as the weights of all old cells.

### Placement S on two singleton lines

Instead put t at (o+4,o,o). The two other lines formerly held vertices 4 and 6 separately. Give each of these old cells its label minus t. This preserves their labels as line sums. The four edges beginning at 3, 4, 5 and 6 each lose t. All other marks are unchanged. Every old singleton label exceeds t, so the two reductions keep the weights positive. The changed lines now contain two cells each. In both placements the added cell is alone on the formerly empty line.

### Placement in the actual cube

For sides 11, 13, …, 23 take just the corresponding center, with b = (n−5)/2 and r = 0. For larger layouts on page three use n = 12r+2b+5. Then j = b mod 6. The coordinate o is 12r for b ≤ 5 and 12r+2b otherwise. The function `geometry_check` in early.py checks both choices directly in all seven centers, including the missing line, the cyclic order and every singleton. External blocks do not meet any line through the inserted cell.

<!-- page -->
## Extending the center

For n = 47 use r = 3, b = 3. For odd n ≥ 49 put r = ⌊(n−13)/12⌋ and b = (n−12r−5)/2. Thus r ≥ 3 and 4 ≤ b ≤ 9 in the latter case. The center uses the last 2b+5 symbols on each axis. All its pairs of coordinates are reserved, including the empty line’s pair.

### The outer symbols

Split the first 12r symbols into M = 6r successive pairs. Group their indices by residue modulo r. On the twelve symbols of each group and the last center symbol, place the 42 six-cycles in the cluster tile. It omits every projection onto two copies of the last symbol. Within its other projections it has exactly the required incidences. The function `verify_outer_tiles` checks each projection and the two neighbors of every vertex, both for the cluster and for a single six-cycle.

There remain k = b+2 pairs of center symbols per axis, excluding that last symbol. For outer pair indices modulo M, choose M−6−k differences d such that d, p and p−d are all nonzero modulo r, taking

    p = 2d for d < 3r,       p = 2d+1 otherwise, modulo M.

The p values are distinct by parity and injectivity on each half. The third differences are d or d+1 on the two halves. Their only possible collision modulo M uses d = 0, already excluded. At most twelve d fail. Six are multiples of r, at most three more fail for p−d and at most three more for p. Indeed the lower half loses three additional residues for p when r is even, and the upper half loses three when r is odd. Since k ≥ 6 this suffices. For (r,k) = (3,5), which needs seven choices, use d = 1,2,4,5,7,8 with p = 2d and the extra pair (10,5).

### Completing the projections

Use every translate (i,i+d,i+p). In each of the three projections exactly k eligible differences are still missing. Match them one to one with the k center pairs in the omitted coordinate. For each match take all translates of the outer pair and this one center pair. Each required pair of indices now occurs once. Fill each triple of pairs with six consecutive corners of a cube in cyclic order, as listed in `zero.HEX`. Each new cycle contributes twelve lines. This gives precisely q = (N−75−24j)/12 such cycles in total, including those inside the center.

<!-- page -->
## Why 72 patterns suffice

For j from 0 to 5 and t from 1 to 12, take the record in positive.json. It specifies a placement, five integers A,B,C,E,F and the fixed cycles. Set M₀ = t+74+24j. Form the following nondecreasing list of cuts, counting repetitions. Write Z = min(B+C,E+F).

    A+2, A+2, B, A+B+1, E, A+E+2, F, A+F+1, C, A+C+2, Z, Z

Let h(x) count the cuts at most x. The finite checks verify that all cuts lie between t+1 and M₀+1 and that |B+C−E−F| = 1. Replace each fixed label x by x+h(x)q.

### Compare both coefficients

A singleton contributes the pair (x,h(x)). An edge with endpoints x,y contributes (x+y+δ,h(x)+h(y)), where δ is the adjustment on page two. The 9,648 checked pairs across the 72 records give exactly (z,h(z)) for t+1 ≤ z ≤ M₀ in their respective records. Thus every fixed mark occupies the prescribed position for every q. Each cut d opens a gap of q integers immediately before the shifted value of d. Count repeated cuts separately and allow a cut at M₀+1 to open a final gap.

### Fill the gaps

For i = 0,…,q−1 use this cyclic list on one six-cycle, with D = 2(q−i)+A.

    D,  2q+B+i,  8q+C+i,  D+1,  4q+E+i,  6q+F+i

The first and fourth vertices interleave in the first gap of length 2q. Number the vertices on this row from one. The next eight gaps in order come from vertex 2, edge 1–2, vertex 5, edge 4–5, vertex 6, edge 6–1, vertex 3 and edge 3–4. The last two edge progressions start at 10q+B+C and 10q+E+F and have step two. They interleave in the final gap of length 2q. This also works at q = 0.

The new cell supplies t. There are now exactly N marks covering [t,t+N−1]. On sides 5, 7, 9 and 25, 27, …, 45 use the 168 independently rechecked arrays in small.json.xz. These earlier examples cover all remaining odd sides below 47. This completes Theorem 1.

<!-- page -->
## Every start on side 55

**Theorem 2.** Let t = max(a,−9074−a). The following table gives μ(55,a) for every integer a.

| Reflected first sum t | Minimum support |
|---|---:|
| −4,537 through 0 | 4,537 |
| 1 through 2,275 | 4,538 |
| 2,276 through 2,289 | 4,539 |
| 2,290 through 9,066 | 5,042 − ⌊(18,160−2t)/27⌋ |
| 9,067 and above | 5,042 |

The [zero-interval theorem](https://github.com/Digital-ZEL/open-math-agents/pull/18) gives the first row. On the second row the incidence bound on page one gives 4,538. The file `paths55.json.xz` supplies 2,275 matching witnesses. Each line of the decompressed file is a JSON array. The first gives 4,538 coordinates, followed by one weight vector per start in increasing order. A path on 4,534 vertices and four extra cells provided the layout. Verification uses only the resulting array and its sums.

The [previous odd-side theorem](https://github.com/Digital-ZEL/open-math-agents/pull/26) applies at t ≥ (3·55²+29)/4 = 2,276. Substitution gives the last three rows. At 2,276 the exceptional lower bound excludes support 4,538. At 2,290 the ordinary counting bound rises to 4,540. From 9,067 onward an affine construction achieves the final constant value.

### Independent checks

One method accumulates three sparse line totals per entry. The other fills a dense cube and sums slices in all three directions. Each also checks support against a lower bound. The side-55 run covered both orientations for every folded start from −4,537 through 9,068 and a large tail example, counting the symmetric interval twice. Each method checked **246,967,050 sums in 27,214 arrays**.

For Theorem 1 both methods separately checked **58,004,928 sums in 1,920 arrays** on 80 sides through 223. This includes the independent insertion construction at side 55. The symbolic identities and the placement argument cover arbitrarily large odd sides.

<!-- page -->
## Reproducing the results

Use Python 3.10 or later. Each JSON entry pairs three zero-based coordinates with a weight. Omitted entries are zero. For n = 55 the generator uses the path table below the jump. On other odd sides from five it supports the first twelve positive starts and their reflections. The included earlier formulas also handle zero-containing intervals and the upper range on odd sides from 51.

```sh
sha256sum -c SHA256SUMS
python3 -B staircase.py 55 2275 --check Cube-55-2275.json
python3 -B staircase.py 99 12 --check Cube-99-12.json
python3 -B staircase.py 67 2 --check Cube-67-2.json
python3 -B staircase.py 99 -29414 > reflected.json
python3 -B staircase.py 99 -29414 --check reflected.json
python3 -B audit_early.py --jobs 4
python3 -B audit55.py --jobs 4
python3 -B check_lean.py
```

### What Lean verifies

`NumberCube.MarkedLines.firstTwelve` proves coverage of the adjusted marks for every row count. This theorem extends `firstEight` with 24 more patterns. The geometric placement uses the written argument and checked tiles. Four additional Lean theorems verify the exact positive minima on side 55 at 1, 2,275, 2,276 and 2,290. The full path table and the small-side tables use numerical verification. The Python receipt checker does not run Lean.

### Independent kernel replay

Use Lean 4.33.1 with Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. Run in a clean copy of the lean directory using Bash.

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor \
         IntervalSamples MarkedLines MarkedSeeds MarkedMore Band55At1 \
         Band55At2275 Band55At2276 Band55At2290
do
    lean -DautoImplicit=false -o "$m.olean" "$m.lean"
    leanchecker -v "$m"
done
```
