# Excluding minimum residual 44 at order 28

**Theorem.** Let G be a maximal triangle-free graph on 28 vertices of maximum degree nine. If every fourteen vertices span at least sixteen edges, some degree-nine vertex leaves **at most 43 edges** outside its closed neighborhood.

The statement concerns a **minimum**. It does not exclude larger residuals at other vertices. Adding edges until the graph is maximal preserves the lower bound on every half. The result therefore removes one case from the search for a counterexample to [Erdős 128](https://www.erdosproblems.com/128). It is a computer-assisted reduction, with no prize claim.

The [independent exclusion of 39](https://github.com/Digital-ZEL/open-math-agents/blob/566511ea92b61554e7f7ec65378e26eabb7bc252/research/erdos128-high39-20261230/exclude39.md) in PR 123 supplies the other end of the degree-nine interval. Together with [PR 125](https://github.com/Digital-ZEL/open-math-agents/pull/125), [PR 131](https://github.com/Digital-ZEL/open-math-agents/pull/131) and [PR 134](https://github.com/Digital-ZEL/open-math-agents/pull/134), this leaves eight necessary pairs of maximum degree and minimizing residual.

| Degree | Minimum residual | Possible total edges under these bounds |
|---:|---:|---:|
| 8 | 44 | 101–108 |
| 8 | 45 | 102–109 |
| 8 | 46 | 106–110 |
| 8 | 47 | 111 |
| 9 | 40 | 111–121 |
| 9 | 41 | 112–122 |
| 9 | 42 | 113–123 |
| 9 | 43 | 114–123 |

These intervals do not assert existence. Order 28 and the general conjecture remain open in this work. The proof below does not use the independent exclusion of 39.

## Supports and a full edge

Suppose all the residuals in the theorem have at least 44 edges. Write E = 126 − t for the number of edges and q(v) = 9 − deg(v) for each deficit. The deficits sum to 2t. The cases E ≥ 123 are covered by PR 134. Write D for the f deficient vertices and H for the graph on the p = 28 − f full vertices, of degree nine in G.

For a full vertex x its support S(x) is the set of its neighbors in D. Write s(x) for their total deficit. Since its nine neighbors are independent, deleting them and x leaves

    E − 81 + s(x) = 45 − t + s(x) ≥ 44.

Thus s(x) ≥ t−1. The number of edges from its neighborhood to its eighteen residual vertices is 72−s(x), at least 62 by [PR 105](https://github.com/Digital-ZEL/open-math-agents/pull/105). Hence 4 ≤ t ≤ 11.

**Disjointness determines H.** Adjacent full vertices have disjoint supports. Three pairwise disjoint supports would have weight at least 3(t−1) > 2t. So two disjoint supports cannot have a common full neighbor. They have no common deficient neighbor either. Since every nonedge in a maximal triangle-free graph has a common neighbor, the two full vertices are adjacent. On every full edge the two supports omit weight at most two from D.

**A five-cycle restriction.** For t ≥ 6 the graph H contains no five-cycle. A point of D can belong to at most two supports on such a cycle, yet 5(t−1) > 4t.

## Every full vertex has a full neighbor

Suppose a full vertex x is isolated in H. Its nine neighbors A are deficient. Let each of the eighteen other vertices be a row of weight w equal to its number of neighbors in A. All weights are positive by maximality. Each of the nine columns, the rows meeting a fixed member of A, has size at most seven. The total W is 62 or 63 by the incidence bound, so the columns have size seven except possibly one of size six.

Call a row light if w ≤ 3, medium if w = 4, and heavy otherwise. The sum of 4−w over light rows is at most twelve by the [five-row bound in PR 99](https://github.com/Digital-ZEL/open-math-agents/pull/99). It is at least nine because W ≤ 63. The total excess of heavy rows above four is therefore at most three.

**Necessary tests.** Five rows cost at least sixteen in weights plus internal edges, by adjoining A. Four rows cost at least ten, since any thirteen-set of cost b satisfies 15(16−b) ≤ 117−2b by summing over extensions. In a column any five weights sum to at least sixteen by independence. Any six sum to at least 22, by adjoining the eight members of A other than their common owner.

The program isolated.py lists all weight profiles and distributes incidences by weight class into columns passing both tests. For each class it uses the prescribed total, with no column using more than the number of rows in the class. Ignoring individual identities only enlarges the permitted family.

Grow every labeled light graph in weight order. At each added vertex try every independent neighborhood among earlier rows and test all new four- and five-sets. For each medium row its light neighbors form an independent mask of size at most five. Test it with every four light rows. For each pair of masks test every three light rows, allowing an extra edge between the medium rows exactly when their masks are disjoint. This gives an upper bound on the cost. A failed bound excludes the pair.

The remaining capacity of light row i is 9−wᵢ−deg_light(i). For every subset of light rows, even the smallest load of a candidate mask times the number of medium rows must fit the total capacity there. Enumerate every compatible multiset of masks in sorted order, allowing repetitions, subject to the individual capacities.

| Stage | Count |
|---|---:|
| Weight profiles | 183 |
| Profiles passing column allocation | 39 |
| Labeled light graphs across those profiles | 488 |
| Light graphs admitting medium extensions | 20 |
| Extensions including multiplicities | 200 |

**Common contradiction.** The program checks the following facts for every one of the 200 extensions. There are two ones, five threes, nine fours and two fives. Each one sees four threes and four fours in the residual. The two sets of threes cover all five. The two sets of fours are disjoint.

Thus both ones are full, with no room for additional neighbors. If a residual neighbor of a one were full, the resulting full edge would cover at most 1+4 vertices of A. That misses at least four deficient points, whereas a full edge omits at most two. Hence the five threes and eight indicated fours are all deficient. Together with A this gives at least 22 deficient vertices. But W = 63 gives s(x) = 9 and t ≤ 10, so there are at most twenty. This proves the assertion.

## The cut table

Let b, c, a count edges inside D, across the cut and inside H. The preceding result and the two degree sums give

    2a ≥ p,     c = 9f − 2t − 2b,     a = 126 − t − b − c.

On every full edge the endpoints' degrees in H sum to at most 18−(f−2) = 20−f, so f ≤ 18. Summing that bound over H bounds its sum of squared degrees. With 2a = up + v and 0 ≤ v < p, balancing gives

    (p−v)u² + v(u+1)² ≤ a(20−f).

Sum s(x) over the full vertices. Each point of deficit q contributes at most q(9−q), and each edge within D subtracts at least two overall. Since q² ≥ 3q−2 for positive integer q,

    p(t−1) + 2(2t−f) + 2b ≤ 16t.

**Lower bounds on b.** For f = 11 use the independent-eleven construction of [PR 104](https://github.com/Digital-ZEL/open-math-agents/pull/104). For f = 12 let x ≤ y ≤ z be the first three fees into D among the sixteen full vertices sorted by fee. Adding two vertices gives b+x+y+1 ≥ 16 and some two of the first three are nonadjacent, so b+2z ≥ 16. Since x+y+14z ≤ c ≤ 96−2b this gives b ≥ 6. For f = 13 use the thirteen-set bound ten. At orders 14 to 17, averaging one-vertex deletions starting at sixteen gives 16, 19, 22, 25.

At order 18 the average gives at least 29. If there are 29 edges, the maximum degree is at most four. At least four vertices have degree four, and two nonadjacent ones leave only 21 edges on sixteen vertices. At 30 edges and maximum degree four there are at least six fours. Three are independent by R(3,3) = 6 and leave eighteen edges on fifteen vertices. Otherwise delete a vertex of degree five. The remaining seventeen have 25 edges and maximum degree three, hence sixteen threes and one two. At least four of the deleted vertex's neighbors had degree four originally. Any three of these are independent and give the same contradiction.

Apply the displayed conditions with 1 ≤ f ≤ min(2t,18), 0 ≤ b ≤ ⌊f²/4⌋ and c ≥ 0. Each table entry lists f followed by the possible b. The programs cases.py and Minimum.lean also check a.

| t | E | f and b |
|---:|---:|---|
| 4 | 122 | 8 with 0–2 |
| 5 | 121 | 9 with 0–1, 10 with 0–4 |
| 6 | 120 | 10 with 0–1, 11 with 1–4, 12 with 6–8 |
| 7 | 119 | 11 with 1–2, 12 with 6 |
| 8 | 118 | 16 with 22 |
| 9 | 117 | 17 with 25, 18 with 32 |
| 10 | 116 | 18 with 31 |
| 11 | 115 | None |

**A test at any full edge xy.** Put A = N(y) without x and B = N(x) without y. These disjoint independent eight-sets have at least 22 cross edges. Indeed the six smallest crossing degrees on either side sum to at least sixteen. The other two are at least three each. We use this necessary test below.

## At most twelve deficient vertices

Choose an oriented full edge yx maximizing (s(y),s(x)) lexicographically. Put P = S(y), Q = S(x), W = D outside both supports. Write r,k for their weights. Every full vertex has a full neighbor, so r is a global maximum and k is maximal among the full neighbors of y. The possibilities are

    (t+1,t−1), (t,t), (t,t−1), (t−1,t−1).

They occur in decreasing order of the sum, with a tie at the start. Hence r+k is also maximal. For each f in the first four rows of the cut table, partition 2t into f positive deficits. At most three extra units are available above all ones. Distribute them over P,Q,W up to relabeling, sorting the deficits in each block. The supports have size at most eight. For equal r,k, order their deficit words. Reserve the two marked excesses and twice the lower bound on b from the preceding section. A test independently builds the same 58 words by partitioning the three weights separately.

**Two groups of full vertices.** The first consists of y and the other full neighbors of x. The second consists of x and the other full neighbors of y. They have sizes 9−|Q| and 9−|P|. Their supports lie in P ∪ W and Q ∪ W respectively. The weight caps are r and k. Enumerate multisets, reserving enough excess for internal edges of D. Permutations of equally weighted points of P affect only the first group at this stage, and similarly for Q.

Keep a least list of unmarked masks. For each ordering of its rows, assign lower bits first to the columns occurring earliest, within a deficit class. This minimizes the sequence for that ordering because the first differing membership takes priority. The second traversal explicitly permutes equally weighted points and sorts the relabeled rows. If the words on P,Q agree one may sort the two group indices by exchanging the endpoints and their blocks. The mask orders correspond under exchanging the two equal blocks, with W fixed above both.

**Outside full vertices.** Let X be the remaining h full vertices. Every support there meets both P and Q and has weight at most r. All adjacencies within H are determined by disjointness. Reject any placed full vertex whose remaining need lies outside 0 through h, any known full edge above the maximum weight sum, and any overused point. Each of P and Q must still have at least h incidences available.

Let R be the sum of q(9−q) minus p(t−1) and the excess of each already placed support above t−1. It pays for every unplaced excess and, for each edge in D, the sum of its endpoint deficits. If the known crossings between A and B number C₀, use a lower bound L on b given by the maximum of the initial floor, 22−C₀, and 16 plus the two largest known crossing degrees on either side minus C₀. Only edges in D can supply the missing crossings. Reserve at least 2L.

If J edges are still needed from the two groups to X, then twice the internal edge count of X is at least

    h(9−(t−1)) − J − R + 2 floor_b,

using |S| ≤ s for each support and the initial lower bound on b. Apply Mantel's bound to X and to X minus each proposed row. For t ≥ 6 a row cannot see an unmarked full vertex in each group, since this gives a five-cycle with x and y.

## Completing a list

At any prefix let h now count unplaced rows and let dᵢ be the remaining full neighbors needed by placed row i. A compatible next mask must miss each support with dᵢ = h and meet each support with dᵢ = 0. It must itself need between zero and h−1 further full neighbors. The known demands total at most h times the largest number of them met by a single candidate.

For each point j let uⱼ be its unfilled degree. Of this at most h can go to future rows. For every placed row i containing j the cap falls to h−dᵢ since all those neighbors avoid j. The remainder is a lower bound on the final internal degree in D. Multiply by the point deficits and sum for another lower bound on the part of R needed inside D. Recompute the bound for including or omitting a candidate point when testing the next mask. Combine lower bounds on the same quantity by taking a maximum.

Pairs already sharing a full neighbor cannot be edges of D. Each point needs enough other possible partners to meet its internal lower bound. For a full row with no outstanding demand, every missing point without a common full neighbor needs a possible neighbor in that row's support, and enough unfilled degree for that edge.

All candidate tests apply to **any** next member of a completion. Thus discarded masks need never be restored at descendants of that prefix. Where 0 < dᵢ < h, both a mask meeting row i and one missing it are mandatory. Choose a smallest mandatory group, or the whole pool in the absence of such constraints. Branch on its first used member, deleting only previously tried members of that group and allowing the selected one to repeat. The audit run reverses the initial pool and uses the explicit permutations above.

Finally recover H and the cut, then fill remaining degrees in D in label order. Try every possible independent neighborhood among unprocessed vertices with positive demand and no common neighbor with the current vertex. For each completed graph check adjacency exactly when a pair has no common neighbor.

| E | Marked words | Primary lists | Audit lists | Maximal graphs in either |
|---:|---:|---:|---:|---:|
| 122 | 4 | 76 | 78 | 0 |
| 121 | 11 | 5,831 | 5,781 | 0 |
| 120 | 23 | 38,718,196 | 45,914,013 | 0 |
| 119 | 20 | 38,080 | 45,391 | 0 |
| **Total** | **58** | **38,762,183** | **45,965,263** | **0** |

The list count is taken on reaching the last row, before all final checks. Prefix failures depend on traversal order. The two runs share the pruning logic and agree on the two group counts and all counts through the initial pool tests for each word. The separate five-point argument in [PR 135](https://github.com/Digital-ZEL/open-math-agents/pull/135) is not needed.

## Sixteen and seventeen deficient vertices

For f = 16 all deficits are one, H has twelve vertices and twelve edges, and each edge has endpoint degree sum at most four. Equality in the squared-degree bound makes H 2-regular. Excluding triangles and five-cycles leaves cycle lengths 12, 8+4, 6+6 and 4+4+4. In particular H is a union of even cycles and its independence number is six. Each point of D has at most six neighbors in H, so has degree at least two in D. The fifteen-vertex bound gives maximum degree at most 22−19 = 3 in D.

For f = 17 there is a single point of deficit two. H has eleven vertices and seven edges. Its edge degree sums are at most three, with no isolated vertex. Thus it is three paths on three vertices and one single edge. Each path center has support size seven and weight at least eight, so contains the double point. This point occurs on no leaf and at most one end of the single edge. In D the maximum degree is at most 25−22 = 3, so the double point needs at least four full neighbors. Thus it occurs at one end of the edge and has degree three in D. The degree sum of 50 forces the remaining degrees to be threes except for one two.

**Catalogue coverage without a library.** Both orders n require 3n−26 edges. Generate every triangle-free graph of maximum degree three with that edge count. If no degree-three vertex exists, the graph is a union of paths, isolated vertices and cycles of length at least four. Enumerate those unions directly. Otherwise delete a degree-three vertex. The smaller graph has the same edge formula. Starting at n = 9 with one edge, add a vertex at all independent triples of vertices with degree below three, retaining one representative per isomorphism class.

The program uses invariant color sums to group candidates for comparison. A collision never discards a graph. Only a bijection preserving adjacency and nonadjacency can do so. Filter for minimum degree two at orders 16 and 17. The optional nauty check compares every graph in both directions up to isomorphism, enforcing no repeats or omissions.

**Attaching H.** In each catalogue graph enumerate the independent supports of sizes seven and eight. Try every eligible double point at order seventeen. Assign rows in the prescribed H, with exactly disjoint supports across edges and intersecting supports across nonedges. Bound the still required frequency of every point by the independence number of the remaining part of H, also testing omission of the next row. In the even cycles a point requiring six appearances meets every edge, so at least one disjoint pair of supports must cover all such points.

Rotate each cycle to put a least mask first. Sort path centers, sort each pair of leaves, and orient the isolated edge toward the double point. Once a row and its full neighbors are known, every absent point needs a common neighbor in the support or on those full neighbors. Check all pairs of deficient points at completion.

| D vertices | Catalogue size | H | Maximal assignments |
|---:|---:|---|---:|
| 16 | 74,391 | 12 | 4 |
| 16 | same | 8+4 or 6+6 | 0 |
| 16 | same | 4+4+4 | 288 |
| 17 | 16,381 | Three paths and an edge | 0 |

## Eighteen deficient vertices

H has ten vertices and five edges, with no isolates. It is a perfect matching. For each edge the supports form two disjoint eight-sets, omitting two points. Distinct edges have all four cross intersections nonempty. At 117 total edges all deficits are one. At 116 the two extra units must split, one on each side of every matching edge, since each support has weight at least nine. Thus two double points occur on opposite sides of each of the five rows.

A point omitted m times needs 3+m neighbors in D, or two if it is double and never omitted. Its possible partners are those never yet on the same side. If the ordinary degree is already impossible it must be double. At most two points can be forced double, they cannot be omitted, and two such points must still be eligible partners by the opposite-side condition. Each must have another possible partner as well.

Each omitted point must have a possible neighbor on each side of its row by maximality. For the omitted pair u,v the crossings between the sides are at most

    32 − (3+mᵤ) − (3+mᵥ) + 1[uv is possible].

Indeed D has at most 32 edges and none internal to a side. Require this upper bound to reach 22, and the six cheapest possible crossing degrees on each side to sum to at least sixteen. Future restrictions only shrink these upper bounds.

Encode the sides and omissions as 0,1,2. A least row-major matrix under row permutations, side flips and point permutations has sorted rows, each oriented toward the lesser word, and sorted column histories. Take initial blocks of equal histories in this order. This covers every orbit and can retain multiple representatives. At the five successive depths the remaining prefix counts are 1, 77, 20,876, 56,068 and 210.

For each of the 210 matrices enumerate the permitted deficit placements. Complete D by choosing the point with the fewest candidate neighborhoods and trying each such set, checking triangles and remaining degrees. Of 1,290 placements, 1,560 labeled degree completions give 120 maximal assignments, all at 117 edges. As a separate check, support-fill starts from just the cut and target degrees, allowing unknown edges on both sides. It excludes 1,230 inputs and finds two maximal completions on each of the other sixty.

## Witnesses and scope

For each of the 412 maximal assignments try a full neighborhood with five residual vertices. Reconstruct the entire graph from the deficient adjacency masks and the support list. Recount all edges in the returned half directly. The half costs are thirteen twice, fourteen 26 times and fifteen 384 times. These are witness costs, with no claim of optimality or nonisomorphism. Every assignment contradicts the assumed lower bound of sixteen, completing the proof.

**Verification.** Lean 4.33.1 checks numerical implications, all eight cut tables, and the 412 concrete graphs and halves by kernel reduction. For each graph it verifies the order, edge total, maximum degree nine, symmetry, no loops, the maximal triangle-free condition and existence of a half costing at most fifteen. The structural arguments, catalogue coverage, correspondence with the records and exhaustive searches are external to Lean.

See [FORMAT.md](FORMAT.md) for the checks, file formats and Math Harness workflow. In this directory use Python 3.10 or later and a C++17 compiler with GCC-compatible bit operations. The full replay regenerates the catalogues without downloads. Use --nauty only for the additional comparison against nauty 2.8.8. JOBS limits concurrent weighted searches.

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover
python3 -B replay.py
JOBS=4 python3 -B replay.py full
JOBS=4 python3 -B replay.py full --nauty
python3 -B certify.py > Checked.lean
lean Checked.lean
```
