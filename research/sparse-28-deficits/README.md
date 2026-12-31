# Sparse halves above 124 edges at order 28

**Theorem.** Every triangle-free graph on 28 vertices with at least 125 edges has a set of fourteen vertices spanning at most fifteen edges.

The new case is a maximal triangle-free graph of maximum degree nine with exactly 125 edges. The construction checks pairs of neighborhoods, then uses at most 1,276 additional choices at a single edge. Two searches over ten-vertex graphs give 46,059 labeled completions between the two deficit patterns. Every completion has a witness using eight neighbors at one end of a full edge and six at the other.

For the general statement, add edges while preserving triangle-freeness. This preserves any lower bound on the number of edges in every half. Maximum degree at least ten is covered by [PR 104](https://github.com/Digital-ZEL/open-math-agents/pull/104). Otherwise the degree sum forces maximum degree nine and at most 126 edges. Equality gives the [regular case](https://github.com/Digital-ZEL/open-math-agents/pull/113). Only the new case remains.

**At maximum degree eight**, a saturated counterexample with minimum residual count 47 must have exactly 111 edges. At minimum 46 it needs 106 through 110. We also restrict four-cycle counts at specific edges in the 111-edge case.

| Maximum degree | Minimum residual | Necessary total edges |
|---:|---:|---:|
| 8 | 44 | 101–108 |
| 8 | 45 | 102–109 |
| 8 | 46 | 106–110 |
| 8 | 47 | 111 |
| 9 | 39 through 43 | 71 + minimum through 81 + minimum |
| 9 | 44 | 115–124 |

**Scope.** These are necessary ranges. All ten pairs from [PR 125](https://github.com/Digital-ZEL/open-math-agents/pull/125) and [PR 120](https://github.com/Digital-ZEL/open-math-agents/pull/120) remain open here. This is a computer-assisted contribution to [Erdős 128](https://www.erdosproblems.com/128), with no prize claim. The proof of the new degree-nine case does not use the degree-eight calculations.

## Finding a full edge that covers the deficits

A graph is saturated, or maximal triangle-free, when every nonedge has a common neighbor. Write d for maximum degree. Full vertices have degree d. Each other vertex has deficit d minus its degree.

Consider first 14d−1 edges, so the deficits sum to two. There is either one vertex of degree d−2 or a pair of degree d−1. A **covering edge** joins two full vertices whose open neighborhoods together contain every deficient vertex.

**Degree nine.** With one deficient vertex, choose one of its neighbors and any full neighbor of that vertex. With two nonadjacent deficient vertices, choose a common neighbor and any of its seven full neighbors. For adjacent deficient vertices, their other neighborhoods are disjoint independent seven-sets of full vertices. The union already gives the required half if it spans at most fifteen edges. Otherwise any edge across the sets covers both deficits.

**Degree eight.** Suppose every fourteen vertices span at least sixteen edges. One degree-six vertex gives 6 · 7 = 42 covering edges. Two adjacent degree-seven vertices give two independent six-sets after removing the endpoints. Write q for the edges between the sets. There are 84−2q edges from their union to the remaining fourteen full vertices and 14+q edges among those fourteen. Add a random pair of the fourteen to the union. Thus

    91 · 16 ≤ 91q + 13(84−2q) + 14+q,     q ≥ 6.

For two nonadjacent degree-seven vertices let c be their number of common neighbors. Their open neighborhoods have union size 14−c. Its q edges run between the two exclusive parts. There are 98−8c−2q edges to the remaining 12+c full vertices, which span 8c+q−1 edges.

Add a random c-set of those full vertices. For c = 1 and 2 the average forces q ≥ 11 and q ≥ 6 respectively. The covering edges consist of these q plus six at every common neighbor. Hence there are at least seventeen, also immediate when c ≥ 3.

## The graph at a covering edge

Mark a covering edge xy. Let A = N(y) ∖ {x} and B = N(x) ∖ {y}. They are disjoint independent sets of size r = d−1. The remaining 28−2d vertices form the outside graph Z. They are all full. Write e for the edges of Z, C for the edges between A and B, and a,b for the numbers of edges from Z to A,B respectively. Each cross edge corresponds to one four-cycle through xy.

Orient xy so that the deficit D on A is at least that on B. Thus D = 1 means one unit on each side and D = 2 means both on A. In the second case the deficit may be at one or two vertices. The degree sums give

    2e + a + b = d(28−2d),
    a + C + D = r²,     b + C + 2−D = r².

| d | Outside vertices | C | a | b |
|---:|---:|---:|---:|---:|
| 8 | 12 | e | 49−D−e | 47+D−e |
| 9 | 10 | 18+e | 46−D−e | 44+D−e |

**A first test at every full edge.** At degree eight the two sides form a half, so C ≥ 16 in a counterexample. At degree nine keep all eight vertices on one side and the six with fewest hits into it on the other. If these six cost at least sixteen, the last two each cost at least three. Therefore C ≥ 22, giving e ≥ 4 at every covering edge.

**Isolating an endpoint.** To isolate x take x, a subset U of s vertices of Z, and k = 13−s vertices of A. Choose the k vertices with fewest hits on U. Exchange sides for y. Every half isolating either endpoint can be minimized this way. Summing binomial coefficients for 1 ≤ k ≤ r gives 5,020 trials at degree eight and 1,276 at degree nine.

The searches assume all these endpoint trials fail at the marked edge. They impose necessary consequences, so the resulting lists can include graphs where a trial actually works.

## From row loads to possible supports

Call a vertex of Z a row. Its neighbors on the two sides are encoded by masks. Their sizes, the two loads, are positive by maximality at the missing edges to x and y. They sum to d minus the outside degree. Adjacent rows need disjoint masks on each side.

**Total load.** For a set U of s rows let t be the positive part of sixteen minus its induced edge count. Write L for its load on one side. Each vertex of that side has a fee equal to its number of hits on U. The sum of the k cheapest fees must reach t. When 1 ≤ k ≤ r, this gives

    L ≥ t + (r−k)⌈t/k⌉.

Also L ≥ s. Apply the bounds to both sides and complements using the known totals. The second program balances a proposed total to maximize the sum of the k cheapest fees. Transferring one unit from a largest to a smallest fee differing by at least two cannot decrease that sum.

**Deficit of a column.** A side vertex has independent support S in Z. Its forbidden opposite vertices F are precisely those sharing a row with it. Disjoint supports force a cross edge by maximality since no other common neighbor is possible. Thus its deficit is

    d − (1 + |S| + r − |F|) = |F| − |S|.

The opposite load at a row in S is at most |S| plus the side deficit. Bound |S| by the largest independent set through that row. At a prefix let M be an upper bound on final support size. The sum over a side of max(0, |F so far|−M) cannot exceed its deficit. The number of forbidden pairs so far is at most r²−C.

**Additional test at degree eight.** For k ≤ 6, omit one specified column and apply the fee argument to the other six. Its support must obey

    |S ∩ U| ≤ L − t − (6−k)⌈t/k⌉.

One program checks this directly. The other minimizes the cap over supersets of each H, forbidding H and its supersets if the cap is below |H|. A violation is detected at H = S ∩ U.

## How the searches cover the inputs

**Catalogues.** At degree nine start with all 12,172 triangle-free graphs on ten vertices from the regular search and screen e ≥ 4. At degree eight use nauty 2.8.8 for triangle-free graphs on twelve vertices with maximum degree six and 15–36 edges. Both loads must be positive, explaining the degree cap. Only e ≥ 19 for D = 1 and e ≥ 18 for D = 2 enter the respective searches.

Both catalogues are checked by extending the empty graph one vertex at a time with every independent neighborhood respecting the degree cap. At order twelve the last vertex can be taken to have minimum degree by deleting such a vertex first. Preload the final catalogue and require every applicable extension to match. Check validity and uniqueness. Only an explicit adjacency-preserving bijection can discard a duplicate.

**Symmetry.** Order rows by most neighbors already placed, then highest degree and smallest label. When two rows can be transposed without changing Z, sort their first loads increasingly. This sorts second loads decreasingly. Ties leave every mask order available. On each side put selected bits first among columns with identical histories. A permutation within such a block leaves all previous assignments unchanged.

**Traversal.** The rectangle programs choose left masks first, adding each new forbidden rectangle. The other programs start on the right and rebuild forbidden sets from column supports. At degree nine they group profiles by common prefixes using sorted words or a trie. Bound future support by the independence number of eligible rows or by the largest independent set with this exact prefix.

At degree eight use the largest projected independent support extending each prefix. These maxima must sum to the required load or more. If a row has load w, at least w columns are limited by the largest admissible support containing it.

Nonadjacent rows with no common row must meet on a side. Once every outside neighbor of a row is assigned, a missing row-to-column link needs a common row or a still possible cross edge to an opposite neighbor. Future assignments can only remove cross edges. Insert all forced cross edges at completion and check the degrees and edge total.

## What survived the attachment tests

The two traversals share the inputs, symmetry conventions and mathematical inequalities. They agree on profile counts per input and the multiset of labeled completions in each case. Counts can include isomorphic graphs. The two degree-nine searches can visit different numbers of partial assignments.

| Degree | D | Input cores | Load profiles | Completions |
|---:|---:|---:|---:|---:|
| 9 | 1 | 12,172 | 10,823,327 | 33,740 |
| 9 | 2 | 12,172 | 3,524,413 | 12,319 |
| 8 | 1 | 583,034 | 821,799 | 154 |
| 8 | 2 | 780,030 | 225,804 | 7 |

**Degree nine.** Every saved graph has a full edge at which the eight-plus-six test gives at most fifteen edges. This contradicts failure of that test everywhere. Thus if all the initial neighborhood tests fail, isolating an endpoint at any covering edge succeeds. Together with the covering-edge argument this proves the new case of the theorem.

**Degree eight.** Every saved graph has a full edge whose sides span at most thirteen edges. Thus in a saturated counterexample of maximum degree eight with 111 edges, every covering edge has a restricted four-cycle count.

| Deficit placement | Necessary four-cycle counts |
|---|---|
| Split between the sides | 16, 17 or 18 |
| Both units on one side | 16 or 17 |

This explains the two different input thresholds. The result applies only at covering edges. It leaves open graphs satisfying all the necessary intervals.

**Construction.** Run `deficit-half` on 28 vertices and an edge list labeled 0 through 27. It checks the neighborhood constructions first. The optional max_subsets limits additional endpoint trials. At degree eight the endpoint guarantee requires a covering edge reaching the relevant search threshold. At degree nine the full budget guarantees a witness. A cutoff with no witness is inconclusive.

## Bounding whole-graph edge counts

Now allow any total E. Assume a saturated counterexample. Write 2t for the sum of deficits, so E = 14d−t. Write f,p for the numbers of deficient and full vertices. Write b,c,a for the edges among deficient vertices, across the cut and among full vertices respectively. Then

    f + p = 28,     f ≤ 2t,     c + 2b = df−2t,     2a + c = dp.

At a full vertex x write sₓ for the sum of deficits among its neighbors. The residual outside its closed neighborhood has E−d²+sₓ edges since its neighbors are independent. For minimum residual m put j = d(14−d)−m. Thus min sₓ = t−j.

The [incidence bounds](https://github.com/Digital-ZEL/open-math-agents/pull/105) give d(d−1)−sₓ ≥ 49 or 62, so sₓ ≤ 7 or 10. Hence j ≤ t ≤ j+7 or j+10 respectively. At degree eight each full vertex has a full neighbor. At any full edge the two neighborhoods are disjoint. Therefore sₓ ≤ t+j whenever x has a full neighbor.

**Weighted cut.** A deficient vertex with deficit z contributes at most z(d−z) to the sum of sₓ. Each edge among deficient vertices loses at least two units. Since z² ≥ 3z−2 for integers z ≥ 1,

    p(t−j) ≤ Σ sₓ ≤ 2t(d−1) − 2(2t−f) − 2b.

At each full vertex the number of deficient neighbors lies between max(0,t−j−(2t−f)) and sₓ. It is positive when t > j. A full edge sees all but at most 2j deficient vertices between its two endpoints. Thus the sum of its endpoints’ degrees in the full graph is at most 2d−f+2j. Summing over edges bounds the sum of squared full degrees by a(2d−f+2j). Balance 2a among p integers for a lower bound. With no full edge, p ≤ 10 by the independent-set result in PR 104 and t−j ≥ d.

## Why minimum 47 forces 111 edges

At degree eight with m = 47, j = 1 and 1 ≤ t ≤ 8. Even the weaker cut inequality

    (28−f)(t−1) + 2b ≤ 14t

forces t ≤ 2. To check, use f ≤ 2t, at least sixteen edges for f ≥ 14, and at least eleven and six at orders thirteen and twelve. The smaller floors follow by adjoining each outside vertex in turn. For a set of size n spanning b edges with next floor L, (28−n)(L−b) ≤ 8n−2b.

Suppose t = 2. Every full vertex sees at least one deficient vertex. Hence c ≥ 28−f, and c+2b = 8f−4 gives f = 4 and b ≤ 2. All four have degree seven. Each full vertex sees at most three of them since sₓ ≤ t+j.

Let u,v,w count full vertices hitting one, two or three of the four. The 24 full vertices make 28−2b hits, so v+2w = 4−2b. By maximality every nonedge among the four has a common neighbor. Internal edges and length-two paths among the four account for at most b + binom(b,2) pairs. Therefore

    v+3w ≥ 6 − b − binom(b,2).

For b = 1 or 2 this is impossible. For b = 0 it forces two triples and no pairs. Two triples on four points share at least one pair, so their six pair incidences cannot cover all six distinct pairs. This contradiction leaves t = 1.

**Separate check.** The workflow enumerates the possible multisets of nonsingleton neighborhoods of the four. The four degree equations fix singleton counts. Among 220, 102 and 15 lists at b = 0, 1 and 2 respectively, none covers every required pair. This check is independent of the short overlap proof.

## Why minimum 46 needs at least 106 edges

Now j = 2 and 2 ≤ t ≤ 9. Suppose t ≥ 7. The weighted cut gives

    2b ≤ 56 − 18t + ft.

For f from thirteen through eighteen use the floors 11, 16, 19, 22, 25 and 31. The last five follow by the [neighbor deletion rule](https://github.com/Digital-ZEL/open-math-agents/pull/105) starting at fourteen. Substitution for t = 7, 8, 9 with f ≤ 2t leaves only the following three possibilities.

| f | b | Upper bound on c | Required c |
|---:|---:|---:|---:|
| 10 | 0 | 66 | ≥ 68 |
| 11 | 0–3 | 74 | ≥ 79 |
| 12 | 6–7 | 70 | ≥ 78 |

Give each full vertex a fee equal to its number of deficient neighbors. Write the fees in increasing order. They sum to c. Completing the f deficient vertices to a half must always cost at least sixteen.

**Ten.** The cheapest four fees sum to at least twelve by Mantel’s theorem. If the fifth costs at most three, every four of the first five must induce at least four edges. Each edge is counted three times. This would require at least seven edges on five vertices, exceeding six. Hence c ≥ 12+14 · 4.

**Eleven.** The first three sum to at least eleven since they induce at most two edges. Thus the fourth and fifth cost at least four each. The first six contain an independent triple by R(3,3) = 6. The sixth must cost at least five, giving c ≥ 11+8+12 · 5.

**Twelve.** The first two sum to at least eight. The first three contain a nonadjacent pair, so the third costs at least five. Hence c ≥ 8+14 · 5. This excludes all three possibilities and proves t ≤ 6.

## Reproducing the results

**Arithmetic workflow.** Run `deficit-cuts` with degree, minimum, optional total edges and optional details. It scans the displayed cut inequalities, Mantel caps, induced floors and every split of a random half between the two sides. For a fixed side of size n < 14 and internal cost b, take the l cheapest fees opposite, totaling S. Put k = 14−n. Averaging a k-set of this prefix gives

    kS ≥ (16−b)l − k(k−1)⌊l²/4⌋/(l−1).

Omit the last term for l = 1. Later fees cost at least ⌈S/l⌉. For k = 2, 3, 4 the Ramsey thresholds 3, 6, 9 force the fee at that rank to reach ⌈(16−b)/k⌉. Use rank five when k = 4 and b = 0 by the ten-set argument. The workflow also applies the four-vertex obstruction and the degree-nine theorem. Retention is inconclusive.

**Replay.** Use Python 3.10 or later. Full searches need a C++17 compiler with GCC-compatible bit operations. Degree eight also needs nauty 2.8.8. Set GENG and CXX to override executable names. Full mode includes the catalogue and saved checks.

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover
python3 -B replay.py
python3 -B replay9.py
JOBS=4 python3 -B replay.py full
JOBS=4 python3 -B replay9.py full
python3 -B certify.py > Checked.lean
lean Checked.lean
python3 -B certify9.py > Checked9.lean
lean Checked9.lean
```

**Lean scope.** Lean 4.33.1 checks arithmetic implications and the sparse halves in the packed graphs by kernel reduction. For lower memory use, certify9.py accepts start and stop indices for a half-open slice. The graph arguments, relabeling, encoding, catalogue coverage and search exhaustiveness are external to Lean. See FORMAT.md for the record layouts and counter digests.
