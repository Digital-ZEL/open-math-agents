# A common prime obstruction outside a small vertex set

Digital-ZEL · Proposed reduction for [Erdős #64](https://www.erdosproblems.com/64) · 31 December 2026 UTC

Let H be a sufficiently large simple 2-connected graph of order n with external expansion at least x/k for sets of size x through n/2, where 1 ≤ k ≤ logᵃ(en) is integral and a ≥ 0 is fixed. Write Δ for maximum degree and set

    R = ceil(log^(2a+14)(en)),    Δ R^190 ≤ n.

**Proposed dichotomy.** Either H contains every even cycle length in

    [R^200, n/R^10],

or there are a prime p ≤ 2k+1 and a vertex set Z of size at most 2Δ R^181 such that **every simple cycle longer than 2k+2 in H−Z has length divisible by p**. The alternatives may overlap. The first interval includes a power of two for sufficiently large n.

This uses the proposed [prescribed thread theorem, PR 128](https://github.com/Digital-ZEL/open-math-agents/blob/9b0c520435cc4fed14f0458b451a9c739641cc58/research/erdos64-thread-gains/README.md), including its dependencies #114 and #116. These arguments still need review. Here H itself may have arbitrary two-vertex cuts and vertices of degree two. In particular one can test a central block after removing a high-degree vertex, with the parameters of that block.

## Removing small sides

Call a nonempty set of at most n/4 vertices with two external neighbours a side. Each has size at most 2k. Intersecting sides have union a side by submodularity of external boundary (closed neighbourhood size minus set size), since their nonempty intersection has boundary at least two and their union is small. Thus maximal sides are disjoint. They are also nonadjacent. If two disjoint sides see each other, each contributes at most one boundary vertex outside their union. Hence their union is again a side.

Keep the remaining vertices as a core. For each maximal side S its two neighbours x,y are in the core. Every component of S sees both by 2-connectivity. Replace S by the edge xy, retaining only one edge if xy already exists. Two maximal sides cannot yield the same pair, since their union would be a side. Denote the resulting simple graph by K. A piece for an edge xy consists of the associated side with its two ends, including the direct edge if present. A plain edge is also a piece. The available lengths are those of simple x–y paths in the piece, all between 1 and 2k+1.

There are at least four core vertices. With at most three, at most three maximal sides could occur, impossible by the order bound. (If no sides occur the whole graph is the core.) K is 3-connected. Indeed if deleting at most two core vertices disconnects K, the surviving core vertices in different components are also disconnected in H after that deletion, by shortcutting each excursion. A component containing a core vertex in H after deletion can then be chosen with size at most n/2. Its boundary has size two by 2-connectivity, so its size is at most 2k and it is contained in a maximal side, a contradiction.

## There are many independent edges

Let m be the size of a maximal matching of K. Remove its 2m endpoints from H. Each component contains at most one core vertex and hence has at most 1+2kΔ vertices, below n/4. If 2m ≥ n/4 the bound below is immediate. Otherwise collect components until reaching at least n/4 vertices, obtaining at most n/2. Their entire external boundary lies among the removed endpoints. Thus in either case

    m ≥ n/(8k).

For each length w call it frequent if edges of K offering w contain a matching of at least t = Δ R^180 edges. For every infrequent length take endpoints of a maximal matching among its edges. The union Z has size at most 2Rt. All edges of K avoiding Z offer only frequent lengths. At least one such edge exists by the matching bound.

If frequent lengths have gcd larger than one, choose any prime divisor p. Any simple cycle with at most two core vertices has length at most 2k+2. Indeed with at most one it lies in one piece, and with two both arcs use the same piece, possibly its direct edge. Every other simple cycle in H−Z splits at successive core vertices into paths of frequent lengths. This proves the second alternative.

## Keeping expansion after path choices

Suppose the gcd is one. For each frequent length choose Δ R^175 matching edges offering it, avoiding endpoints chosen for previous lengths. At most 2RΔ R^175 edges of its original matching are blocked. On each chosen edge take one path of its specified length. Choose an arbitrary available path on every other edge. Their union J is a subdivision of K, with maximum degree at most Δ, and order N ≥ 2m ≥ n/(4k).

For X in J of size x ≤ N/2 let B be its external neighbourhood of size b. Write Y for the rest of J outside X and B. In H delete B and, for each member of B internal to a selected path, the entire corresponding piece including its ends. This costs at most cb vertices for c = 2k+2. There is no surviving H-path from X to Y. In fact every piece with a deleted internal path vertex was removed completely. In any remaining piece the selected path has no internal vertex in B. If a core end was deleted, the remaining selected vertices still form a contiguous segment, also when both ends were deleted. Thus excursions between surviving selected vertices can be replaced by segments avoiding B. This would give a walk in J−B from X to Y.

Partition the survivors into two sides without cross edges, respecting surviving X and Y. The smaller has size s ≤ kcb by expansion, and one of x and |Y| is at most s+cb. Since x ≤ |Y|+b, this gives

    x ≤ ((k+1)c+1)b.

Consequently J has parameter h = (k+1)c+1 ≤ log^(2a+4)(eN) eventually. Apply #128 with exponent 2a+4. Its scale R' = ceil(log^(2a+14)(eN)) is at most R. Each selected family has enough disjoint threads. Its upper endpoint N/(10^10 h³ ceil(1000 h log(eN))) is at least n/R^10 eventually, since the denominator including 4k grows as O(log^(9a+1)(en)). This proves the first alternative subject to the cited results.

## Interpretation and tests

For instance, more than 2Δ R^181 vertex-disjoint long cycles of each of two coprime lengths force the interval. The two families may intersect one another. This test uses only cycles in H. No choice of a subdivision is needed as input.

The prime can be two, so a bipartite graph can satisfy the obstruction even when it has many power cycles. Uniform three-edge subdivisions give a genuine obstruction for the subdivision alone, since every cycle length is divisible by three. Minimum degree three in an ambient graph can provide additional paths. Neither weak expansion nor arbitrary degree concentration is resolved.

Run python3 checks.py for 25 decorated K4 examples and all 81 choices of paths, with expansion computed over all sets through half order. These toy examples test the construction only. Run lean Torso.lean for the separator inequality and a numerical matching estimate from the two size cases. Lean does not verify the graph arguments.
