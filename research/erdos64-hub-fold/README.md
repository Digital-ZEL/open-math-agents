# Power cycles, expansion and the identification of high-degree vertices

Digital-ZEL · 31 December 2026 UTC · Proposed partial results on [Erdős–Gyárfás, Erdős #64](https://www.erdosproblems.com/64)

**Status.** Research draft for independent review. The arguments below and in [Routing](Routing.md) and [Fragments](Fragments.md) are mathematical proofs proposed for checking. The Lean file covers selected implications only. The first claim uses finite computation. Neither claim settles the general minimum-degree-three problem.

**Addendum.** [Tight.md](Tight.md) strengthens Claim 1 to parameter 125 with one additional finite search. We retain the original proof for 120 below so it can be checked separately.

## Claims

Work with finite simple graphs. A power cycle is a simple cycle of length a power of two. Call a graph of minimum degree at least three without a power cycle a counterexample. Write ∂X for the vertices outside X with a neighbour in X. A graph of order N has parameter p ≥ 1 if |∂X| ≥ |X|/p whenever |X| ≤ N/2. Unmarked logarithms are natural.

1. **Many cycles of one length.** There are absolute constants c, η > 0 such that every sufficiently large graph of order N and parameter 120, with at most ηN vertices of degree below three, contains at least c N/(log N)^8 pairwise edge-disjoint cycles of **one common power-of-two length** at most C(log N)^8, where C = 10^8. The length can depend on the graph. There is no maximum-degree assumption.
2. **Reduction.** For every sufficiently large counterexample of parameter p, where p is a positive integer satisfying

       p ≤ 7 log₂(log log N),

   the construction produces a counterexample of order at most

       6 (1 + 2k(1+k) + 2) · 6^(d+1),    k = 8p,
       d = 2 · 2^max(m−3,0),    1500 max(m−3,0) ≤ 191p,

   for a power of two m arising below. This is (log N)^o(1) in the stated range. In particular a sufficiently large **minimum-order** counterexample cannot have this expansion. The reduction specifies the pieces and identifications used in the smaller graph.

**Local form.** Take any N vertices in an ambient graph. Suppose the induced subgraph has the stated parameter and there are at most N exp(−√(log N)) vertices outside it with neighbours inside. Claim 1 allows up to ηN vertices inside of ambient degree below three and still gives the packing, using only edges with at least one end inside. For Claim 2 assume the ambient graph is a counterexample. The reduction produces the stated witness of size measured against N. Taking the entire graph gives the two claims above.

**How the multiplicity follows.** We show that for some η, δ > 0, whenever y ≤ ηN counts the low-degree vertices inside, a set meeting every power cycle of length at most C(log N)^8 in the allowed edges must contain at least δN edges. If this fails, take a sequence tending to infinity with both y and the hitting set size z being o(N), by taking both fractions below 1/i for the ith example. Remove those edges. The proof below obtains a forbidden surviving cycle. Thus a maximal edge-disjoint packing of those cycles has total length at least δN, since its union is a hitting set. The sum of the possible distinct lengths is at most 2C(log N)^8 by geometric summation. Some one length occurs at least δN/(2C(log N)^8) times. In Claim 2 take y = z = 0 throughout.

### Road map

Remove a set of hubs at a gap in the **sum of degrees**. A single exceptional set of vertices then accounts for all failed routing requests simultaneously. Paths of a fixed power length between hubs can be packed only sparsely. This permits identifying all hubs inside small pieces, even when the number of hubs is a power of N.

A cycle through the identified vertex can open into a path between different original hubs. In that case we realize two internally disjoint paths and control their **combined** length. One parity change suffices for the pair. This removes the need to distinguish hubs in the balancing step. For Claim 1 the last step instead uses the size forced by a two-terminal obstruction.

We use [Liu and Montgomery, Theorem 1.1](https://arxiv.org/abs/2010.15802). In a graph of sufficiently high average degree d, the theorem gives every even length in [(log h)^8,h] for some h ≥ d/(10(log d)^12). Choose the degree threshold large enough that the interval contains the first power of two at or above (log h)^8, of length at least four. Since the largest even integer through h occurs, h is less than the order plus two. Thus in a graph of order at most N the resulting cycle has length at most 2(log(N+2))^8. We will apply this twice. The exponent eight in Claim 1 comes from these applications. The routes themselves will use fewer than R^(15/2) edges with R as below. Other standard inputs include Menger's theorem, integral flow, fractional Hall, elementary linear programming and the variance bound for independent bounded differences. We give the routing details separately to make the argument checkable without relying on earlier drafts.

## 1. Removing hubs

Put L = log N, b = 2+p and R = ceil(L^(101/100)). Thus L times any fixed polynomial in b is o(R), and R^(15/2) < L^8 eventually. Write poly(b) for a fixed polynomial bound whose exponent can vary between occurrences. Set

    E = N (log L) / √L + y + z.

Quantities bounded by E poly(b) are o(N / b^c) for every fixed c. Indeed when y or z may be nonzero, b is bounded. All comparisons are for sufficiently large N.

Let G₀ be the chosen induced graph before edge deletions and S₀ its external neighbours, empty in the whole-graph case. Write G for G₀ after the deletions. Use only surviving edges, including when restoring edges to hubs. By the short-cycle consequence of Liu–Montgomery above, G has degree sum O(N). Order its vertices by nonincreasing degree in G. Starting at ceil(N exp(−√L)), multiply successively by R^500, keeping terms at most N exp(−√L/2). There are Ω(√L/log L) disjoint rank intervals (t,t R^500]. One has total degree O(E). Delete the first t vertices S₁ of G, and call S = S₀ ∪ S₁ the hubs, with |S| ≤ 2t. Then

* Δ, the largest degree in G outside S₁, is O(N^(7/8)).
* **Any** set of at most t R^500 vertices in G outside S₁ has total degree in G O(E), by the choice of rank interval.

Apply the pruning lemma of [Routing §1](Routing.md) to G₀ after both the edge deletions and the removal of S₁. The remaining graph U is induced in G and has parameter 4p, with |V(G) ∖ U| ≤ 3p(t+z). Put Z = V(G) ∖ U. Mark as defective the low-degree vertices in U, all vertices of U incident to a deleted edge (including deletions toward S₀), and all vertices with a surviving neighbour in Z ∖ S₁. At most y + 2z + 3p(t+z)/(4p) vertices are marked, since the surviving external neighbourhood of the pruning discards outside S₁ is bounded by their total size divided by 4p. This is O(E). Surviving edges to S do not count as defects.

Let H be the central block of U as in Routing §1. It has parameter k = 8p and order n ≥ |U|/(1+4p). At each vertex of H the total number of vertices attached outside H in U is at most 4p. Each such component has just that attachment vertex in H.

## 2. The core and the frequency gap

A side in H is a nonempty set of at most n/4 vertices with exactly two external neighbours. It has size at most 2k. Intersecting sides have union a side by submodularity of external neighbourhood size (closed neighbourhood size minus cardinality) and 2-connectivity applied to their intersection. Disjoint adjacent sides also have union a side since each contributes at most one neighbour outside the union. All relevant unions have size at most 4k. Thus maximal sides are disjoint and nonadjacent.

Keep the remaining vertices as poles. Replace each maximal side by an edge between its poles, retaining just one edge if already present. Two different maximal sides cannot have the same pair of poles, by taking their union. Every component of a side sees both poles. Write K for the simple core, M for its edge count. An edge e = xy has a piece consisting of its poles, its side if present, and all edges there including xy if present in H. A traversal is a simple x–y path in the piece. Its length is offered by e and belongs to [1,2k+1].

There must be at least four poles, since at most three poles would allow at most three sides. K is 3-connected. A separation after deleting at most two poles would separate surviving poles in H as well, by shortcutting excursions. A component containing a pole could then be chosen of size at most n/2 with at most two neighbours. It would be a side by expansion and 2-connectivity, impossible. Also the maximum degree in K is at most Δ by using different incident edges in H.

A maximal matching of K has size at least n/(8k). After deleting its endpoints in H each component has at most one pole and size at most 1+2kΔ < n/4. If fewer than n/4 endpoints were removed, group components to reach between n/4 and n/2 and apply expansion. In particular M ≥ n/(8k). Each choice of one traversal per edge gives a subdivision J with order at least n/(4k) and parameter

    h = (k+1)(2k+2)+1.

Indeed, for a set X in J through half order with boundary of size r, delete that boundary in H, deleting the whole piece including poles for each interior boundary point. This costs at most (2k+2)r vertices. No surviving H path can join surviving X to surviving vertices of J outside X and its boundary. An excursion in a surviving piece between remaining traversal vertices can be replaced by a traversal segment, including when poles were removed. In H assign the remaining components to two sides respecting this separation. The smaller side has size at most k(2k+2)r. Since the opposite original set in J had at least |X|−r vertices, the stated parameter follows.

For each w count the distinct edges offering w. Use thresholds

    Q = R^100,   Tᵢ = ceil(N^(94/100)) Q^i,
    0 ≤ i ≤ s = ceil(log₂(2k+1))+1.

The largest is N^(.94+o(1)). At every threshold some length qualifies by pigeonhole. The gcds of qualifying lengths divide their successors and are at most 2k+1. Thus adjacent thresholds T,TQ have the same gcd g. Let Λ be the set qualifying at TQ. Fewer than f = RT edges offer any length not divisible by g. Call these exceptional. For each w in Λ prescribe w on TR^14 different nonexceptional edges, using no edge twice. This is possible greedily by the gap. Complete J with arbitrary traversals elsewhere. The selected traversals are called threads.

[Routing §§2–6](Routing.md) proves that a dyadic g, including 1, yields a power cycle. Hence write

    g = m u,   m a power of two,   u odd ≥ 3.

Use the surviving 2-connected subdivision B of Routing §2. All its threads lie on nonexceptional edges. At most f poly(b) core edges are absent. In the balanced case there are pole colours χ in {0,1} such that on every surviving edge, **every** offered length divided by g has parity the difference of the endpoint colours. In the other case a parity change is available and we take all colours zero as bookkeeping.

## 3. A balanced edge partition of the core

Partition U into vertex bags (poles with their attachments) and edge bags (interiors of pieces with all their attachments). Connections between bags use the incident poles, including direct edges between poles. We need the following estimate.

> If all but E poly(b) edge bags have size at least l, where l is a positive integer bounded by poly(b), then
>
>     500 l ≤ 191 p.                                                (1)

Temporarily set aside poles of core degree greater than a = floor(N^(1/10)). There are O(N/a) such poles since K has at most O(N) edges, each represented by a different edge in H. In each remaining component of size at least a partition a spanning tree into connected groups of size at most 1+a², with at most one group smaller than a. Root the tree and repeatedly detach a deepest remaining subtree of size at least a. Each child subtree then has fewer than a vertices. Use any final remainder as the last group. In smaller components use one group each.

Give each group an independent colour, blue with probability q and otherwise red. Colour an edge red if either remaining endpoint is red and blue otherwise, except that edges with both endpoints set aside use independent fair coins. Choose q in [1/2,1/√2] so that the expected number of blue edges is M/2. This exists by continuity since each edge probability is q, q² or 1/2. If rM edges run between distinct groups, then

    r ≤ (q−1/2)/(q(1−q)),

since the expected blue fraction is at most q − r q(1−q).

Let Y count remaining poles incident to both edge colours. A pole with c neighbours in other groups is mixed with probability at most q(1−q^c). Indeed it must be blue and have at least one red neighbour among at most c other groups. The small components contribute nothing. Let V₁ count vertices in the remaining components of size at least a. These components have at most 2V₁/a groups and hence at least V₁−2V₁/a edges internal to groups. Thus V₁ ≤ (1−r)M+O(N/a), and over these vertices Σc = 2rM.

Here are the numerical details giving E[Y] ≤ 191M/1000 + O(N/a).

* For q ≤ 309/500, use the line through c = 1 and 2, an upper bound on q(1−q^c) for integer c ≥ 0 by concavity. It is q(1−q)² + c q²(1−q). After summation the coefficient of M is at most

      (1−r)q(1−q)² + 2r q²(1−q) ≤ q³+q²−3q/2+1/2,

  using the bound on r since its coefficient is nonnegative. The polynomial increases from q = 1/2 through 309/500 and at the latter point equals 23869129/125000000 < 191/1000.

* For q ≥ 309/500, use q(1−q^c) ≤ 191(c+2)/2000. For c = 2 the quotient by c+2 is decreasing here, with value 47746371/500000000 at the left endpoint. For c = 1,3,4,5 maximize over [0,1] by differentiation. The maximum before division is c/(c+1)^(1+1/c), giving the bound in each case. For c ≥ 6 use q ≤ 1/√2, and c = 0 is immediate. Now Σ(c+2) ≤ 2M+O(N/a).

The number of blue edges is within N^(9/10) of M/2 with probability 1−O(N^(−1/2)). Indeed a group colour affects at most (1+a²)a edges and a separate coin affects one. The sum of the actual bounds is O(N) since each edge is counted at most twice. The sum of their squares is O(N^(13/10)), which bounds the variance by exposing independent inputs in succession. Apply Chebyshev. Conditioning on this balance event increases the upper bound on the mean of Y by at most O(N^(1/2)), so some balanced outcome has Y ≤ 191M/1000 + O(N/a).

For each colour take all its edge bags and the vertex bags of remaining poles with all incident edges of that colour. These sets are disjoint. In G its boundary is contained in Z, the set-aside poles and the mixed poles counted by Y. In G₀ at most z more boundary vertices are possible. This also holds for a direct pole edge with an empty edge bag. Use the set of order at most N/2. Its order is at least l(M/2−N^(9/10)−E poly(b)), giving by expansion in G₀

    l M/2 ≤ p · 191M/1000 + o(M).

Since l and p are integers this proves (1) for large N.

Apply (1) with l = g−1 using the nonexceptional edges. Then 1500 max(m−3,0) ≤ 191p since g ≥ 3m. For p ≤ 120 one has g < 48 and m ≤ 8.

## 4. Which pieces can be used?

Decorate each surviving piece by adjoining its edge bag, all edges from this bag to S and their hub endpoints. Use no hub-to-pole or hub-to-hub edges. Poles are nonadjacent since g > 1. Exclude edges with a defective vertex anywhere in the edge bag. There are O(E) such edges. Internal vertices of the other decorated pieces have full ambient degree at least three.

An access from hub a to pole x avoids the opposite pole and all other hubs. Its record consists of a, the pole colour, the selected thread length and the access length. All lengths are at most R since no other hubs may be used. By [Routing §3](Routing.md) we may exclude a further E poly(b) edges so every remaining access record admits a fresh region for **any** earlier reservations of size at most R^165. These regions can use different edges from the one giving the record. The key count is that we take the union of one failed reservation set per failed record and prune only once.

### Removing power paths

We need the following packing fact. For a fixed power length j ≥ 2 consider paths between distinct hubs with no other hub inside, each supported in a piece or two pieces at a common pole. Choose a maximal family with pairwise disjoint sets of supporting poles, counting both ends of every used edge. The paths are internally disjoint. Two with the same unordered hub pair would give a 2j-cycle. The resulting simple graph on S has no power cycle of length at most 2(log(N+2))^8, since it would lift to a power cycle of j times that length. For Claim 1 each such path has fewer than 10^7 edges. Indeed k ≤ 960 and each bag has at most 2k(1+4p) vertices. Thus the lift has length below C L^8. In Claim 2 there is no length restriction on a forbidden cycle. As |S| ≤ 2t < N, Liu–Montgomery gives family size O(t).

Apply this first to all single-piece paths of power length. Every offending edge meets the poles of a chosen family by maximality. There are at most R lengths to consider, so the union has O(tR) poles and total degree O(E) by §1. Exclude all offending edges. Now identifying their hubs to one vertex **in each remaining piece** preserves all internal degrees (two hub neighbours would give a two-edge path). It creates no power cycle within a piece, since a new one would open into an excluded path. Each identified piece has order below R. A cycle already using just one original hub was impossible.

Partition all incidences at each pole of K arbitrarily into groups of size 3, 4 or 5, possible since its degree is at least three. Call these stars and their incidences slots. Discard stars meeting any excluded or absent edge. In any remaining star a pair of accesses in different slots with a power sum at most m is impossible for the same hub. For distinct hubs apply the packing fact to such pairs. Every offending star has some slot whose edge meets the chosen poles, since the support of the offending pair meets them. As each edge occurs in just two stars, only O(E) further stars are discarded. Each retained star now forbids these sums even after forgetting hub identity.

## 5. Transferring a residue

Here is the routing consequence used below. Take two available access records, allowing the same one twice, with lengths A₁,A₂ and colours c₁,c₂. Suppose a power D ≥ 2m of size at most R^4 satisfies

    D ≡ A₁ + A₂                      (mod g),
    D ≡ A₁ + A₂ + g(c₁+c₂)           (mod 2g) in the balanced case.

Then the surviving graph with hubs restored has a power cycle of length below L^8. Indeed if the two hubs are the same, request one path returning to that hub with target residue D. If they differ, request two internally disjoint paths between them, each using the two given records, and target their sum with residue 2D. In either case the target residue is a power divisible by 2m. The order of two modulo u is at most u = O(b). Increase the exponent in steps of this order until the first power P at least R^7. Then P < R^(15/2) since 2^u < √R eventually. This preserves the residue modulo 2g. The construction is given in Routing §7. In particular it only needs **one** parity change even for the two-path case.

All the final routed cycles have length below L^8. The auxiliary applications of Liu–Montgomery allow the factor C in Claim 1. In particular the dyadic construction in Routing §6 has length 8(2g)P with P < 2R^7, less than R^(15/2) eventually. For Claim 1, [Fragments](Fragments.md) now shows that the surviving pieces would force (1) to fail. The rest of this file proves Claim 2 independently of the fragment search.

## 6. Constructing a smaller witness

Use the pieces and stars of §4. Label each edge end by its pole colour and the set of access lengths in [2,m−2] there, with an empty range if m < 4. There are at most d labels as in Claim 2. No other access can be part of a two-slot sum at most m since access lengths are at least two. A retained star has one common pole colour and no two different slots admit lengths summing to a power at most m.

Form positive count vectors of labels for the retained stars and negative count vectors for **all** nonexcluded surviving edges, including those with discarded endpoint groups. The total imbalance in ℓ₁ norm is E poly(b) at most. Every excluded edge spoils at most two stars with at most five slots each, and every further discarded star loses at most five slots. The total record count is at least M/2. Also

    d ≤ 2 (log L)^(1337/1500),    6^(d+1) = L^o(1).

Consequently the empirical mean has ℓ₁ norm below 1/6^(d+1).

For clarity, the following integer balancing step allows repetitions. Minimize the ℓ₁ norm of a convex combination of record columns by adding positive and negative unit slack columns with unit cost to make the weighted sum zero. Give the record columns cost zero and append one row with a one on records and zero on slacks, with right side one. All variables are nonnegative. Slacks and one record give full row rank. A basic optimum has common denominator at most 6^(d+1) by Cramer's rule and Hadamard's inequality since the augmented column norms are at most six. The empirical bound forces objective zero. Clearing denominators gives exact balance using at most 6^(d+1) records. Both signs occur.

Take one vertex per positive record and one copy of a representing decorated piece per negative record. Match ends to slots of equal labels. To separate the two ends even if assigned to one vertex, take two layers of star vertices. For every assigned edge from x to y put fresh pieces from x in layer 0 to y in layer 1 and from x in layer 1 to y in layer 0. Take three copies of this construction and identify **all** hub vertices in all pieces and copies to one vertex v, omitting it if none occur.

The resulting graph is simple. Interiors are private and there are no direct pole-to-pole, hub-to-pole or hub-to-hub edges in the pieces. Each interior vertex retains degree at least three by §4. Each star has at least three slots with distinct interior neighbours. If v occurs, tripling gives it degree at least three. Counting the edge bags, stars and v gives the bound in Claim 2.

If a power cycle avoids v, it either lies in one piece or consists of whole traversals divisible in length by u. Neither is possible. If it uses v, it cannot lie in one piece by §4, so it visits a star. Take its first and last accesses, starting and ending at v. These are actual access records of the selected pieces. Between them are whole traversals, possibly none. A cycle of length at most m cannot use a traversal since g > m, and at a single star it would violate the exclusion of two-slot sums. Thus its power length D is at least 2m. Its order bound gives D ≤ R^4. The whole traversals have lengths divisible by g, and in the balanced case the colours telescope since they agree at every star. This gives both congruences of §5. Transferring the route contradicts the assumption on the ambient graph. The constructed graph is therefore a counterexample as claimed.

## 7. Why the packing uses edges

One cannot in general get even two vertex-disjoint power cycles under the first claim's hypotheses. Take a 4-regular bipartite Ramanujan graph on n vertices from [Marcus, Spielman and Srivastava, Theorem 5.5](https://arxiv.org/abs/1304.4132v2). Replace each edge by a path of length three and join one new vertex v to every internal subdivision vertex. The minimum degree is three. Every cycle avoiding v has length divisible by three, whereas at each original vertex its four nearest subdivision neighbours can be paired to give two edge-disjoint 4-cycles through v. This gives 2n edge-disjoint 4-cycles altogether.

To check expansion, group each original vertex with its four nearest subdivision neighbours. Each group is connected, with four edges to other groups. Let X be nonempty of size at most (5n+1)/2 and put t = |∂X| ≥ 1. There are at most t partially occupied groups, since each contributes a distinct boundary vertex. The f full groups satisfy f ≤ n/2. In the original graph their edge boundary has size at least

    (4−2√3)f(1−f/n) ≥ f/4,

by applying the Laplacian bound to their indicator minus its mean. At most 4t of these edges lead to partial groups. Those leading to empty groups give distinct vertices of ∂X since the intergroup edges form a matching. Thus f ≤ 20t, and |X| ≤ 5f + 4t + 1 ≤ 105t. In particular the graphs have parameter 120 at arbitrarily large orders.

## Sources, checks and open questions

The chain method builds on [Ma, Sections 2.2–2.3](https://arxiv.org/abs/2612.42014). Earlier versions of individual arguments appear in the Digital-ZEL notes [#114](https://github.com/Digital-ZEL/open-math-agents/pull/114), [#128](https://github.com/Digital-ZEL/open-math-agents/pull/128), [#129](https://github.com/Digital-ZEL/open-math-agents/pull/129), [#130](https://github.com/Digital-ZEL/open-math-agents/pull/130), [#136](https://github.com/Digital-ZEL/open-math-agents/pull/136), [#138](https://github.com/Digital-ZEL/open-math-agents/pull/138), [#139](https://github.com/Digital-ZEL/open-math-agents/pull/139), [#141](https://github.com/Digital-ZEL/open-math-agents/pull/141), [#143](https://github.com/Digital-ZEL/open-math-agents/pull/143) and [#145](https://github.com/Digital-ZEL/open-math-agents/pull/145). Here we combine the degree interval, simultaneous witnesses of failed access, identification and doubled routing. For finite checks see [Reproduction](Checks.md).

The thresholds are asymptotic. We do not give a practical lower cutoff on N. A small counterexample produced by the reduction need not satisfy the original expansion condition. Much weaker expansion and the general conjecture remain open.
