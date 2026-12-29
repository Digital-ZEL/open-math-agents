# When zero is among the line sums

**The minimum number of nonzero entries in a signed integer cube**

29 December 2026

In an n by n by n array of integers, prescribe the sums of the N = 3n² axis-parallel lines to be a, a+1, …, a+N−1 in some order. The support counts the nonzero entries. No bound is imposed on their magnitudes or signs.

> **Theorem.** For every n ≥ 47, if 1−N ≤ a ≤ 0, the minimum support is ⌊N/2⌋. For odd n ≥ 47 these are exactly the N starts attaining that value.

On side 49, for example, each of the 7,203 intervals containing zero needs exactly 3,601 cells. Moving from sums 0 through 7,202 to sums 1 through 7,203 costs at least one more cell.

### Four positive starts

The following minima also hold after negating all the sums. The two rows on side 49 locate a jump of one cell. Together with the [earlier side-99 results](https://github.com/Digital-ZEL/open-math-agents/pull/14), the last row extends the known upper range down to 7,356.

| Side | First sum | Last sum | Minimum | Reflected first sum |
|---:|---:|---:|---:|---:|
| 49 | 1,807 | 9,009 | 3,602 | −9,009 |
| 49 | 1,808 | 9,010 | 3,603 | −9,010 |
| 52 | 2,006 | 10,117 | 4,056 | −10,117 |
| 99 | 7,356 | 36,758 | 14,702 | −36,758 |

The side-52 witness gives an independent check at offset 22, also covered by a separate family of six-cycle constructions.

### Scope

The [MathOverflow question](https://mathoverflow.net/questions/162476/) asks whether some interval works. Here the interval is prescribed and support is minimized. The [catalog translation](https://lefttosolve.com/p/mo-162476/agent.txt) fixes the twelve sums 0 through 11 and remains under review. This note concerns the prescribed-interval problem.

Lean proofs and executable constructions accompany all five results above. The general theorem uses the [previous even-side proof](https://github.com/Digital-ZEL/open-math-agents/pull/16) and a new construction for odd sides.

<!-- page -->
## Why the lower bound forces cycles

Call an occupied cell visible if some line contains that cell and no other occupied cell. Two such lines at the same cell would have equal sums. Thus v visible cells give exactly v singleton lines. At most one line is empty. With s occupied cells, counting their three line incidences gives

    3s ≥ v + 2(N−1−v),      v ≤ s,      4s ≥ 2N−2.

It follows that s ≥ ⌊N/2⌋. If zero is absent, then no line is empty and 4s ≥ 2N. This proves the necessity in the odd case, even when negative entries are allowed.

When N is odd and s = (N−1)/2, both inequalities in the first count must be equalities. Exactly one line is empty. Every occupied cell appears alone on one line and shares each of its two other lines with one other occupied cell. Since two cells share at most one line, the graph of these pairs is a disjoint union of cycles.

### A labeling problem

On a cycle with values x₀,…,xₖ₋₁ the sums are the k values and the k adjacent sums xᵢ+xᵢ₊₁, with subscripts taken modulo k. Call these 2k numbers the marks of the cycle. We must cover all targets except zero exactly once. The empty line supplies zero.

Negating all entries replaces a by 1−N−a. Work with the larger start t = max(a,1−N−a). For a target interval containing zero write m = −t. Then 0 ≤ m ≤ (N−1)/2 and the target interval is [−m,N−1−m].

### Even sides

For n = 2k, use k² blocks of side two. Their pair indices are i, j and i+j modulo k, so every line meets just one block. Six occupied corners in cyclic order 100, 110, 010, 011, 001, 101 give a six-cycle. A special first block handles t = 0.

For t < 0 the earlier induction with q = k² rows splits off p = q−⌊(3q−t)/15⌋ rows at the upper end when q ≥ 13, reflecting again at each step as needed. The upper start lies between 3p−14 and 3p, where the fifteen-start theorem applies. The 517 small cases and the proof of this induction are included in EvenCore and EvenMiddle. In fact the even result extends six starts beyond each endpoint.

<!-- page -->
## Building the odd layout

Write n = 12r+2b+5. For 47 take (r,b) = (3,3). Otherwise divide n−13 by 12, take r as the quotient and b as four plus half the remainder. Thus r ≥ 3 and 4 ≤ b ≤ 9 in the latter case. Set j = b mod 6.

Reserve 2b+5 central symbols on each axis. Group the other symbols into 6r pairs numbered modulo M = 6r. Pairs in the same residue class modulo r form a cluster of twelve symbols. The last central symbol is shared with every cluster.

### Local cycles

The seven centers in `tiles.json` each have one vacant line, one cycle of length 22, one of length 15, 3j squares and b(b+3)+2(b−j) six-cycles. The cluster tile has 42 six-cycles on thirteen symbols and never uses a projection with both symbols shared. Consequently no occupied line of one local tile meets an occupied cell of another. The certificates check the singleton line and successor line at each cell.

### Joining the groups

A triple of pair indices specifies a block of side two. Place a six-cycle in it. We require each projection onto two pair indices from different groups exactly once. There are k = b+2 central pairs, excluding the shared symbol.

For outer pairs use differences d, p, p−d modulo M, none divisible by r. Take p = 2d for d < 3r and p = 2d+1 modulo M otherwise. Both p and p−d are injective on the retained d. For p this follows from parity, and p−d equals d or d+1. At most twelve choices are excluded, six for d, three further for p−d and at most three further for p. Retain M−6−k choices. When (r,k) = (3,5), use d = 1,2,4,5,7,8 with p = 2d, plus (d,p) = (10,5).

For each choice use all triples (i,i+d,i+p). Each projection now lacks exactly k eligible differences. Match these bijectively to the k central pairs in the omitted position, using all translates (i,i+g) for each missing difference g. This covers every required projected pair once. These blocks use no local projection.

Altogether we have the two long cycles, 3j squares, and q six-cycles, where

    q = b(b+3)+2(b−j)+42r+M(M−6−k+3k),
    N = 75+24j+12q,       s = 37+12j+6q.

<!-- page -->
## Removing negative targets

Each six-cycle contributes twelve marks. We remove the most negative 12p targets at a time. It suffices to give p six-cycles covering the positive interval [m−12p+1,m], then negate all their values. The remaining problem has parameters (j,q−p,m−12p) and the same largest target.

For m ≥ 75 take p = ⌊m/15⌋+1. Then p ≥ 6, 12p ≤ m, and

    0 ≤ 15p−m−1 ≤ 14,      3p−14 ≤ m−12p+1 ≤ 3p.

The fifteen-start theorem gives the required rows. For smaller m, the following table describes the entire reduction. The stored lists in `strips.json` specify the actual six values on each cycle.

| Negative targets m | Action |
|---|---|
| 0–23 | Use an affine pattern |
| 24–29 | Remove two six-cycles |
| 30–35 | Use an affine pattern |
| 36–44 | Remove three six-cycles |
| 45–47 | Use an affine pattern |
| 48–74 | Remove ⌊m/12⌋ six-cycles |

The 42 short cases cover 1,980 marks in total. Each removal decreases m. The inequality m < 12q+12 holds initially because m ≤ (N−1)/2, N ≥ 3·47² and 0 ≤ j ≤ 5. It persists after subtracting 12p and guarantees p ≤ q. Thus we reach one of 33 residual values with enough six-cycles left.

### The symmetric interval on side 49

Take a = −3,601, so the largest sum is 3,601 too. We have r = 3, b = j = 4 and q = 586. The successive negative counts and six-cycle counts are

    m       3601    709    133     25      1
    q        586    345    297    288    286

The last step uses the short case ending at 25. The remaining pattern has a single negative mark. Its 85 fixed cells and 286 six-cycles use 1,801 cells. Restoring the 300 removed six-cycles gives exactly 3,601.

<!-- page -->
## One finite check for every remaining size

Write Q for the remaining six-cycle count and u for the remaining negative count. Each of the 6 choices of j and 33 choices of u has a record in `patterns.json`. A record contains five integer parameters (A,B,C,E,F) and cyclic lists for the 22-cycle, the 15-cycle and the 3j squares.

Start with the integer marks from −u to 74+24j−u, omitting zero. Define h(x) as the number of entries at most x in this ordered list, counting repetitions.

    A+2, A+2, B, A+B+1, E, A+E+2, F, A+F+1,
    C, A+C+2, min(B+C,E+F), min(B+C,E+F)

Each entry is positive and at most 75+24j−u. Replace a fixed vertex x by x+h(x)Q. The finite checks verify that the original marks occur exactly once and that h(x)+h(y) = h(x+y) for every edge. Thus every fixed mark z moves to z+h(z)Q, leaving gaps of length Q at the listed cuts. Equal cuts give one longer gap.

### Filling the gaps

For 0 ≤ i < Q use the six values below in order, where D = 2(Q−i)+A.

    D,  2Q+B+i,  8Q+C+i,  D+1,  4Q+E+i,  6Q+F+i

The first and fourth vertices interleave to fill the initial gap of length 2Q. In increasing order the next eight gaps come from vertex 2, edge 1–2, vertex 5, edge 4–5, vertex 6, edge 6–1, vertex 3 and edge 3–4, numbering from one. For example, edge 1–2 has values 4Q+A+B−i and fills [3Q+A+B+1,4Q+A+B+1).

The final two edges have values 10Q+B+C+2i and 10Q+E+F+2i. Their constants differ by exactly one. Together they fill the last gap of length 2Q. This argument includes Q = 0. It proves coverage for every row count using just 198 finite patterns and 26,532 fixed marks.

For the example on side 49 the parameters are (20,30,120,56,93). The last constants are 150 and 149. The two progressions fill [3,009,3,581), leaving the fixed marks above the gap to end at 3,601.

<!-- page -->
## The four positive starts

When t > 0 the incidence count gives v ≥ 2N−3s. Discard singleton lines and all lines meeting a hidden cell, meaning an occupied cell that is never alone. The number B of remaining lines satisfies

    B ≥ N−v−3(s−v) ≥ 5N−9s.

Each visible value is a positive target and different visible cells have different values. Choose two occupied cells on each remaining line. Each cell is chosen at most twice. The chosen sum is at least twice the sum of the B smallest targets and at most the sum of the B largest targets, since each remaining line has only visible cells and zeros. For B > 0 this gives

    2Bt+B(B−1) ≤ B(t+N−1)−B(B−1)/2,
    2t+3B ≤ 2N+1.

### Why side 49 jumps at 1,808

At t = 1,808, suppose s = 3,602. Then N = 7,203 and the two bounds force B = 3,597. This forces v = 3,600 and six distinct lines through the two hidden cells. Every nonsingleton line must have exactly two occupied cells, by equality in the incidence count.

Equality in the sum comparison uses each of the 3,597 smallest targets twice. The other three visible cells must each meet a hidden cell on both of their nonsingleton lines. They must meet both hidden cells, since two distinct cells share at most one line.

The hidden cells share no line. To have a common neighbor they must differ in exactly two coordinates. The only possible common neighbors are the other two corners of that coordinate rectangle. Three are required, a contradiction. This proves s ≥ 3,603.

### Matching witnesses

At the other three positive starts the bound ⌈N/2⌉ suffices. The four JSON arrays attain the four lower bounds. Their coordinate lists allow direct summation in all three directions. Lean checks each list with a sparse certificate, then applies the lower bound for arbitrary signed arrays. Negation proves the corresponding reflected results.

These examples leave other positive starts open. In particular, the two adjacent side-49 values alone do not determine the whole first positive interval.

<!-- page -->
## Reproducing the results

Use Python 3.10 or later in the extracted directory. A sparse entry is `[[x,y,z],value]` with coordinates starting at zero. Unlisted entries are zero. The formula option avoids allocating an array.

```sh
sha256sum -c SHA256SUMS
python3 -B intervals.py 49 -3601 --cells > example.json
python3 -B intervals.py 49 -3601 --check example.json
python3 -B intervals.py 49 1808 --check Cube-49-1808.json
python3 -B intervals.py 1001 -1234567 --formula
python3 -B audit.py --jobs 4
python3 -B check_lean.py
```

The audit checks affine interval identities, short rows and 100,004 decompositions. It constructs 2,492 arrays on 58 sides. Two methods each check 46,525,218 sums. One adds three totals per cell, the other takes slices of a dense cube. Altered entries, duplicate coordinates and shifted intervals serve as negative controls.

The last command checks source and statement hashes, the 14 recorded replays, packed labels, pointers and sparse encodings. It does not invoke Lean. The receipts are relative to their imports. A separate clean build replayed all 24 modules and matched every recorded compiled object.

### Fresh Lean replay

Use a clean copy of `lean/` with Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. Run in Bash.

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts HalfLabels HalfCube HalfScale HalfThirteen \
         HalfFifteen EvenCore EvenMiddle OddLayout SignedRing OddSeed \
         OddPatterns OddStrip OddMiddle ZeroIntervals CubeIntervals \
         DenseNine Odd SharpFloor IntervalSamples Band49At1807 \
         Band49At1808 Band52At2006 Band99At7356
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
```

The main declarations are `NumberCube.zeroIntervals`, `NumberCube.oddIff` and `NumberCube.SignedCore.oddMiddle`. For each listed example use `NumberCube.Band49At1808.sharp` with the corresponding side and start in the name. The checked conclusions use only propositional extensionality, classical choice and quotient soundness.
