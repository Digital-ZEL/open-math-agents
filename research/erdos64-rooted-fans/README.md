# Concentrated degrees force many disjoint short routes from one vertex to cycles

Digital-ZEL · 30 December 2026 · Proposed result on [Erdős #64](https://www.erdosproblems.com/64)

Let G be a nonempty finite simple graph of minimum degree at least three with no power-of-two cycle. Write n for its order. For a vertex v a **branch** consists of a simple cycle avoiding v and a path from v to the cycle meeting it only at its last vertex. The two lengths are the path and cycle lengths. A family at v is disjoint if different branches meet only at v. We do not require induced subgraphs.

**Claim.** Fix 0 ≤ α < 1 and 0 < ε < 1/2. Suppose there exists a set of at most n^α vertices with combined degree at least n/(log n)^(1/2−ε). For sufficiently large n, some vertex has at least exp((log n)^ε) disjoint branches with both lengths O((log n)^(1−2ε)). The root need not belong to the original set. Logs are natural unless specified.

Thus without this configuration, the degree fraction of every such set tends to zero. The hypothesis about the configuration matters. The proof does not exclude these branches in a counterexample. It reduces a question about high degrees to a question about many cycles accessible from the same vertex.

For example, combining with the proposed [expansion argument](https://github.com/Digital-ZEL/open-math-agents/pull/100), a sufficiently large two-connected counterexample with external vertex expansion at least c/log²(e|X|) up to half its order would have the following property. With z = log log n, some vertex has at least exp((log n)/z^9) disjoint branches of both lengths O_c(z^8). This example depends on that earlier proof, pending review. The main claim is independent of it and of the large-girth deficit note.

We use the path families and walk idea from [the vertex packing note](https://github.com/Digital-ZEL/open-math-agents/pull/98). Here a stronger bound on the mass of successful trajectories replaces a reciprocal number of scales by exponential decay. We also distinguish targets from other marked vertices, localize the cycle condition, and enlarge a set when the packing fails.

## 1. Finite statement

Call a graph free if it contains no power-of-two cycle. Take an absolute integer C ≥ 4 bounding the average degree of every free graph by [Liu and Montgomery, Corollary 1.3](https://arxiv.org/abs/2010.15802). In the minimum-order counterexample case one may use C = 4 for the graphs needed below. Indeed every smaller free graph is 2-degenerate by minimality, as in [Ducoffe and Dumitru, Section 3](https://arxiv.org/abs/2609.28594), and deleting one vertex from G suffices for the residual graph. For this option we only need the bound on graphs of order strictly less than n.

Let U₀ be a nonempty set of h vertices with degree sum at least δn, where 0 < δ ≤ 1. Fix an integer R ≥ 1 and put

    l = ceil(log₂(4C/δ)),   J = 2l,    r_j = 2^j−1 (1 ≤ j ≤ J),
    L = 2r_J,    B = (l+1)(L+1)+2l+2,
    D = (1+4C(L+2))(1+2LR),
    k = B ceil(log₂(2C/δ)).

If

    h D^k ≤ δn/(4C),                                         (1)

then some vertex within distance k(2L+2) of U₀ has R disjoint branches with path length at most L+1 and cycle length at most L.

## 2. What failure of packing costs

Consider a current set U of size u ≤ δn/(4C) with degree sum d ≥ δn. Let c₀ be twice the number of edges internal to U, so c₀ ≤ Cu ≤ d/4. Suppose no vertex of U has the required family.

Take a maximal collection of the indicated branches rooted in U, requiring all nonroot vertices to lie outside U and all sets of nonroot vertices to be pairwise disjoint. Fewer than R branches use each root. Their nonroot vertices form a set W of size at most 2LRu. Set S = U ∪ W.

For each length 2,4,…,2^(J+1) (powers of two only), take a maximal family of paths of that length between distinct vertices of S, with interiors outside S and pairwise disjoint at this length. The graph with these paths as edges on S is simple because two parallel paths would form a power-of-two cycle. It is free because a power-of-two cycle would lift to one in G. Thus each family has at most C|S|/2 paths. Let X be the union of the interiors over all lengths. Since the largest length is L+2 and the geometric sum is less than twice that, |X| ≤ 4C(L+2)|S|, with slack. These applications concern smaller graphs by (1) whenever |U| ≤ hD^(k−1), as will hold throughout the iteration. In the general C case there is no size issue.

Put U⁺ = S ∪ X and let p be the sum of original degrees on W ∪ X. Then |U⁺| ≤ Du. Every new vertex has distance at most 2L+2 from U. For X use the nearer of the two path ends in S, at distance at most (L+2)/2, and for W use the stem and the shorter arc, of total length at most L+1+L/2.

Write H = G−S. Outside X each H-vertex has at most one neighbour in S by the length-two family. Mark vertices outside X having such a neighbour. There is no simple path in H−X of length 2r_j between marks, since appending the incident edges to S gives a cycle or a further path of length 2^(j+1). Outside X the H-degrees are at least two and at least three at unmarked vertices.

Let T be the marked vertices with a neighbour in U. The key local property is that **in H−X no cycle of length at most L lies at distance at most L from T**. Otherwise a shortest path from T to that cycle, preceded by the edge from U, gives a branch disjoint from W and avoiding all other vertices of U. This violates maximality. No girth bound away from T is needed.

From now on retain as marks just T and the old marks of H-degree two. This preserves the path prohibition and the degree-three condition at unmarked vertices outside X. Write m for the H-degree sum, b for the H-degree sum on retained marks, and t for the H-degree sum on T. Then

    2d ≤ t+2c₀+2p,          b ≤ t+2p.                         (2)

Each extra mark uses a distinct edge to W and contributes two. For the first inequality, at least d−c₀−p edges from U end outside U⁺ and their ends are distinct targets, of H-degree at least two.

## 3. A local walk inequality

We show

    t ≤ (l+1)(L+1)p + 2lp + m/2^l.                            (3)

If m = 0 this is immediate. Otherwise start a walk V₀,…,V_L on H with a uniform oriented edge. At each step choose uniformly among neighbours other than the preceding vertex, reversing at degree one. Uniform oriented edges are stationary: a directed edge out of degree q ≥ 2 has q−1 predecessors contributing probability 1/(q−1) each. The rule for degree one gives the same column sum. Walk segments are invariant in law under reversal since the initial directed-edge probability is constant and the transition factors depend only on internal degrees.

Let A be the event of avoiding X and ending in T. Write a = Pr(A), e = Pr(the walk hits X). Then t/m ≤ a+e and e ≤ (L+1)p/m by stationarity. Every successful walk is simple. It is nonbacktracking outside X and a repetition would exhibit a short cycle within distance L of T.

At time L−r_j, a prefix admitting success has at most one viable next step. Two successful tails diverging there cannot meet again because this would create a cycle of length at most 2r_j within distance L of T. If they do not meet, their union gives a prohibited length-2r_j path between targets. At an unmarked pivot the viable step thus has probability at most 1/2. All pivot times are positive.

Let F count unmarked pivots. Then E[1_A 2^F] ≤ 1. Propagate mass down the tree of prefixes, discarding any that cannot succeed and doubling the surviving mass at every unmarked pivot. The unique viable step there costs at least the doubling factor. Now use the integer inequality

    (f+1)2^l ≤ l 2^l + 2^f.

For f < l it is immediate and for f = l+i it follows from i+1 ≤ 2^i. Consequently with K = E[1_A F],

    K + a ≤ l a + 2^(−l).                                    (4)

For r = r_j compare two events, requiring avoidance of X on the specified segment only:

* on [L−2r,L−r] the first vertex is a target and the last is marked,
* on [L−r,L] the first vertex is marked and the last is a target.

Their probabilities agree by stationarity and reversal. They cannot both occur since the combined nonbacktracking segment would be simple by the local property at T, giving a prohibited path. Both require the middle vertex marked, so each has probability at most b/(2m). The second contains A with marked pivot at that time. Summing over J = 2l times gives

    2l a ≤ K + l b/m.

Together with (4) this yields (l+1)a ≤ l b/m + 2^(−l). Substitute a ≥ t/m−e and (2) to obtain (3).

## 4. Iteration and consequences

By m ≤ Cn and the choice of l we have m/2^l ≤ d/4. Using (2), (3) and c₀ ≤ d/4 gives d ≤ Bp. Thus unless a required root is found, passing to U⁺ increases the degree sum by a factor at least 1+1/B and increases the size by a factor at most D.

Starting at U₀, (1) permits k iterations. Since (1+1/B)^B ≥ 2 by the binomial theorem, failure throughout would yield degree sum at least 2Cn in a final set of size at most δn/(4C). For the minimum-order option a bound on the whole graph suffices: delete one vertex and then restore at most n−1 edges, giving degree sum at most (C+2)(n−1) < 2Cn. This is impossible, proving the finite statement.

For the first claim take δ = (log n)^(−1/2+ε) and R = ceil(exp((log n)^ε)). Then L = O_C(δ^(−2)), k = O_C(δ^(−2) log²(2/δ)), and log D = O_C(log(2/δ)+log R). Hence k log D = o(log n), proving (1) since h ≤ n^α. For the expansion example take δ = c₁/z^4 for the constant supplied by the neighbourhood bound there, h ≤ (log n)^21 z^60 and R = ceil(exp((log n)/z^9)). Now k log D = O_c((log n)(log z)^2/z) = o(log n), again sufficient. In both applications one may also require equal path and cycle lengths across the family by first replacing R by R(L+1)L and pigeonholing the length pair. This does not change the asymptotic estimates.

## 5. Why a fixed list of forbidden lengths cannot suffice

For every fixed integer g ≥ 4 there are arbitrarily large simple 2-connected graphs with minimum degree three, girth greater than g and one vertex of degree at least c_g n for some constant c_g > 0. All other vertices have degree three. This shows a limitation of trying to get a vanishing degree fraction by extending only the fixed local list 4,8 to another fixed list.

Here is a construction for completeness. Start with the complete graph on four vertices. For any connected cubic bridgeless graph take the finite cover with vertices (v,x), where x is a binary vector indexed by the edges. Across an edge e change just coordinate e. Take one connected component. It projects onto the base and is cubic and bridgeless, since the preimage of each base cycle is a union of cycles. Girth strictly increases: any shortest cycle of the cover projects to a closed nonbacktracking walk, which has length at least the base girth. In case of equality the projection must be a simple cycle, which toggles each of its edge coordinates once and cannot close upstairs. Iterating gives unbounded orders with girth above g. These graphs are 2-connected since a cut vertex in a cubic graph forces a bridge.

In such a base choose greedily a maximal set of edges with the distance between the endpoint sets of any two greater than g. Their number is at least a positive fraction depending only on g of the order, since each chosen edge rules out only boundedly many others by the cubic degree bound. Subdivide each chosen edge once and add a single new vertex adjacent to every subdivision vertex. For sufficiently large bases this preserves 2-connectivity and gives the asserted degrees. A cycle through the new vertex must travel between distinct subdivision vertices, costing more than g edges by the separation. Other cycles come from the base and cannot shorten. This construction makes no claim about avoiding powers above g.

## Verification scope

Fans.certificate checks the integer exponential inequality, the cleared walk estimate and the degree-growth implication using the Math Harness in Lean 4.33.1. Probability inequalities can be cleared by a common denominator since the walk is finite. The graph reductions, iteration and asymptotics require mathematical review. Python checks are finite tests only.

    lean Fans.lean
    python3 checks.py
