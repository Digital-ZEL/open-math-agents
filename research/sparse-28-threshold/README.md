# Sparse halves from 123 edges at order 28

**Theorem.** Every triangle-free graph on 28 vertices with at least 123 edges contains fourteen vertices spanning at most fifteen edges.

This lowers the [previous threshold](https://github.com/Digital-ZEL/open-math-agents/pull/134) by one edge. It removes all 29 remaining deficient cuts at 123 edges. Both rows with maximum degree nine and minimum residual 42 or 43 now have upper endpoint 122. All eight minimizing degree and residual pairs still require work. Order 28 and [Erdős 128](https://www.erdosproblems.com/128) remain open. This is a computer-assisted result with no prize claim.

**Reduction.** Add edges while preserving triangle-freeness until the graph is maximal. Every induced edge count can only increase. At 124 edges or more use the preceding theorem. At 123 the average degree exceeds eight. Maximum degree at least ten is covered by [PR 104](https://github.com/Digital-ZEL/open-math-agents/pull/104).

Suppose then that a maximal triangle-free graph has 123 edges, maximum degree nine and at least sixteen edges on every fourteen vertices. A full vertex has degree nine. Set q(v) = 9 − deg(v) and let s(v) be the sum of q over its neighbors. The total deficit is six. At a full vertex the neighbors are independent and deleting the closed neighborhood leaves 42 + s(v) edges.

Choose a full edge yx maximizing the ordered pair (s(y), s(x)) lexicographically. Write the pair as (r,k). [PR 144](https://github.com/Digital-ZEL/open-math-agents/pull/144) and [PR 147](https://github.com/Digital-ZEL/open-math-agents/pull/147) leave only **(3,1) and (2,2)**. We rule out both. A separate bound for 122 edges appears below.

## The two sides of a marked edge

Put A = N(y) ∖ {x} and B = N(x) ∖ {y}. These disjoint independent eight-sets carry deficits r and k. The remaining ten vertices Z outside both neighborhoods have total deficit two, either one double or two singles. Write e for the edges on Z, a and b for its links to A and B, and C for the links between A and B. Degree sums give

    2e + a + b + 2 = 90,    a + C + r = b + C + k = 64,
    C = 18 + e,    a = 42 + k − e,    b = 42 + r − e.

At any full edge take eight on one side and the six cheapest on the other, charging for cross edges. The last two charges are each at least three. Thus C ≥ 22 and e ≥ 4. On either side the eight missing-neighbor counts total M = 64 − C, with their six largest totaling at most 32.

For row i in Z write Aᵢ and Bᵢ for its sets of neighbors on the sides, with sizes aᵢ and bᵢ. Each size is positive by maximality at the nonedges to x and y. The sizes sum to 9 − deg_Z(i) − q(i). Adjacent rows have disjoint masks on each side.

For s rows U with s ≥ 5, take x, U and the j = 13 − s cheapest columns of A, charging for edges to U. The first j charges must sum to at least t = max(0, 16 − e(U)). The remaining charges are each at least ⌈t/j⌉. Apply this to B with y as well. On either side the total load of U is at least

    L(U) = max(s, t + (8 − j)⌈t/j⌉).

Use L(U) = s for smaller sets. Both sides are tested on every subset, including Z.

## From loads to partial graphs

A column u in A has an independent support S in Z. Its missing neighbors in B are precisely the union F of Bᵢ over i in S. A shared row forbids a cross edge and is the only possible common neighbor for such a nonedge. Thus q(u) = |F| − |S|. The same holds on exchanging sides.

Let hᵢ be the maximum independent size through row i in Z. Each of the aᵢ columns it hits misses at least bᵢ opposite columns. Hence aᵢ max(0,bᵢ − hᵢ) ≤ r. Similarly bᵢ max(0,aᵢ − hᵢ) ≤ k. The aᵢ-th largest missing count must be able to reach bᵢ, and conversely. We bound each rank over eight-tuples in 0 through 8 totaling M with top six summing to at most 32. Enumeration and balancing give the same ranks.

**A forced deficit.** Every full vertex in A has weight at most k by the choice of x. If q(i) > k, every column in A hit by i must therefore be deficient. Charge each such column at least one unit, even at a partial support. In (3,1) this limits the double row to three hits in A.

At a prefix let S₀ and F₀ be the support and forbidden set already seen, H the largest possible final independent support size, and d the forced charge, zero or one. The final deficit is at least max(d, |F₀| − H). The final missing count is at least max(|S₀| + d, |F₀|). Check the total deficit budget, total missing count, largest entry and largest-six bound using these lower bounds. No assumption is made that separate maxima H are jointly attainable.

## Symmetry and three counts

Rows whose transposition preserves the core may be sorted by increasing deficit and, within ties, increasing A load. In each such block bᵢ decreases weakly. For (2,2) exchanging x and y preserves both hypotheses and restores sorted order by reversing the B loads within each equal-deficit block. Keep the lexicographically smaller A word, including ties. This operation is an involution on sorted profiles. A tie need not identify the attachments. Both searches still explore all allowed masks for the retained word.

**Independent count.** A third program uses the original catalogue order and counts profiles before the side exchange. It checks both a subset U and its complement using just the load of the smaller set and the known totals. If D(U) is the combined demand on U, its A load lies in

    [L(U), D(U) − L(U)] ∩
    [a − D(Z ∖ U) + L(Z ∖ U), a − L(Z ∖ U)].

Thus no inequality needs more than five variables. Count a profile as fixed if every block equals its reversed opposite word. The 117,440,618 oriented profiles for (2,2) include 13,998 fixed ones. The remaining profiles pair off. Keeping one per pair gives 58,727,308 including the fixed profiles.

**Attachments.** For the other two traversals, order rows by most placed neighbors, then highest degree, then smallest label. If the first row has degree at least five, place its nonneighbors before its neighbors. Equal column histories are interchangeable on each side. Select an initial segment in each such block and refine the blocks after each row. These relabelings preserve earlier decisions.

One traversal sorts packed load words and adds rectangles Aᵢ × Bᵢ to the missing pairs. The other branches on B first, stores right loads and deficits in a prefix tree and recomputes missing pairs from column supports. For H they use respectively an independent-set recurrence on eligible rows and a table of all independent supports agreeing with the prefix.

## Coverage and verification

Nonadjacent rows without a common row must meet on one side. Once all core neighbors of a row have been placed, each missing row-to-column link needs a common row or a still possible cross edge to an opposite neighbor. Later rows only remove cross edges. A trial that would destroy the last such witness can be skipped. At completion check degrees, edge totals, the weight bounds and the eight-plus-six test in both directions at every full edge. The first traversal uses these common-neighbor conditions incrementally. The second also checks every completed vertex pair directly.

The catalogue checker adds every independent neighborhood at each successive order. It identifies graphs only by explicit adjacency-preserving bijections. At order ten the 163,707 extensions give exactly the 12,172 supplied graphs up to isomorphism. A separate nauty generation produced the same sorted canonical list.

| Mark | Cores with profiles | Profiles | Visits per traversal | Survivors |
|---:|---:|---:|---:|---:|
| (3,1) | 4,756 | 58,363,198 | 2,530,345,162 | 0 |
| (2,2) | 6,938 | 58,727,308 | 3,051,278,787 | 0 |

All three profile counts agree on every core after the side quotient. The two attachment searches also agree on recursive visit counts. A profile records both row loads and determines the deficits. It may admit no attachment. Zero survivors across the 117,090,506 profiles contradict the required mark and prove the theorem.

See the [record format and replay](FORMAT.md). Lean 4.33.1 on Linux and macOS checked the degree domination argument below, the weighted sum inequality and numerical implications. The graph reductions, symmetry argument and exhaustive search are external to Lean. The saved counters allow an integrity check. Full replay rebuilds the searches.

## A lower bound at 122 edges

**Proposition.** In a triangle-free graph on 28 vertices with 122 edges, maximum degree nine and at least sixteen edges on every fourteen vertices, some full edge has weight sum at least four. Equivalently its two residual edge counts total at least 86. Maximality is unnecessary for this statement.

Now the deficits sum to eight. Write D for the f deficient vertices and p = 28 − f. Each vertex has a full neighbor. Indeed a deficient vertex satisfies q(v) + f ≤ 9, so its degree is at least f, and a full vertex has at most eight deficient neighbors. Suppose every full edge has weight sum at most three. All full weights, hence all individual deficits, are at most three.

**Weighted Mantel bound.** In any triangle-free graph take a maximum-degree vertex z. Complete all edges between N(z) and its complement and remove all edges within the parts. Each vertex in N(z) already had all its neighbors in the other part, and each vertex outside had degree at most |N(z)|. No degree decreases. Thus any nonnegative weighted degree sum is maximized by some complete bipartite graph. For a fixed smaller part size, put the largest weights there, since they receive the larger degree.

Let b,c count the double and triple deficits and let W sum the weights of all full vertices. Sum contributions from D. With s the smaller part size and t the weight on that part of a maximizing bipartition for D,

    W = 64 − 2b − 6c − Σ q(v) deg_D(v)
      ≥ 64 − 2b − 6c − 8s − (f − 2s)t.

We have f+b+2c = 8, b+c ≤ f and t ≤ min(3s, 2s+c, s+b+2c). These imply **W ≥ p + 12** by splitting on f − 2s from zero through eight. The test suite also checks all ten partitions of eight with parts at most three.

## Finishing the lower bound

For a set X write d(X) for its deficit sum. On fourteen vertices degree subtraction gives e(X) − e(Xᶜ) = 4 − d(X), so e(X) + d(X) ≥ 20. If e + d has floor B on sets of size m+1, sum over all one-point extensions of an m-set. The new edges total 9m − d − 2e and the new deficits total 8 − d. Hence

    (26 − m)(e + d) + 9m + 8 ≥ (28 − m)B.

This gives floors 14, 8 and 2 at sizes 13, 12 and 11. In particular eleven full vertices cannot be independent.

Let a count full vertices of weight zero, j those of weight at least two, and h those of weight three. The j vertices are independent by the presumed edge bound, so j ≤ 10. We have W = p + j + h − a, whence h ≥ a + 2. Every vertex of weight three has at least six full neighbors, all of weight zero. Thus a ≥ 6, h ≥ 8 and a ≤ 8.

There are at least p − a ≥ 12 full vertices of positive weight. Take all h vertices of weight three and fill to twelve with other positive full vertices. Only the at most four added vertices can contribute edges. Even six edges would fall short of the floor eight. This contradiction proves the proposition.

For 122 edges the full residual is 41 plus the weight. Mark an edge maximizing the **sum** of the two weights. Its disjoint neighborhoods contain at least four units of deficit, leaving at most four on the ten outside vertices. This last selection rule differs from the lexicographic choice used for 123 edges.

## An upper bound at 122 edges

Now assume maximality as well. Every full vertex leaves **41 to 46** edges. For the upper bound suppose a full vertex has weight at least six and choose yx as in the 123-edge search, maximizing lexicographically. Then r ≥ 6 and k ≤ 8 − r. The outside deficit z = 8 − r − k is at most two. The same proof and catalogue apply with

    2e + a + b + z = 90,    C = 15 + z + e,
    M = 49 − z − e,    a = 41 + k − e,    b = 41 + r − e.

In particular C ≥ 22 forces e ≥ 7 − z. At a double row or a single row with deficit greater than k, all its A columns must again be deficient. The terminal tests only require the weaker global weight bound r+k alongside the bound k at full neighbors of y. This can only retain extra candidates.

| Mark | Outside deficit | Cores with profiles | Profiles | Survivors |
|---:|---:|---:|---:|---:|
| (8,0) | 0 | 1,244 | 10,407 | 0 |
| (7,1) | 0 | 2,700 | 109,832 | 0 |
| (7,0) | 1 | 1,365 | 185,483 | 0 |
| (6,2) | 0 | 4,653 | 737,032 | 0 |
| (6,1) | 1 | 2,748 | 1,611,467 | 0 |
| (6,0) | 2 | 1,389 | 1,588,023 | 0 |

The same three counts agree on all 4,242,244 profiles, with no exchange of sides. This excludes r ≥ 6. In particular every individual deficit is at most five, as every vertex has a full neighbor. This is a restriction at 122 edges. It does not settle that edge total.

## Which deficient cuts remain?

Let b now count edges within D. The minimum full weight t is the minimum residual minus 41. The [minimum-44 exclusion](https://github.com/Digital-ZEL/open-math-agents/pull/140) and earlier bounds leave t = 0, 1 or 2. The table lists the values of b passing these necessary conditions. A dash means no value remains.

| Minimum | f = 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 41 | 1 | 1–2 | 0–4 | 0–6 | 0–9 | 0–12 | 0–16 |
| 42 | — | — | — | 0–6 | 0–9 | 0–12 | 0–16 |
| 43 | — | — | — | 0, 1, 3 | 0–6 | 0–9 | 0–12 |

There are 55, 47 and 33 pairs (f,b), respectively, down from 58, 50 and 43 in the earlier cut screen. At minimum 43 and f = 5 the deficits have to be 1,1,2,2,2.

The deficit cap gives f ≥ 2. For f = 2 or 3 the two largest deficits total more than five. They cannot share a full neighbor, so maximality gives b ≥ 1. Mantel gives b ≤ ⌊f²/4⌋.

A support is the set of deficient neighbors of a full vertex. If t ≥ 1 every support is nonempty, so the total of their sizes, 9f − 8 − 2b, is at least 28 − f. Hence f ≥ 4 and at f = 4 we have b ≤ 2. Write E = 10f − 36 − 2b for the total excess over singleton supports.

When t = 2, let j count deficit-one points. Each support S contains at most 2(|S|−1) of them, since none occurs as a singleton. Their degrees in D sum to at most min(2b, b + ⌊j²/4⌋). Consequently

    2E ≥ 8j − min(2b, b + ⌊j²/4⌋),    j ≥ 2f − 8.

For f = 6, 7, 8 this gives the last three upper bounds in the table.

## Covering the missing pairs

It remains to justify the small cases at f = 4 with t ≥ 1 and f = 5 with t = 2. Fix the sorted deficit list and try every labeled triangle-free graph on D with b edges. A pair in D with neither an edge nor a common neighbor there must occur together in some support. Each support is independent with weight between t and five.

At t = 1 charge |S|−1 for using S. The total budget is E. At t = 2 charge 2(|S|−1) minus the number of deficit-one points in S. This is nonnegative. For each point i put dᵢ = 9 − q(i) − deg_D(i). The budget is 2E minus the sum of dᵢ over the deficit-one points.

If i has deficit one at t = 2, each of its dᵢ occurrences either shares a support with another deficit-one point nonadjacent to i or costs at least one. Thus dᵢ is at most the budget plus the sum of dⱼ over such other points.

After these checks, minimize the cost of covering the required pairs, ignoring the individual multiplicities. Select the first uncovered pair and branch over every permitted support containing it. Remove all pairs covered by that support. Nonnegative costs allow us to omit unused and repeated supports from this relaxation.

| f | t | Values of b in order | Labeled inputs | Passing inputs |
|---:|---:|---|---|---|
| 4 | 1 | 0, 1, 2 | 5, 30, 75 | 0, 0, 0 |
| 4 | 2 | 0, 1, 2 | 5, 30, 75 | 0, 0, 0 |
| 5 | 2 | 0 through 6 | 3, 30, 135, 330, 420, 216, 30 | 1, 10, 0, 2, 0, 0, 0 |

The test suite independently adds the supports one by one, storing the minimum cost for each reachable set of covered pairs. Both algorithms give these counts. Passing inputs may fail to realize the required multiplicities or a graph on 28 vertices.
