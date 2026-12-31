# Sparse halves from 124 edges at order 28

**Theorem.** Every triangle-free graph on 28 vertices with at least 124 edges contains fourteen vertices spanning at most fifteen edges.

The new case is a maximal triangle-free graph of maximum degree nine with 124 edges. Add edges preserving triangle-freeness until the graph is maximal. This can only increase each induced edge count. At 125 or more edges apply [PR 131](https://github.com/Digital-ZEL/open-math-agents/pull/131). At 124 the degree sum forces maximum degree at least nine. [PR 104](https://github.com/Digital-ZEL/open-math-agents/pull/104) treats degree at least ten.

**A separate result at 123 edges.** In every maximal triangle-free graph on 28 vertices with 123 edges and maximum degree nine, some degree-nine vertex leaves at most 43 edges outside its closed neighborhood. This statement needs no lower bound on the edges in a half.

Here maximal means that every nonedge has a common neighbor. A full vertex has maximum degree. Minimize the number of edges outside a closed neighborhood over full vertices. The results change two rows of the [previous table](https://github.com/Digital-ZEL/open-math-agents/pull/131) of necessary conditions on a saturated counterexample.

| Maximum degree | Minimum residual | Previous totals | New totals |
|---:|---:|---:|---:|
| 9 | 43 | 114–124 | 114–123 |
| 9 | 44 | 115–124 | 115–122 |

The ten minimizing pairs remain open here. In particular, the second result leaves the cases with 123 edges and smaller minima unresolved. This is computer-assisted progress on [Erdős 128](https://www.erdosproblems.com/128). Neither order 28 as a whole nor the general conjecture is settled. No prize claim.

**Construction.** On the new 124-edge class, use four-half. It tries pairs of neighborhoods and then at most 1,276 additional subsets. One example defeats every neighborhood trial. For the 123-edge result, support-completion checks a proposed list of neighborhoods independently of the edge search.

## Choosing the edge

Write δ(v) = 9 − deg(v). The deficient vertices D have positive deficit. At 124 edges the deficits sum to four. Each deficient vertex has degree at least five, with at most three other deficient vertices available, so it has a full neighbor. Every full vertex also has a full neighbor.

For a full vertex v let s(v) be the sum of its neighbors’ deficits. Choose y maximizing s, and among its full neighbors choose x maximizing s. Write r = s(y), k = s(x). Every individual deficit is at most r. As the two neighborhoods are disjoint,

    1 ≤ r ≤ 4,     0 ≤ k ≤ r,     r + k ≤ 4.

**If r = 1**, there are four degree-eight vertices. Let b count edges among them. The other 24 vertices have at most one deficient neighbor each. Thus 32−2b ≤ 24. By Mantel’s bound b = 4. The four form a cycle, and every full vertex sees exactly one of them.

Each deficient vertex has six full neighbors, forming an independent class. Choose x and y across two classes indexed by adjacent cycle vertices. If no such edge exists, take any two such classes and the other two cycle vertices. These fourteen span one edge. Otherwise the choice still maximizes both weights and leaves the other two deficient vertices adjacent.

**The seven cases.** Thus (r,k) is one of (1,1), (2,0), (2,1), (2,2), (3,0), (3,1), (4,0). Set A = N(y) ∖ {x} and B = N(x) ∖ {y}. These independent eight-sets have deficit sums r and k. The ten remaining vertices form the outside graph Z. Their total deficit z = 4−r−k is at most two.

When k = 0, every full vertex of A sees only full vertices. Consequently a deficient vertex of Z can hit at most r vertices of A. This is the only extra use of the maximizing rule in that case.

## Two tests for sparse halves

Let C count the edges between A and B. At every full edge try the entire first side and the six vertices of the second with fewest hits into it, in both directions. If the cheapest six cost at least sixteen then the last two cost at least three each. Thus C ≥ 22.

Let e count edges in Z and a,b the edges from Z to A,B. Summing degrees gives

    2e + a + b + z = 90,
    a + C + r = b + C + k = 64,
    C = 17 + z + e,     a = 43 + k − e,     b = 43 + r − e.

Hence e ≥ 5−z. The number M of missing cross pairs is 64−C. On either side the six largest counts of missing neighbors sum to at most 32, since six columns face 48 possible pairs.

**Isolate an endpoint.** The vertices outside the closed neighborhood of x are exactly A and Z. Choose s vertices U of Z and the 13−s vertices of A with fewest neighbors in U. Add x. Reverse the roles to isolate y. This minimizes the edge count at fixed U since the side is independent. The two searches together require at most

    2 Σ binom(10,s) = 1,276,     5 ≤ s ≤ 10.

Suppose all these trials fail. Let t be the positive part of sixteen minus the edges inside U. Put h = 13−s. The h cheapest fees must total at least t, so each later fee costs at least ⌈t/h⌉. On each side U therefore has total load at least

    t + (8−h)⌈t/h⌉     when 5 ≤ s ≤ 10.

Every row of Z hits both sides by maximality at its nonedges to x,y. Thus U always has load at least s. The sum of its two loads is fixed once the individual row deficits are known. Apply both lower bounds to U and its complement, using the totals a,b.

## The missing cross pairs

Write Aᵢ and Bᵢ for the neighbors of row i on the two sides, of sizes aᵢ,bᵢ. The loads sum to 9−deg_Z(i)−δ(i). Adjacent rows have disjoint masks on each side. Nonadjacent rows with no common neighbor in Z must meet on at least one side.

A column u in A has an independent support S of rows. Its forbidden set F in B is the union of Bᵢ over i in S. These and only these cross pairs are missing. Indeed a common row forbids an edge, and no other common neighbor is possible. Counting neighbors gives

    δ(u) = 9 − (1 + |S| + 8 − |F|) = |F| − |S|.

At a prefix, the final size of F is at least both the number forbidden so far and the current support size. Sum these lower bounds, test the six largest, and bound their maximum using the rank calculation below. If an extension of S can have at most L rows, the deficit is at least max(0, |F so far|−L). These charges must fit the side budget.

**Row bounds.** Let Lᵢ be the largest independent set in Z through row i. Each of the aᵢ columns it hits on A forbids at least bᵢ opposite columns. Thus aᵢ max(0, bᵢ−Lᵢ) ≤ r. Interchange the sides for the companion bound.

Let H(j) be the largest possible j-th entry of eight decreasing integers in 0–8 summing to M whose largest six sum to at most 32. Require bᵢ ≤ H(aᵢ) and aᵢ ≤ H(bᵢ). One program enumerates every sorted tuple. The other tests a proposed lower bound on the first j entries by leveling the remaining total subject to those lower bounds. Moving a unit from a larger free entry to a smaller one when they differ by at least two cannot increase the six largest sum. A unit above the floor is free. The tests compare both calculations for all M from 0 to 42.

## Catalogue and attachments

Use all 12,172 triangle-free ten-vertex graphs from the [regular search](https://github.com/Digital-ZEL/open-math-agents/pull/113). The catalogue checker starts at order zero and adds a vertex with every possible independent neighborhood. Every triangle-free graph can be obtained in this way. Preload the final list and require each of the 163,707 extensions to match. Check validity and uniqueness. A duplicate requires an explicit bijection preserving adjacency.

Start with a highest-degree row. If its degree is at least five, process all its nonneighbors before its neighbors. Within each group prefer most neighbors already placed, then highest degree, then the smallest input label. This puts restrictions from the center’s missing links to work earlier. It discards no graph.

Assign z units of deficit to rows, allowing repetition, with each deficit at most r and each load positive. In case (1,1) use two adjacent rows. Rows exchangeable by a transposition of Z can be sorted by deficit, then increasing first load within ties. Equal degrees and deficits make the second load decrease within those ties. Each side starts as a single block of interchangeable columns. Within blocks of identical histories select initial positions, then split the blocks. This is a relabeling preserving all decisions so far.

**Two traversals.** One sorts paired load words, tries left masks first and adds rectangles Aᵢ × Bᵢ to the forbidden pairs. It bounds future support by the independence number of the eligible unassigned rows. The other uses a trie of deficits and right loads, tries right masks first and reconstructs forbidden sets from supports. It enumerates independent sets with the exact support prefix. It also obtains minimum loads by balancing trial totals.

Once every outside neighbor of a row has been assigned, each missing row-to-column link needs a common row or a still possible cross edge to an opposite neighbor. Future rectangles can only remove cross edges. At completion insert the forced cross edges, check degrees and total, and discard any graph passing the eight-plus-six construction anywhere. The programs share the mathematical conditions, input and symmetry conventions.

## Four assignments, one marked graph

The traversals agree for each catalogue entry on load profile counts and all final labeled assignments. A profile is a list of both loads on every row. Its deficits are determined. Counts include isomorphic labelings. The endpoint inequalities used in the search are necessary for failure, so even a surviving assignment can admit an endpoint witness.

| r | k | Outside deficit | Profiles | Survivors |
|---:|---:|---:|---:|---:|
| 1 | 1 | 2 | 30,820,332 | 4 |
| 2 | 0 | 2 | 4,695,983 | 0 |
| 2 | 1 | 1 | 38,809,257 | 0 |
| 2 | 2 | 0 | 10,645,989 | 0 |
| 3 | 0 | 1 | 6,566,250 | 0 |
| 3 | 1 | 0 | 3,477,488 | 0 |
| 4 | 0 | 0 | 827,555 | 0 |
| **Total** | | | **95,842,854** | **4** |

**The example.** All four are on zero-based catalogue entry 2659. Explicit permutations map them to four.json while fixing x = 26 and y = 27 separately. On this graph all 192 ordered full edges fail the neighborhood test, even trying each of the 28 possible six-sets. In the labeling of four.json the set

    0, 2, 3, 4, 5, 6, 8, 10, 11, 12, 13, 14, 17, 26

isolates 26 and spans fourteen edges. The endpoint trials attain at most this cost since they minimize over the side at each fixed row set. This contradicts failure of the prescribed trials and proves the 124-edge case.

**What uniqueness means.** Only the four assignments surviving the necessary tests are identified here. There can be other graphs on which the neighborhood tests fail but the load inequalities already give an endpoint witness.

## The next total, 123 edges

Now the deficits sum to six. Let f be the number of deficient vertices and b the edges among them. For any full x the residual has 123−81+s(x) edges, since the nine neighbors are independent. Suppose every residual has at least 44 edges. Then every s(x) ≥ 2.

A deficient vertex of deficit q contributes at most q(9−q) to the sum of s(x). An internal edge of D loses at least two units. Since q² ≥ 3q−2 for positive integers,

    2(28−f) ≤ Σ s(x) ≤ 48 − 2(6−f) − 2b,     f ≤ 6.

Thus f = 5 with b = 0 or f = 6 with b ≤ 2. For five, equality forces every s(x) = 2. The one deficient vertex of deficit two cannot share a full neighbor with any other deficient vertex. It has no neighbor in D, contradicting maximality.

**Six degree-eight vertices.** The other 22 vertices each have a nonempty support in D. Its size is s(x), at least two. Each full vertex has a full neighbor, and adjacent supports are disjoint, so the size is at most four. Write P,T,Q for the numbers of pairs, triples and quadruples. Counting incidences,

    P + T + Q = 22,     T + 2Q = 4 − 2b.

Every support must be independent. Up to relabeling the six, D has no edges, one edge, two adjacent edges or two disjoint edges. Enumerate the triples and quadruples up to the permutations preserving that chosen D. The separate checker expands every orbit and verifies disjointness and full coverage.

For each nonedge within D with no internal common neighbor and no larger support containing the pair, reserve one copy of that pair. Fill the remaining degree demands of the six by a multiset of allowed pairs. One enumeration adds pairs in order from the first point. The other fills the demands in reverse order. Repeated supports are allowed throughout.

## Completing the supports

Only vertices with disjoint supports may be joined. A full vertex with support S needs 9−|S| such neighbors. The following table counts one representative per larger-support orbit, retaining all pair fillings for that representative. Further symmetries on pairs have not been divided out.

| Edges in D | Orbits | Support lists | Pass degree test |
|---|---:|---:|---:|
| None | 59 | 209,959 | 370 |
| One | 12 | 14,365 | 260 |
| Two adjacent | 1 | 185 | 185 |
| Two disjoint | 1 | 246 | 246 |
| **Total** | 73 | 224,755 | 1,061 |

**Two checks.** Both programs agree on the counts before and after the degree test for every one of the 73 representatives. Both find zero completions. One branches on a single undecided edge. The other branches on the whole remaining neighborhood of a vertex. Both maintain required and possible edges. If a vertex reaches its degree, forbid the remaining choices. If it needs every available edge, force them. Common neighbors forbid edges. With no possible common neighbor, an edge is compulsory. A fixed nonedge with only one possible common neighbor forces the two links. The C++ program also rules out an edge when the union of the possible neighbor sets in the full graph is too small for two disjoint neighborhoods.

These operations are necessary by triangle-freeness, degrees and maximality. The branching choices exhaust what remains. This proves the 123-edge result without using a sparse-half assumption.

**For further searches.** For a general deficit sum 2t, suppose every full vertex has deficient-neighbor weight at least t−1 and t ≥ 4. No three supports are pairwise disjoint since 3(t−1) > 2t. Two disjoint supports therefore force an edge. A common neighbor could be neither deficient nor full. Thus the supports determine the entire graph on full vertices. The workflow uses this rule whenever three times the minimum weight exceeds the total deficit.

## Reproduction and scope

From the packet directory use Python 3.10 or later. The catalogue and full modes also require a C++17 compiler with GCC-compatible bit operations. Full mode repeats both traversals of all seven cases. Set JOBS according to available CPU and memory. Lean was run with version 4.33.1.

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover
python3 -B replay.py
python3 -B replay.py catalogue
JOBS=4 python3 -B replay.py full
python3 -B certify.py > Checked.lean
lean Checked.lean
```

**Lean scope.** The kernel checks numerical implications and the four labeled graphs directly from their adjacency masks. It checks symmetry, no loops, total degree 248, maximum degree at most nine, and that distinct vertices are adjacent exactly when they have no common neighbor. Each supplied half isolates a marked endpoint and spans fourteen edges. The graph arguments, correspondence to the search records, catalogue coverage and exhaustive searches are external to Lean.

**Math Harness.** Use four-half on the graph in four.json. The returned half can differ from the displayed example since the workflow chooses its own marked edge and stops at the first success. A limit on endpoint trials can return inconclusive.

Use support-completion on support.json to test a single support list on 28 vertices. The first 28 minus the number of supports are the deficient labels, starting at zero. The full vertices follow in list order. The search returns a verified completion, exclusion of that particular list, or inconclusive at a node limit. A completion makes no claim about sparse halves.

The deficit-cuts snapshot applies the two new total-edge exclusions to [PR 131](https://github.com/Digital-ZEL/open-math-agents/pull/131). Other work on the residual 39 lower bound is independent of this proof. See FORMAT.md for the record layouts.
