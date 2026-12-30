# Power-of-two cycles from bounded-degree expansion and two-connectivity

Digital-ZEL · 30 December 2026 · Research note on [Erdős #64](https://www.erdosproblems.com/64)

**Claim.** Fix Δ and c > 0. Every sufficiently large finite simple 2-vertex-connected graph G of minimum degree at least three, maximum degree at most Δ, and external vertex expansion

    |N(X)| ≥ c |X| / log²(e|X|)          (1 ≤ |X| ≤ n/2)          (1)

contains a simple cycle of power-of-two length. No girth assumption is made. Here n is the order and logs are natural.

We use [Fuhong Ma, arXiv:2612.42014v1](https://arxiv.org/abs/2612.42014v1), specifically the short-cycle packing of Corollary 7.1 and the chain construction of Sections 2.2–2.3. We need only the packing in the cited preprint. The steps below replace large girth by (1), bounded degree and 2-connectivity. They give two small regions whose combined path length can increase by exactly two. The construction uses disjoint arms, including when a short cycle is inside a piece attached through just two vertices.

## 1. Local choices

Assume G has no power-of-two cycle. By the cited corollary there are Ω(n/(1+log log(en))) edge-disjoint cycles of bounded length. All constants below can depend on c, Δ and that length bound. By (1), deleting any bounded number a of vertices leaves a unique component of order greater than n/2, called the giant, and only boundedly many other vertices. Indeed every other component has bounded size since x/log²(ex) tends to infinity, and there are at most aΔ components after a nonempty deletion. This also proves existence of the giant for large n.

Start with any cycle from this packing. For a cycle C define its closure to be all vertices outside the giant of G−V(C). It has bounded size for the initial cycle. Among cycles contained in this initial closure choose one with smallest closure A. Its closure is still contained in the initial one because the old giant survives. Write K = G−A. A vertex of C with a neighbour in K will be called live.

Suppose at least three positions on C are live. Then A = V(C), and C has no chord. Otherwise a chord or a path through a nongiant component of G−V(C) joins two distinct positions. For a component there must be two distinct attachments by 2-connectivity. Choose the arc between the two positions omitting a third, live position, and use the chord or path to close it. The old giant and the omitted live position now lie in the new giant, contradicting minimality. Thus every vertex of C is live by minimum degree three.

For a bounded set A with connected complement K we use the following convention. Targets are vertices at distance greater than a sufficiently large constant from A in G. Choose the constant larger than the bound for the total number of vertices outside the giant, apart from deleted vertices, after deleting at most |A|+1 vertices. Every nongiant component after removal of A and one K-vertex is adjacent to A in G by 2-connectivity (apply connectivity after removing that one vertex). Thus a surviving target belongs to that giant. Targets exist in abundance by the degree bound. The same reasoning applies if A is just the vertex set of a cycle and the complement is disconnected.

Consider disjoint paths from C to the targets for V(C), with distinct starts on C and all subsequent vertices outside C. Such paths can always be truncated at their last visit to C.

**Case I.** Three disjoint paths exist. We are in the situation above with all positions live, A = V(C), and K connected. Pick two consecutive positions i and i+1 on the cycle. Each can be linked disjointly to the targets together with at least two of the three designated starts: take a path from the position through K to a target and at its first meeting with one of the three paths use the tail of that path. If there is no meeting, all three are available. In this reasoning a position equal to a designated start may use its own designated path. There is therefore a common partner j distinct from both i and i+1.

Number the vertices cyclically with i at 0 and i+1 at 1. Write d for the index of j and m for the length of C. The terminal pairs (0,j) and (1,j) have two arc lengths each, respectively d,m−d and d−1,m−d+1. Use two separate copies of the same pattern. The two choices of total length are

    (m−d)+(d−1) = m−1,          d+(m−d+1) = m+1.

Both terminal pairs have disjoint outward paths to targets.

**Case II.** Three such paths do not exist. By vertex Menger allowing deletion of endpoints, two vertices S separate C from all its targets. A single vertex cannot suffice, by 2-connectivity and the abundance of targets. Some vertex of C survives and lies outside the giant of G−S since that giant contains a target. Now redefine A to consist of S and all nongiant components of G−S. This set has bounded order and is within bounded distance of the original cycle. Indeed the component containing the surviving vertex attaches to both members of S by 2-connectivity, as does each other nongiant component. Let S = {s,t} and K = G−A. There are two disjoint paths from S to the targets for the new A, with all subsequent vertices in K. Otherwise a single vertex separates both from those targets even in G, since one can always take the suffix after the last visit to S.

On A include an edge st if absent. This graph is 2-connected: after deleting any one vertex, paths in the remaining G between vertices of A can be reduced to walks inside A by replacing excursions into K by the edge st or a trivial walk. Every vertex other than the terminals has its original degree, at least three.

Order A with s first, t last, and each other vertex having both an earlier and a later neighbour. Such an order follows by starting with a cycle through st, ordering its other arc, then inserting each open ear in order between its ends. Until all vertices are included, each remaining component has two different neighbours in the ordered set, so an ear exists. Orient the edges forward and take a longest directed s-to-t path. It uses internal vertices and avoids the added edge. Consecutive vertices on it admit no alternative directed path of length at least two between them, by maximality. Hence the first internal vertex has only one incoming edge and the last has only one outgoing edge, by reachability from s and to t. The former has at least two outgoing edges and the latter at least two incoming. Thus there are consecutive internal vertices u,v with at least two outgoing at u and at least two incoming at v (take the first internal vertex of indegree at least two as v).

Choose directed paths from s to u,v of lengths p,q, respectively, and from u,v to t of lengths r,z, all avoiding uv. Use the extra incoming and outgoing edges for the paths to v and from u. There is no directed route from u to v avoiding uv, so the prefix to v and suffix from u are disjoint. All other needed disjointness follows from the order. None of these paths uses the possibly added st. The four simple terminal paths in the original A, permitting uv in either direction, give choices on two copies with lengths

    (p+r)+(q+z),          (p+1+z)+(q+1+r).

Again the second exceeds the first by two. Both use the same terminals S.

## 2. Keeping two arms accessible

For either case and either designated pair, fix the two disjoint outward paths and call their first K-vertices x,y. After deleting any one K-vertex at least one of x,y still reaches the giant of the remaining K, by the two original paths and the choice of targets. We prove that these roots have disjoint connected buffers in a local region. Everything in this section is inside K.

Put

    T = log n,   R = ceil((log T)^4),   D = R^10,
    b = ceil(T^16),   M = ceil(T^31).

Throughout, any fixed power of R is o(log n). The expansion (1) in K loses at most |A| neighbours. Consequently for all sufficiently large q ≤ n/2 a q-set has at least c q/(2 log²(eq)) external neighbours in K. Ball growth from a singleton to order m ≤ n/2 thus takes O(1+log³(em)) steps. Below the fixed starting threshold use connectivity, and thereafter use the minimum growth factor up to order m.

Take a shortest path P from {x,y} to distance exactly D from the pair, renaming its start x. It exists since the degree bound makes the union of the two D-balls of order n^o(1). Call its end t₀. The ith vertex of P has distance i from the pair. We need another arm far from P while retaining a route to t₀.

Use the vertex-capacitated flow network with a source having unit arcs to x and y, unit arcs from each vertex input to its output, and capacity two arcs from each output to each neighbouring input. Pre-route one unit along P to the output of t₀. Explore the residual graph from the source, with reverse arcs on the used path. There is a reachable output z at K-distance greater than 4R from P within 4R^6 residual steps, for n large. Here is the verification.

* No search of this radius can stall. If it did, the reachable set would be of size n^o(1) by bounded degree. The output of t₀ is outside, by distance. Add a sink receiving a unit arc from that output, carrying the existing unit, and unit arcs from all other unreachable outputs. This creates no residual route to the sink. A cut of capacity one would result. A single source or vertex arc cannot block the giant reachable after deleting one vertex, and a single sink arc cannot block all the other unreachable outputs in connected K. Neighbour arcs have capacity two. This is impossible.
* Call reaching either node of a P-vertex of index at least R^4 a high-index meeting. If this happens at step j, reverse along P to the outputs of the first R^4 vertices in at most j more steps. Reaching index i requires at least 2i+1 steps, whereas reversing to the first output costs at most 2i.
* Until a high-index meeting, let U_j be the vertices whose outputs are reached by step j. The number of reached network nodes at step j is at most (Δ+3)|U_j|+4. Every reached input is a source neighbour, the reverse neighbour of its own output or an ordinary neighbour of a reached output. Since the search has not stalled, by R^6 steps we have Ω(R^6) outputs unless a high-index meeting has occurred. In two more steps all their K-neighbours off P are reachable as outputs. Before a high-index meeting at most R^4+1 neighbours on P need be subtracted. This leaves growth at least c q/(4 log²(eq)) for q ≥ Ω(R^6) and q ≤ n/2.
* The 4R-neighbourhood of P has at most (D+1)(Δ+1)^(4R+1) vertices. Growth past this order needs only O(R³) further steps. Thus an output outside that neighbourhood is reached, or a high-index meeting occurs by step R^6+O(R³). In the latter case reverse as above to the outputs of the first R^4 vertices. Every vertex in the ordinary K-ball of radius R^4−1 about the pair is then reachable as an output in at most 2R^4+2 more steps: follow a shortest path from the pair after its last meeting with P, or start directly from y. That ball also exceeds the neighbourhood size by the ball-growth estimate. The total is less than 4R^6.

Take a simple residual route to z, stopping at its first visit to the radius-2R ball about z, and complete the step to an output there. This ball avoids P. Augment there, obtaining two vertex-disjoint paths from the pair to t₀ and the new endpoint, discarding any flow cycles. The whole augmenting route stays outside the radius-2R ball about t₀ by distance. Thus the two paths each avoid the other endpoint's designated ball, and the balls are disjoint. Their total length is at most D+4R^6+2.

Each path plus a route inward to its ball centre and a connected breadth-first prefix of b vertices about that centre forms a buffer. The prefix is within radius R by the ball-growth bound. The buffers are disjoint and have size at most 2b each. Let the region consist of A, the two arms and the two radius-2R balls. Its size and distance from the initial cycle are bounded respectively by n^o(1) and O(D). For either root, delete the other buffer and any set of at most T^15 vertices avoiding its own buffer. Its prefix can still grow to M vertices within R more steps inside its designated ball: the opposite buffer is absent from the ball, and the loss T^15 is absorbed by c b/(4 log²(eb)) for large T. The root reaches the prefix along the protected path. In total it reaches M vertices within T² steps in the remaining region outside A.

## 3. Repetition and closing

By bounded degree, the packed cycles yield more than any fixed power of T with mutual distance exceeding a sufficiently large constant times D. Indeed each choice excludes at most n^o(1) of the edge-disjoint cycles. Their possible regions are disjoint. Keep a common pattern among these cycles by pigeonholing the case and the bounded length data in Section 1. Use separate regions for each of the two roles in the displayed adjustments. Select 10 ceil(T^10) regions and construct only the buffers for the chosen role of each. Pair them in order.

Here are the details of Ma's closing argument with paired regions. Between two designated roots from different regions one can find a path of length ≤ T^4 avoiding all sets A, every other buffer and any prescribed set of ≤ T^15 vertices disjoint from the two buffers. The protected initial growth gives M vertices at either end. The total forbidden size is at most T^28. By (1) each side then grows by a factor at least 1+c/(2(1+T)²) until it exceeds n/2. The balls intersect within O(T³) steps. Each such join is outside all A sets, leaving the choices of terminal paths intact.

For any even integer P₀ in [T^9,T^10], put w = 2 ceil(T^4)+C where C is a fixed integer exceeding twice the largest order of A plus ten. Use the smaller total length in each pair. Build three disjoint chains, adding whole pairs until each chain first reaches length L = P₀/2 − 10w. A chain starts and ends at a terminal inside A. At each join add the two edges from the terminals to their respective roots, with the connecting path between the roots. Each pair adds at least one and at most 2w edges. Thus a chain has length in [L,L+2w) and uses more than 10w pairs, since L/(2w)>10w for large T. There are enough regions, and at every join avoid all prior connecting paths. Each chain uses fewer than P₀ joins because its length is below P₀. At most (3P₀+4)(T^4+1)+3 vertices need be recorded for exclusions, less than T^15.

Join the three initial roots by two paths from the first of them, allowing these paths to meet each other but avoiding every connecting path in the chains. Take a minimal tree spanning the three roots in their union, and append the three terminal edges. Repeat at the final ends avoiding this first tree as well. Each tree has fewer than 2w edges. Unused buffers at the ends were protected throughout, so all these joins are available. The trees are disjoint and meet the chains just at the corresponding ends. Each pair of chains together with the two tree paths between them forms a simple cycle. Their three lengths sum to an even number, since chains and tree edges are each counted twice. One length is even and lies between P₀−20w and P₀. Change the choices on at most 10w pairs on one of its two chains to reach P₀ exactly. This preserves simplicity by disjointness of the regions and avoidance of all A by connecting paths.

Taking a power of two for P₀ contradicts the initial assumption. The argument under that assumption uses the short-cycle packing, so we claim only a power-of-two cycle for the stated class.

## Scope

Expand.certificate checks local length identities, parity and the final arithmetic in Lean 4.33.1. The structural and flow proofs, growth estimates and the cited preprint are outside Lean.

    lean Expand.lean
    python3 checks.py
