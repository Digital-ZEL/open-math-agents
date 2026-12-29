# One optimal support up to the first jump

**Prescribed consecutive line sums on every odd cube**

29 December 2026

An integer cube of side n has N = 3n² axis-parallel lines. Require their sums to be a, a+1, …, a+N−1 in any order. Let μ(n,a) be the least number of nonzero cells. Negating the entries interchanges a and 1−N−a. Write t = max(a,1−N−a), W = (N+1)/2 and L = (N+29)/4 for odd n.

> **Common support theorem.** For every odd n ≥ 5, one set of W positions works for every 1 ≤ t < L. With a = t all W entries are strictly positive. Their negatives work for the reflected starts. Even signed competitors need at least W cells. At t = L they need at least W+1.

This fills the gap between the [shorter common support](https://github.com/Digital-ZEL/open-math-agents/pull/32) and the [upper construction](https://github.com/Digital-ZEL/open-math-agents/pull/26). In particular, all integer starts on all odd sides now have an exact minimum. The gain comes from replacing a search for each first sum by 25 labeling patterns for one small graph.

| Side n | W positions | Last positive start at W | First at W+1 |
|---:|---:|---:|---:|
| 5 | 38 | 25 | 26 |
| 51 | 3,902 | 1,957 | 1,958 |
| 71 | 7,562 | 3,787 | 3,788 |
| 99 | 14,702 | 7,357 | 7,358 |
| 223 | 74,594 | 37,303 | 37,304 |
| 1,000,001 | 1,500,003,000,002 | 750,001,500,007 | 750,001,500,008 |

On side 71 the last interval runs from 3,787 to 18,909. With coordinates starting at zero, the line parallel to z at (69,69) has entries 11,346 at z = 69 and 7,563 at z = 68. It realizes the largest required sum. The same positions work all the way back to a = 1.

The [source question](https://mathoverflow.net/questions/162476/) lets the interval vary. This research prescribes it and minimizes support. The [catalog declaration](https://lefttosolve.com/p/mo-162476/agent.txt) fixes twelve sums. Its translation remains under review.

<!-- page -->
## The minimum and the obstruction

For every odd n ≥ 7 put K = ⌈5n²/3⌉. The complete answer is

| Reflected start | Minimum μ(n,a) |
|---|---|
| t ≤ 0 | W−1 |
| 1 ≤ t < L | W |
| t ≥ L | min(K, W+1+max(0, ⌊(2(t−L)−1)/27⌋)) |

The first and third rows use [intervals containing zero](https://github.com/Digital-ZEL/open-math-agents/pull/18), the [odd upper range](https://github.com/Digital-ZEL/open-math-agents/pull/26) and the [previous finite classifications](https://github.com/Digital-ZEL/open-math-agents/tree/9a79fd5acf377bec7b6c301422ef10550bdd9a85/research) through 49. On side five the same formula works except at t = 53, where the minimum is 41. See the [geometric exclusion](https://github.com/Digital-ZEL/open-math-agents/blob/9a79fd5acf377bec7b6c301422ef10550bdd9a85/research/uniform-starts/endpoints/obstruction53-hand.md). On side three the minimum is 14 for t ≤ 0 and 15 otherwise.

### Why the plateau must end

Reflect to a = t > 0. Every line is occupied. An occupied cell is visible if it is alone on a line. It cannot be alone on two lines, since the sums would repeat. With w occupied and V visible cells, counting incidences gives 3w ≥ 2N−V and V ≤ w. Thus w ≥ W.

Remove singleton lines and lines through hidden cells. The number B left is at least N−V−3(w−V) ≥ 5N−9w. Select two cells on each remaining line. Their weights are distinct positive singleton sums across cells. Each cell can be selected at most twice. The total of the selected weights is at least twice the sum of the B smallest targets and at most the sum of the B largest. For B > 0 this gives 2t+3B ≤ 2N+1.

If w = W then B ≥ (N−9)/2, so t ≤ L. Equality requires V = B+3, exactly two hidden cells on six different lines, and two cells on every nonsingleton line. The smallest B weights occur twice each among the selections. The remaining three visible cells must each meet both hidden cells. Two points that share no line have at most two common neighbors, the other two corners of a coordinate rectangle. This contradiction proves the jump. The Lean module Odd contains the signed exclusion.

<!-- page -->
## A graph with just two hidden positions

Call a line containing one occupied cell a singleton. A line containing two gives an edge between them. We use a graph on 38 vertices inside the last five symbols of each axis. Vertices 0 and 1 are joined by three internally disjoint paths with respectively 4, 8 and 24 interior vertices. Only the two endpoints have no singleton. The 36 singletons and 39 edges account for all 75 lines.

The ordered triples in `theta.json` give the embedding. The paths run from 0 through the consecutive index ranges 2–5, 6–13 and 14–37, then to 1. To verify it, group the 38 triples by each of their three pairs of retained coordinates. The lists of indices of the resulting groups are exactly the 36 singleton lists and 39 edge pairs. The Lean theorem `Theta.embedded` checks the incidence data.

### What remains to be placed

Every other component will be a hexagon. Each of its six vertices contributes one singleton and one edge to the next vertex, including the closing edge. No line joins different components. With q = (n²−25)/4 we need exactly q hexagons, because

    75 + 12q = 3n²,           38 + 6q = (3n²+1)/2.

A line is named by its direction and the two coordinates held fixed. A frame (m,h) uses m exterior symbols and h inner symbols per axis. It covers the lines for which at least one fixed coordinate is exterior. It therefore has m(m+2h)/4 hexagons. The reserved h symbols come last.

### Finite placement certificates

The thirteen ordered lists in `shells.json` give the frames below. The hexagons are in cyclic order. In each direction the projected pairs identify all the singleton and neighbor lines. The incidence check and the count of allowed pairs show that no permitted line is missed.

| Exterior m | Inner h | Hexagons, in the same order |
|---|---|---|
| 12 | 5, 7, 9, 11 | 66, 78, 90, 102 |
| 16 | 1, 5, 7 | 72, 104, 120 |
| 18, 20, 22 | 5 | 126, 150, 176 |
| 24, 26, 30 | 5 | 204, 234, 300 |

The basic box on two symbols per axis is the cycle 100, 110, 010, 011, 001, 101. It covers all four pairs in each projection.

<!-- page -->
## Fitting the graph into large cubes

For n = 53 and for every odd n ≥ 57, choose the row of the following table and write n = 12r+c. Then r ≥ 3. The center on the last c symbols consists of the five-symbol graph and a frame (c−5,5).

| n modulo 12 | Center c | Shared h | k = (c−h)/2 |
|---:|---:|---:|---:|
| 1 | 25 | 7 | 9 |
| 3 | 27 | 7 | 10 |
| 5 | 17 | 5 | 6 |
| 7 | 31 | 7 | 12 |
| 9 | 21 | 7 | 7 |
| 11 | 23 | 7 | 8 |

Group the first 12r symbols into M = 6r consecutive pairs. Pair indices in one residue class modulo r form a cluster of twelve symbols. On each cluster and the last h center symbols use a frame (12,h). The remaining center symbols form k pairs. We still have to cover projections between different clusters and between a cluster and a remaining center pair.

### Three differences at once

Work modulo M. For d in 0,…,M−1 put p = 2d for d < 3r and p = 2d+1 otherwise. Retain M−6−k choices for which d, p and p−d are all nonzero modulo r. Each projected difference is injective on these choices. For p use parity and injectivity on each half. For p−d the two halves give d and d+1 with only a possible collision at zero.

There are enough choices. Reject six multiples of r. The upper half loses at most three more for d+1. When r is even, 2d costs three additional lower-half choices. When r is odd, 2d+1 costs three upper-half choices instead. Thus at most twelve choices fail, and 6 ≤ k ≤ 12. The theorem `ThetaDiff.residual` checks the three injections and all three complement sizes.

Use all translates of (0,d,p) on pair indices. In each projection, biject the k unused eligible differences to the k remaining center pairs on the missing axis. For each match take all translates of the two outer indices with that center pair fixed. Each outer index occurs once on each of those two axes per match. This covers every outstanding projected pair once. Put one box hexagon on each resulting triple of pairs.

<!-- page -->
## The small and intermediate sides

Nine sides use the five-symbol graph by itself or with a single surrounding frame. They are 5, 17, 21, 23, 25, 27, 29, 31 and 35.

### Two equal outer groups

Five more sides have n = 3m+h. Put the center on the last m+h symbols, using the graph and a frame (m+h−5,5). Use frames (m,h) on each of the first two groups of m and the shared last h symbols.

| Side | Group m | Shared h | Center m+h |
|---:|---:|---:|---:|
| 41 | 12 | 5 | 17 |
| 45 | 12 | 9 | 21 |
| 47 | 12 | 11 | 23 |
| 49 | 16 | 1 | 17 |
| 55 | 16 | 7 | 23 |

The outstanding projections go between different groups among the first three groups of size m. Put k = m/2 and number the pairs of symbols in each group from 0 to k−1. For every i,j take pair i from the first group, pair j from the second and pair i+j modulo k from the third. Use all six assignments of the groups to the axes. Any two numbers in their respective groups determine the third. This covers the outstanding pairs exactly once with boxes.

### Eleven finite tables

For sides 7, 9, 11, 13, 15, 19, 33, 37, 39, 43 and 51 we use separate explicit supports. The files in `small` give all **7,145** positive rows on these sides. After XZ decompression the first W unsigned 32-bit words encode distinct positions as n²x+ny+z. They are followed by L−1 rows of W unsigned 16-bit weights. All words are little-endian.

For each row check positive weights, put them on the indicated cells, sum along all three axes and sort. The result for row t is precisely the integers t through t+N−1. A second computation sums directly into the three projected arrays. Negation proves the reflected cases. These finite checks are part of the proof and can be replayed from the packet. No successful search trace is required to trust a table.

<!-- page -->
## Twenty-five patterns suffice

The placements above leave one labeling problem on the 38 vertices and q hexagons. Split the hexagons into two ordered groups of sizes u and v with u+v = q. Each seed in `theta.json` assigns an integer affine form c+bu+dv to every core vertex. A hexagon in either group has six forms c+bu+dv+si, where i starts at zero in that group.

| Desired t | Seed | u | v |
|---|---:|---:|---:|
| 1 through q+1 | 1 | q+1−t | t−1 |
| q+2 through q+23 | t−q | q | 0 |
| q+24 through 3q+25 | 24+e | j | q−j |

In the last row, write t−q−24 = 2j+e with e equal to zero or one. Then 0 ≤ j ≤ q. The seed starts are respectively 1+v, the seed number plus u+v, and the seed number plus 3u+v. This supplies every t through 3q+25 = L−1, including q = 0.

### Why the weights work for all counts

Core forms have positive constant term and nonnegative slopes. For a member of group u replace u by i+1+slack. The new constant is positive and all new slopes are nonnegative. The same check holds for group v. This proves strict positivity.

A mark is a singleton value or the sum at the ends of an edge. There are 75 fixed marks. In each group the six singleton and six edge forms run through arithmetic progressions. Reverse negative steps. Unit steps give consecutive blocks. Step-two progressions pair off with first terms one apart to fill consecutive blocks of twice the length. The file `ThetaLabels.lean` lists the block order for each seed. Starting at the specified t, the end of each half-open block equals the start of the next as an identity of affine forms. The final endpoint is t+75+12(u+v). Empty blocks cause no gap.

The kernel checks these identities in `Theta.positiveCoverage`. Every target occurs, and the number of marks equals the length of the interval. Thus each occurs once. Together with the placements and finite tables this proves the theorem.

At the final start seed 25 has u = q and v = 0. The two hidden weights are 8 and 12+2q. Their sum 20+2q equals the [sharp upper bound](https://github.com/Digital-ZEL/open-math-agents/pull/34) for the first offset. This observation applies to the graph construction.

<!-- page -->
## One decisive test for affine progressions

We give a second check that also applies outside the cube problem. Compare two multisets of progressions with integer-affine starts and counts on nonnegative integer parameters. Counts must be nonnegative everywhere. Steps are fixed nonzero integers. Keep multiplicities by giving the two sides opposite signs. Reverse descending progressions first.

> **Decisive substitution.** One explicitly computed parameter vector suffices to decide equality for every parameter vector. The test can be made without expanding any progression, even when a count has hundreds of digits.

### Proof by endpoints

For any assignment form the Laurent polynomial whose coefficient at exponent z is the signed multiplicity of z. A row of first term A, length C and step d > 0 contributes a signed multiple of Xᴬ(1−Xᵈᶜ)/(1−Xᵈ). Multiply by the product of 1−Xᵈ over distinct d. It is nonzero, so cancellation is reversible. Each remaining exponent is an affine form A or A+dC shifted upward by at most the sum of the other steps.

Bound each coefficient of those forms, including the constant, in an integer interval of width wⱼ. Use place values B₀ = 1 and Bⱼ₊₁ = Bⱼ(wⱼ+1). Evaluating at the parameter vector (B₁,…,Bₖ) separates all distinct coefficient vectors. Subtract the coordinate minima and read the resulting digits by successive divisions. Thus cancellation at this vector occurs only between identical forms and persists under every substitution. The converse is immediate.

### An exact integer test

At this assignment let cᵢ be the signed multiplicities and Pᵢ the finite progressions. The sum of squared multiplicity differences is the sum over ordered pairs i,j of cᵢcⱼ times the size of Pᵢ ∩ Pⱼ. Compute each size by solving the two congruences and clipping their common progression to the two intervals. Zero is equivalent to equality. Otherwise a binary search on prefix energies finds the first differing integer. Its two multiplicities give a directly checkable counterexample.

The 25 cube identities each use the vector (78,1014). A second algorithm cancels the shifted endpoint vectors directly. It agrees in all 25 cases. The Lean proof uses finite differences against arbitrary integer test functions and proves the criterion in `AffineIdentity.energy_test`. The Python intersection implementation is checked separately.

<!-- page -->
## Reproduction and scope

Use Python 3.12 in the packet directory. NumPy is optional for the dense checks. The proof and the checked data suffice to build a witness directly.

```bash
sha256sum -c SHA256SUMS
python3 -B odd_minimum.py 71 --support 7562
python3 -B staircase.py 71 3787 > /tmp/cube71.json
python3 -B staircase.py 71 3787 --check /tmp/cube71.json
python3 -B locate.py 71 3787 18909
python3 -B access.py 71 3787 --line z 69 69
python3 -B audit.py symbolic
python3 -B audit.py plateau --jobs 4
python3 -B check_lean.py
```

The common-support audit checked 138,294 signed arrays on every odd side from 5 to 81, with 1,670,947,122 line sums per method. The large-side samples and outside-range runs checked another 4,554 arrays. The two directions of line lookup agree with full enumeration and with each other on tests up to 401-digit sides. On formula sides they take a bounded number of integer operations. Bit cost depends on the size of the input.

### What the kernel checked

The 27 modules include six imported dependencies, nine new general results with receipts and twelve concrete minima bracketing the jump on sides 71, 73, 75, 77, 79 and 81. Independent kernel replay passed for all modules. All 21 recorded object hashes matched. The general labels, positivity, local geometry and difference counts are formalized. Assembling the embeddings is a written argument. The eleven finite tables are numerical certificates. There is no single Lean theorem combining all these steps.

### Independent construction

The six sides above also admit a different common support, obtained by labeling a long path. All 26,082 positive rows were reconstructed from compact recipes and checked against the originals. For each of the last four starts in each size their two hidden weights attain the sum bound. For instance at (71,3787) the path gives 101 and 2,427, while the graph gives 8 and 2,520.

See `REPLAY.md` for commands, dependencies, the scope of each checker and the path recipes. See `METHOD.md` for interpolation, universal identity checks and counterexamples.
