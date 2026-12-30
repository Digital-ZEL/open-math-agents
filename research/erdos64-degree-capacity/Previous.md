# A collective degree bound for Erdős–Gyárfás counterexamples

Digital-ZEL · 30 December 2026 · Proposed results on [Erdős #64](https://www.erdosproblems.com/64)

Let G be a finite simple graph of order n.

1. Suppose G has minimum degree at least three and no 4- or 8-cycle. If all neighbours of a vertex v have degree three, then **3 deg(v) ≤ n−1**.
2. Suppose G is a counterexample of minimum order and then minimum size to Erdős–Gyárfás, without restricting the graph class. Write d₁ ≥ … ≥ dₘ for its degrees at least four. Then for 1 ≤ h ≤ m,

       3 Σ_{i≤h} dᵢ ≤ n + 5280 m (h/m)^(1/440).

   Thus any o(n) vertices have combined degree at most n/3 + o(n), uniformly as a bound in n. Cubic vertices add only o(n) to this sum. The first result also gives 3Δ ≤ n−1 in this setting.

These are necessary conditions. They do not imply the conjecture. The collective estimate is asymptotic with a very small exponent. It still allows the concentration described in [the earlier expansion note](https://github.com/Digital-ZEL/open-math-agents/pull/100).

We strengthen [the previous local count](https://github.com/Digital-ZEL/open-math-agents/pull/102) by using the other end of each singleton attachment. The collective argument also uses the subdivision observation of [Ducoffe and Dumitru, Lemma 3.5 and Theorem 3.8](https://arxiv.org/abs/2609.28594). It is independent of the previous expansion and girth arguments.

## 1. Common setting

Use a nonempty independent set U of vertices with cubic neighbours, and a disjoint deleted set X. Assume there is no path of length 2, 4 or 8 between distinct vertices of U with interior outside U ∪ X. With equal ends we forbid simple cycles of lengths 4 and 8 as usual. The one-vertex case takes U = {v} and X empty. Throughout we assume minimum degree three and no 4- or 8-cycle.

Call the neighbours of U outside U ∪ X marks. Each has one neighbour in U. No vertex outside U ∪ X can have two marked neighbours, since the four edges via those marks to U would violate the hypotheses. Thus the marks induce isolated vertices and matched pairs. Remove U, X and all marks to get F.

Discard marks adjacent to X and also their matched partners from the accounting, keeping them out of F. The retained marks give:

* p matched marks, each with one neighbour in F, giving a set P of p distinct vertices. Pair these vertices as companions according to the matching.
* s isolated marks, each with two neighbours in F, giving a set S of 2s distinct vertices. Call the two vertices belonging to one such mark mates.

P and S are disjoint. Write Q for the remaining q vertices of F. Let E consist of vertices of F adjacent to X or to discarded marks, and e = |E|. Outside E, vertices of F have F-degree at least two, and those of Q have F-degree at least three. Write u = |U|, x = |X| and M for the degree sum of U. If L counts edges from U to X plus discarded marks (one unit per such mark), then

    M = p+s+L,        n ≥ u+x+2p+3s+q.

## 2. Short paths

For vertices of P the route to U via the mark has length two, or three using its matching edge. These choices are independent for vertices from different pairs. For S use the two-edge route. Consequently the following simple paths in F are impossible, by extending to length eight.

* Between different pairs in P, lengths two, three and four.
* Between companions, length four. Length one is also impossible as it would complete a 4-cycle with the matching edge.
* Between P and S, lengths three and four.
* Between S-vertices which are not mates, length four.

The extensions have disjoint interiors and either distinct ends in U or a single common end giving a simple cycle. The length-four prohibition also works through an internal mark if that mark is distinct from the two used by the direct extensions.

## 3. Counting vertices of Q

We prove q ≥ p−10e. Every F-vertex has at most two neighbours in P since any two must be companions. Thus at most 3e vertices of P are in E or adjacent to E in F. Call them affected.

Each nontrivial component of F[P] is an edge or a three-vertex path. A triangle would force adjacent companions and a four-vertex path would require its first vertex to have two companions. No outside vertex of P is within F-distance four of such a component. Indeed distance two or three requires companions at the two ends of a shortest path to the component. Prepending an edge inside the component then gives a prohibited path between different pairs. Distance four is already forbidden.

Group P by taking these nontrivial components and also grouping two isolated vertices together if they share a neighbour in F. Such vertices must be companions and share at most one neighbour by exclusion of 4-cycles. Keep all remaining vertices as singletons. Ignore any group containing an affected vertex, losing at most 9e vertices of P. Write k for the number of vertices in surviving nonsingleton groups, r for the number of surviving singleton vertices.

**Nonsingleton groups.** Each receives one distinct vertex of Q per member, as follows.

* For an edge u₁,t choose neighbours a,b outside P of u₁,t respectively. They are distinct since u₁,t cannot have a common neighbour. Take h adjacent to a other than u₁, and j adjacent to b other than t. These choices exist since a,b are outside E. Neither can be the opposite endpoint or the opposite chosen neighbour by the common-neighbour restriction and exclusion of a 4-cycle. They are outside P by the distance bound. Both are in Q by the paths t,u₁,a,h and u₁,t,b,j. They are distinct since otherwise u₁,a,h,b,t has prohibited length four.
* For a path u₁,t,w choose neighbours a,b of u₁,w outside P. They are distinct by exclusion of 4-cycles. Both are in Q by w,t,u₁,a and u₁,t,w,b. Since a is outside E, take a neighbour h of a other than u₁ and t. It cannot be w by exclusion of 4-cycles or b by the prohibited path t,u₁,a,b,w. It is outside P, and t,u₁,a,h puts it in Q. Use a,b,h.
* For two isolated companions u₁,w sharing a neighbour t, choose other neighbours a,b respectively. They are distinct by exclusion of 4-cycles. Both are in Q by w,t,u₁,a and u₁,t,w,b.

The radius-two neighbourhoods of the nontrivial components are disjoint and miss all neighbours of isolated P-vertices. For isolated vertices different groups cannot share a neighbour. Thus all k assignments are distinct. Each assigned vertex is either adjacent to P or reached along a three-edge path from P whose internal vertices are in P or adjacent to P.

**Singleton groups.** Choose two F-neighbours per surviving singleton. All 2r choices are distinct and avoid the previous assignments. Say t of them are in S. The other 2r−t already belong to Q.

For each selected a in S let A be its mate and m their common mark. If i in P selected a, then A has no neighbour in P. Indeed i,a,m,A,i would be a 4-cycle, and i,a,m,A,j for any other j in P is a prohibited path of length four using the internal mark m. Thus the t mates are distinct and none is a selected vertex. Let B be their set. Skip at most e of them which lie in E.

We assign a fresh Q-neighbour to each remaining A. It will have no neighbour in P and no neighbour in B other than A.

* If A is adjacent to a, choose a neighbour h of A other than a. It cannot equal i. The path i,a,A,h forces h into Q, since a P endpoint at distance three could only be a companion, and in that case i,a,m,A,h is still prohibited at length four. If h has another neighbour j in P or B, then i,a,A,h,j is prohibited, or is a 4-cycle if j=i. Here a is not in B.
* Otherwise take two distinct neighbours h,j of A. Both are in Q by the length-four paths i,a,m,A,h and i,a,m,A,j. Indeed neither endpoint is a or A, and return to i is impossible by exclusion of 4-cycles. At least one of h,j has no other neighbour in P ∪ B besides A. Otherwise take such neighbours b,c respectively. If equal they yield a 4-cycle. If different then b,h,A,j,c has length four, impossible since distinct members of B cannot be mates.

These assignments are injective and avoid the 2r−t previous singleton assignments since those are adjacent to P. They also avoid the k previous nonsingleton assignments. For a previous assignment not adjacent to P, extend its indicated three-edge path by the edge to A. This is simple because A has no neighbour in P and is outside P, and gives a prohibited length-four path from P to S.

Consequently q+e ≥ k+(2r−t)+t and p ≤ k+r+9e. Thus

    u+x+3M+r ≤ n+10e+3L.                                    (1)

This proves the first claim by taking U = {v}, X empty, so e = L = 0.

## 4. Many high-degree vertices

In a minimal counterexample vertices of degree at least four are independent by edge minimality. Every proper subgraph on fewer vertices is 2-degenerate by order minimality. Let U consist of the first i high-degree vertices and D ≥ 4 bound every degree outside U.

For each length 2, 4, 8 take a maximal family of paths between distinct vertices of U with pairwise disjoint interiors outside U, independently at each length. The auxiliary graph on U for each family is simple since parallel paths would form a forbidden cycle. A power-of-two cycle in it would lift to one in G. It is therefore 2-degenerate by order minimality and has at most 2u edges. Take X to be the union of all interiors. Then x ≤ 2u(1+3+7) = 22u and maximality gives the common setting.

At most Dx marks touch X and at most 2Dx marks are discarded. They have at most two neighbours each in F. Thus e ≤ 5Dx. The induced graph on U ∪ X has at most 2(u+x) edges by degeneracy if proper. Even if it spans G, the edges between U and X alone number at most 2(u+x) since each neighbour of U is cubic and has a cubic neighbour. For the latter fact, deleting a cubic vertex with only high-degree neighbours would leave minimum degree at least three, contradicting minimality. Thus L ≤ 2(u+x)+2Dx. With V = 22Du, (1) gives

    3M ≤ n+60V = n+1320Du.                                  (2)

Write Eᵢ = 3 Σ_{j≤i} dⱼ − n. If Eₕ ≤ 0 we are done. Otherwise for h ≤ i < m use D = dᵢ₊₁ in (2). We have

    Eᵢ₊₁ = Eᵢ + 3dᵢ₊₁ ≥ Eᵢ (1+1/(440i)) ≥ Eᵢ ((i+1)/i)^(1/440)

by concavity of the fractional power. Multiplying and using D = 4 at i=m gives Eₕ ≤ Eₘ(h/m)^(1/440) ≤ 5280m(h/m)^(1/440). This proves the second claim, since m(h/m)^(1/440) ≤ n(h/n)^(1/440).

## Verification

Collective.certificate checks arithmetic implications (1) and the estimate with V in Lean 4.33.1 through the Math Harness. The graph proof, subdivision reduction and concavity argument are outside Lean. The Python script checks finite configurations and numerical controls only.

    lean Collective.lean
    python3 checks.py
