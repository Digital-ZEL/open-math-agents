# Six units of deficit at order 28

**Theorem.** Suppose G is maximal triangle-free on 28 vertices, has 123 edges, maximum degree nine and at least sixteen edges on every fourteen vertices. At every degree-nine vertex, the eighteen vertices outside its closed neighborhood span **42 to 45 edges**. If a degree-nine vertex leaves 45 edges, each of its degree-nine neighbors leaves at most 43 and some such neighbor leaves exactly 43.

Call degree-nine vertices full. The other f vertices form the deficient set D, with b internal edges. The minimum residual over full vertices is 42 or 43 by the [previous 123-edge bound](https://github.com/Digital-ZEL/open-math-agents/pull/134). The following are necessary conditions, with no assertion of existence.

| Minimum residual | f = 3 | f = 4 | f = 5 | f = 6 |
|---:|---:|---:|---:|---:|
| 42 | b = 2 | 2–4 | 2–6 | 4–9 |
| 43 | impossible | 2–3 | 2–6 | 3–9 |

At minimum 43 with six deficient vertices and three edges among them, some full vertex must leave 45. In either row there are at least three deficient vertices and each has degree at least six.

**Scope.** This reduces the 123-edge portion of two cases of [Erdős 128](https://www.erdosproblems.com/128). With the [minimum-44 exclusion](https://github.com/Digital-ZEL/open-math-agents/pull/140) and the independent [lower endpoint](https://github.com/Digital-ZEL/open-math-agents/pull/123), the same eight minimizing pairs remain open here. This is computer-assisted progress, with no prize claim.

## Marking a full edge

Set q(v) = 9 − deg(v). The deficits sum to six. For a full vertex v let S(v) be its neighbors in D and let s(v) be their total deficit. Its neighbors are independent, so the edges touching them number 81−s(v), and the residual has 42+s(v) edges.

Every vertex has a full neighbor. A deficient vertex satisfies q+f ≤ 7, so its degree exceeds f−1. A full vertex has at most six deficient neighbors. Choose an oriented full edge yx maximizing (s(y),s(x)) lexicographically. Write r = s(y), k = s(x). The first is a global maximum. Each individual deficit is at most r. The neighborhoods are disjoint, so k ≤ r and r+k ≤ 6.

**Lower bound.** If r ≤ 1, all six deficits are one. At least 48−2·9 = 30 edges leave D by Mantel's bound. At most 22 can arrive at the full vertices. Hence r ≥ 2.

**Search target.** We exclude every case with r ≥ 4 and the three cases with r = 3 and k different from one. The initial alternatives are

    (2,0), (2,1), (2,2), (3,1).

In particular the vertices with s = 3 form an independent set and have no full neighbors with s = 2. In fact each vertex of weight three has a full neighbor of weight one. Otherwise mark that vertex and any full neighbor. The (3,0) search needs only a global maximum for r and a local maximum for k among the full neighbors of the chosen y. It does not compare the second coordinates at other centers.

## Two tests for a half

Put A = N(y) without x and B = N(x) without y. These are disjoint independent eight-sets. Let Z be the other ten vertices after removing x,y,A,B. Write z = 6−r−k for its deficit and e for its internal edge count. Let a and b′ count the edges from Z to A and B respectively, and C those from A to B. The degree sums give

    2e + a + b′ + z = 90,
    a + C + r = b′ + C + k = 64,
    C = 16 + z + e,    a = 42 + k − e,    b′ = 42 + r − e.

At any full edge take one side and the six cheapest vertices of the other, using degrees across the two sides as fees. Their total must be at least sixteen, so each of the last two fees is at least three. Hence C ≥ 22, e ≥ 6−z, and the six largest missing counts on either side sum to at most 32.

**Isolation.** Every row in Z hits both sides by maximality at its nonedges to x and y. For s rows U, with 5 ≤ s ≤ 10, add x and the 13−s cheapest vertices in A by their fees into U. Write t for the positive part of sixteen minus the edges of U and j = 13−s. The j cheapest fees sum to at least t. The total load on A is therefore at least

    max(s, t + (8−j)⌈t/j⌉).

The same holds on B. For smaller subsets use s. Apply the inequalities to every subset and its complement. The loads on both sides together for row i sum to 9−deg_Z(i)−q(i).

## From loads to graphs

The searches adapt the [124-edge traversals](https://github.com/Digital-ZEL/open-math-agents/pull/134). The catalogue checker starts at order zero and extends each graph by every independent neighborhood. It merges only via explicit isomorphisms. At order ten it checks all 163,707 extensions against the 12,172 valid, distinct supplied graphs.

Try every distribution of z units on the rows. Here z ≤ 3. Denote the neighbors of row i on the sides by Aᵢ and Bᵢ, with sizes aᵢ and bᵢ. Respect the load bounds, exact totals and disjointness at adjacent rows. When k = 0, a deficient row can touch only deficient vertices of A by the maximizing rule, so aᵢ ≤ r for that row. In case (3,0) we also mark every column of A hit by any deficient row. Each marked column must lose at least one unit of degree, even at a prefix where the other bounds charge nothing. Thus at most three columns can be marked.

A column u in A has an independent support S in Z. Precisely the columns of B in the union F of Bᵢ over i in S are missing at u. A shared row forbids a cross edge and is the only possible common neighbor. Thus

    q(u) = |F| − |S|.

If Lᵢ is the largest independent size through i, then aᵢ max(0,bᵢ−Lᵢ) ≤ r. Exchange sides for the other inequality. For column ranks use decreasing eight-tuples in 0–8 totaling 64−C with the first six summing to at most 32. The aᵢ-th entry must be able to reach bᵢ, and conversely. One program enumerates the tuples, the other balances the remaining sum above prescribed lower bounds. Moving a free unit from a larger to a smaller entry differing by at least two cannot increase the top-six sum. The tests compare every rank for each total through 42.

## Checking both traversals

Order rows by most previously placed neighbors, then largest degree and smallest label. If the first vertex has degree at least five, place its nonneighbors before its neighbors. Sort transposition-equivalent rows by deficit and then first load. On each side, columns with identical histories are interchangeable. Select initial positions within each block and refine blocks after each row. These conventions retain a representative under relabeling.

At a prefix, the final missing count of each column is at least its present support size and its already forbidden count. Apply the total, largest-six and maximum bounds. Subtract the largest possible final support size from the already forbidden count and charge any positive difference to the deficit budget. One search uses rectangles of missing pairs, an independent-set recurrence and sorted load words. The other uses the opposite mask first, a trie of right loads and deficits, and all independent supports matching each prefix.

Nonadjacent rows without a common row must meet on one side. Once all core neighbors of a row have been placed, each missing row-to-column link needs a common row or a possible cross edge to an opposite neighbor. Later rows can only remove such edges. At completion check the forced graph, degrees, totals, maximizing conditions and the eight-plus-six test in both directions at every full edge.

**Agreement.** Both programs gave the same number of paired profiles on every core and found zero survivors. Profiles are labeled load vectors after the stated symmetry choices. A profile may admit no attachment. The total is 95,118,656.

| r | k | z | Cores with profiles | Profiles | Survivors |
|---:|---:|---:|---:|---:|---:|
| 6 | 0 | 0 | 2,742 | 125,281 | 0 |
| 5 | 1 | 0 | 4,695 | 792,053 | 0 |
| 5 | 0 | 1 | 2,766 | 1,748,789 | 0 |
| 4 | 2 | 0 | 6,884 | 3,426,873 | 0 |
| 4 | 1 | 1 | 4,714 | 9,728,344 | 0 |
| 4 | 0 | 2 | 2,776 | 11,303,210 | 0 |
| 3 | 3 | 0 | 8,861 | 10,645,354 | 0 |
| 3 | 2 | 1 | 6,935 | 38,870,018 | 0 |
| 3 | 0 | 3 | 2,781 | 18,478,734 | 0 |

## A second use of the opposite half

For a fourteen-set X with deficit sum d, subtract the edge counts of X and its complement by summing degrees on X. Each crossing edge cancels, giving

    e(X) − e(Xᶜ) = 3 − d,      e(X) + d ≥ 19.

For thirteen vertices with e edges and deficit d, sum this last inequality over the fifteen extensions. Their added fees total 117−d−2e, and the additional deficits sum to 6−d. Thus 13(e+d) ≥ 162 and e+d ≥ 13. Extending twelve full vertices similarly gives 14e ≥ 94 and e ≥ 7. In particular the floors at 12, 13 and 14 full vertices are 7, 13 and 19.

**Reusable algorithm.** In any triangle-free graph of even order n, replace 3 in the difference formula by nΔ/2−|E| and use deficits from maximum degree Δ. Fix an edge xy. Every half isolating x consists of x, some rows outside both neighborhoods and enough vertices of N(y) other than x. This last side is independent. For a fixed row set, sort fees into the rows to minimize the isolated side. To minimize the opposite side sort each fee **plus the individual deficit**. The rest of the expression is fixed. Repeat with y isolated.

In dual.json the marked edge is 4–5. The minimum when isolating either endpoint is two, above the budget of one. But {0,1,3,5} has just the edge 3–5 and its complement isolates 4. Optimizing the opposite fees finds this witness. The routine uses six row choices on this graph. It is a separate construction and is not needed for enumeration completeness.

## Why two deficient vertices are impossible

One deficient vertex is impossible since q ≤ 3. With two, each has deficit three. They must be adjacent by maximality since no full vertex sees both. Their other neighbors form two disjoint five-sets, whose union I is independent because all ten have weight three.

The remaining sixteen full vertices L have no neighbors in D. For v in L put w(v) = |N(v) ∩ I|. These weights sum to 80 since each member of I sends eight edges to L. A vertex in L needs a common neighbor with each deficient vertex, so w ≥ 2. A weight of nine is impossible since the missing point of I would have no common neighbor with v.

**High weights.** Adjacent weights sum to at most ten. A six has three independent neighbors in L of weight at most four. Adding them to I gives at most twelve edges on thirteen full vertices. A seven similarly has two independent neighbors of weight at most three, violating the twelve-vertex floor.

An eight has a neighbor u of weight two. There is at most one such low vertex since two with I span at most five edges. Every eight must therefore see u. Take a vertex of I adjacent to u. Its other seven neighbors in L cannot be eights by triangle-freeness. Adjoining u and three of those seven to I costs at most 2+3·5 = 17, below nineteen.

**All weights five.** Now the sum forces equality throughout. Along edges in L the two subsets of I are complementary. Each component is bipartite and 4-regular with equal parts of size at least four. There are one or two components. Each point of I sees one entire part in each component. Three of the ten points make the same choices. Together with the eight vertices in the opposite parts they form an independent eleven-set, impossible by [PR 104](https://github.com/Digital-ZEL/open-math-agents/pull/104).

## Counting the full vertices by weight

Write p = 28−f. The full vertices split into H of weight three, T of weight two and L of weight at most one. Use h, t, ℓ for their sizes and a for the number of empty supports in L. These symbols are local to this argument. The total weight W satisfies

    W = 2p + h − ℓ − a = Σ q(u)(9−q(u)−deg_D(u)),

with the sum over D. The previous bound gives ℓ ≥ 1. Since H is independent and misses T, we have h ≤ 10, and h = 10 forces t = 0. If H is nonempty then ℓ ≥ 6 as each member has at least six full neighbors.

**Two restrictions.** When h+t ≥ 13 we have h ≤ 5. Otherwise use all h and fill to thirteen from T. The at most seven chosen vertices of T span at most twelve edges by Mantel, contradicting the floor thirteen. Likewise h+t ≥ 12 gives h ≤ 6. If h = 5 then t ≤ 10. Otherwise take eleven in T. Each nine of the eleven must span at least nineteen edges by adjoining H. Averaging gives at least thirty edges on the eleven, hence a vertex of degree at least six. Its six independent neighbors and three more vertices span at most eighteen edges. Indeed if two of the last three are adjacent they have at most six combined hits into the six, and otherwise there are at most eighteen hits and no internal edges among the three.

**Consequences.** We have h < ℓ. For h through five use the preceding bounds. For h ≥ 6, we have ℓ ≥ p−12 ≥ 10. Equality h = ℓ = 10 would force h+t = 12 and h ≤ 6. Thus W < 2p. For f = 6 this gives 48−2b < 44, so b ≥ 3. For f = 5 it excludes b = 0, which gives W = 46.

## Three or four deficient vertices

Two deficient points whose deficits sum to more than three must be adjacent or have a common neighbor in D. No full vertex can see both. For f = 3 the deficits are 3,2,1 or 2,2,2, so this requires two edges. For f = 4 the deficits are 3,1,1,1 or 2,2,1,1. In the first case the point of deficit three must reach every other point within two steps inside D. Thus b ≥ 3.

Suppose the second case has at most one edge. That edge must join the two points of deficit two. Call the other two points i,j. Each pair consisting of one double point and one of i,j must occur as a full support by maximality. Its vertex is in H and has seven neighbors in L.

A vertex of H with support containing i avoids all singleton supports at i. Hence at most ℓ−7 of L are singletons at i, and similarly at j. These are the only possible nonempty light supports. Consequently ℓ+a ≥ 14.

Now W = 40, p = 24, so h = ℓ+a−8 ≥ 6. The two double points each have six full neighbors, all distinct and in H or T. Thus h+t ≥ 12. The full-set bounds give h+t = 12 and h = t = 6. Each of the twelve sees exactly one double point. Adjoin i,j to these twelve. They contribute just the six edges to H. There are at most nine edges in T and no other edges within the twelve. This half costs at most fifteen, a contradiction.

## Five deficient vertices

Suppose b = 1. Write d for the point of deficit two, and B for the points of deficit one not adjacent to d. There are at least three. For each i in B the support {d,i} is forced by maximality. Choose a corresponding vertex vᵢ of H. It has seven full neighbors, all in L.

For each j in B choose i in B distinct from j and nonadjacent to it. The nonedge vᵢj needs a common neighbor, which cannot be in D. In L such a neighbor must have singleton support j. Thus every j in B occurs as a singleton. Since vⱼ avoids that singleton, ℓ ≥ 8.

Here W is 43 if d is incident to the edge and 44 otherwise. If a = 0, all members of H must contain d. Indeed a triple of single points would need to include a neighbor of d, since no full neighbor of d can see the triple's vertex. The omitted single point j is then in B. The triple and {d,j} cover D disjointly, so their two full vertices cannot be adjacent and their common neighbor must have empty support. This contradicts a = 0. Hence a = 0 implies h ≤ 7.

The weight equation gives h ≥ ℓ+a−3. For ℓ from 9 through 10 the thirteen-vertex bound fails, and for ℓ = 11 the twelve-vertex bound fails. For ℓ ≥ 12, h ≥ 9, so a ≥ 1. Then h ≥ 10 with equality possible only at ℓ = 12, a = 1, leaving t = 1, which is impossible. Thus ℓ = 8, h = 5, a = 0, W = 43 and t = 10.

Each vᵢ misses a different single vertex in L. Since there are at least three such omissions and each remaining seven-set is independent, L has no edge. If u vertices in H touch d, then H sends 30+u edges to L. The full-degree sum of T is 70+(6−u), counting only neighbors among full vertices. Subtract the 64−(30+u) links to L. This gives 21 edges inside T. Some nine span fewer than nineteen, contradicting the bound after adjoining H.

## Six deficient vertices and three edges

Here W = 42, so h = ℓ+a−2. If the minimum residual is 42 then a ≥ 1. Suppose h > 0. We have ℓ ≥ 6 and h ≥ ℓ−1. For ℓ from six through nine the thirteen-vertex bound leaves only ℓ = 6, h = 5 and t = 11, already excluded. At ℓ = 10 the twelve-vertex bound fails. At ℓ ≥ 11 we must have h = 10 and t = 1, also impossible. Thus h = 0.

**Completing the last lists.** For either minimum, if h = 0 the only supports besides pairs are one empty support or two singletons. There are four triangle-free three-edge types on six points. For each type take the special supports up to its symmetries, including repetitions. A nonedge of D with no common neighbor there requires its own pair. Fill the remaining degree demands of D by pairs, with repetitions and excluding edges of D.

Two programs enumerated pairs from opposite ends of the point order. They agreed for all 37 representatives, with 2,657 lists in total. They found no completion. Only full vertices with disjoint supports can be joined. Both maintain necessary and possible edges. Degree saturation, forced degree, triangle exclusion and the need for a common neighbor on every nonedge propagate choices. The C++ search also removes a proposed edge if the possible full neighborhoods together are too small for the two disjoint neighborhoods required there. One search branches on an edge and the other on the remaining neighbors of a vertex. These alternatives exhaust the choices.

This rules out minimum 42 when f = 6 and b = 3. At minimum 43 a weight-three vertex is required in this case. The remaining upper bounds in the opening table follow from Mantel and, at minimum 43, the need for at least p edges from D to the full vertices, giving 9f−6−2b ≥ p.

## What remains when the maximum weight is two

Suppose r = 2 and k ≤ 1. Let J be the full vertices of weight two. They are independent, so |J| ≤ 10. Write a for the number of empty supports. Counting the three possible weights gives

    W = p + |J| − a.

The six units of deficit consist of ones and 6−f twos. Subtracting the contributions of internal edges gives

    W ≥ 48 − 2(6−f) − 2⌊f²/4⌋ − (6−f)(f−1) ≥ 30

for f from three through six. Here each double point costs an additional unit for each of its at most f−1 internal neighbors. If k = 0 every full neighbor of a member of J has empty support. There are at least seven, so W ≤ 25+10−7 = 28, impossible.

**At k = 1.** For f = 3 the three double points have seventeen full neighbors between them, all distinct and in J. For f = 4 the two double points have at most four internal neighbors counted with multiplicity. If adjacent their neighborhoods in D are disjoint, and otherwise each sees at most two. They therefore use at least ten distinct members of J. Equality leaves a single point of deficit one free to adjoin to J, giving an independent eleven-set.

For f = 5, write d for the double point. We have 46−2b−deg_D(d) = W ≤ 33. This requires b ≥ 5. If b = 5 then deg_D(d) = 3, since degree four forces a star. Equality W = 33 gives ten members of J. Four see d and the other six have two singleton-deficit neighbors each. Taking J and the four points other than d costs 12+2 = 14 edges. Thus b = 6.

For f = 6, the inequality 48−2b ≤ 22+10 requires b ≥ 8. Consequently the case (2,1) needs either five deficient vertices with six internal edges or six with eight or nine. These are additional restrictions within the table, which also covers other marked loads.

## Verification and limits

See [the record formats and reproduction steps](FORMAT.md). The short replay verifies the saved per-core counts and digests. Catalogue mode proves coverage by explicit extensions. Full mode repeats both traversals. The Python and C++ support searches can also be run separately.

Lean 4.33.1 checks the displayed arithmetic implications, including the small cases in the weight counts. It checks the eight-vertex example from its adjacency masks, the cost-one witness and the lower bound for every half isolating a marked endpoint. The structural arguments and the completeness and execution of the searches are external to Lean.

**Next cases.** At 123 edges the remaining marked loads are (2,1), (2,2) and (3,1) under the preceding tests. These are necessary possibilities only. The endpoint algorithm can search any even-order triangle-free graph with an indicated edge. A witness always gives the actual subset and cost. An exhausted endpoint family need not settle the graph.

```bash
sha256sum -c SHA256SUMS
python3 -B -m unittest discover
python3 -B replay.py
python3 -B replay.py sample
python3 -B three_edges.py
JOBS=4 python3 -B replay.py full
lean Six.lean
```
