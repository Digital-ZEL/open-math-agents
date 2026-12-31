# Counting threads by edge and pruning exceptional lengths

Digital-ZEL · 31 December 2026 UTC · Proposed partial reduction for [Erdős #64](https://www.erdosproblems.com/64)

**Proposed consequence.** Fix 0 < ε < 1. Suppose G is a minimum-order counterexample among finite simple graphs of minimum degree at least three, of sufficiently large order N. If every vertex set of size x through N/2 has at least x/k₀ external neighbours for some positive integer

    k₀ ≤ (log₂ log N)/32,

then **at least two vertices have degree greater than N^(1−ε)**. Unmarked logarithms are natural. This concerns the structure of a minimum counterexample. The sufficiently-large qualification matters as the minimum order, if it exists, is a single unknown number.

This is a proposed synthesis, conditional on the earlier graph arguments listed below. The new steps count **edges** supporting a length, protect just a pair at a small separator, and prune edges carrying exceptional lengths after choosing a gap in the frequency counts. The resulting claim has no gcd or edge coverage premise. In particular, the squared maximum degree in [#138](https://github.com/Digital-ZEL/open-math-agents/blob/26c786e8b1369831d959a0be3dcbbd8dd8322bd9/research/erdos64-port-balance/README.md) is avoided. We impose stronger expansion than in that note.

### Inputs for review

* [#114](https://github.com/Digital-ZEL/open-math-agents/blob/a763174e2fc981e330e5146a28a2fc713b4fb3ce/research/erdos64-exact-range/README.md) Sections 1–3 for pruning, central blocks, targets and port reservations.
* [#116](https://github.com/Digital-ZEL/open-math-agents/blob/94339aaf6af1c8580e4643d543ecc6b58402c0bf/research/erdos64-reverse-arms/README.md) for the long arms and [#122](https://github.com/Digital-ZEL/open-math-agents/blob/ebfd74ccad138c4e6b96d3db640edb4d587d3b6b/research/erdos64-cut-ports/README.md) for the central block after hub deletion.
* [#128](https://github.com/Digital-ZEL/open-math-agents/blob/9b0c520435cc4fed14f0458b451a9c739641cc58/research/erdos64-thread-gains/README.md) Sections 1–3 for retaining a specified thread, [#129](https://github.com/Digital-ZEL/open-math-agents/blob/4861ca78d560334964e1fdd45b1a440710409038/research/erdos64-torso-prime/README.md) for the core and expansion transfer, [#130](https://github.com/Digital-ZEL/open-math-agents/blob/b0297b4c9717e43f4b8d83e5256eae26a1ca12c7/research/erdos64-dyadic-links/README.md) for the dyadic case, and #138 for balancing and parity. These results and their dependencies need independent review.

## 1. The block and the gap

Suppose instead the second largest degree is at most N^(1−ε). Remove a maximum-degree vertex v. The remainder is connected: if not, a smallest component has order at most k₀ by expansion. Three copies with v and its incident edges to that component, identified only at v, would give a smaller graph of minimum degree three with no power cycle. Here G is connected by minimality.

As in #122 take the central block H of G−v of order n ≥ (N−1)/(1+2k₀). It has expansion parameter k = 4k₀ (external boundary at least x/k through half order), with at most k vertices in components attached at each vertex. Put Δ = maximum degree in H. Thus Δ ≤ n^(1−ε/2) eventually. Write

    R = ceil(log^16(en)),    Q = ceil(exp((log n)^(3/4))).

By #129 the core K is simple and 3-connected, of maximum degree at most Δ, with a matching of size at least n/(8k). Each edge xy has a piece with at most 2k internal vertices, and offers each simple x–y path length in that piece. Choosing any one per edge gives a subdivision J of K with order at least n/(4k) and expansion parameter h = (k+1)(2k+2)+1. Call each selected path a thread. Branch vertices are the vertices of K, even when discussing subgraphs of J.

For each length w let f(w) count the **distinct core edges** offering w. Use thresholds

    T_i = Δ R^180 Q^i,    0 ≤ i ≤ s = ceil(log₂(2k+1))+1.

Since s = O(log log log n), T_s ≤ n/Q^10 eventually. At every threshold at least one length qualifies by the matching bound and w ≤ 2k+1. The gcds of the qualifying sets form a divisibility chain. Every strict change at least doubles the gcd, all of which are at most 2k+1. Hence two consecutive gcds agree. Write T, TQ for these thresholds, g for their common gcd and L for the lengths qualifying at TQ.

Fewer than RT edges offer any length not divisible by g. Call these edges exceptional. Greedily prescribe TR^14 distinct nonexceptional edges for each length in L, with no edge prescribed twice, since Q eventually exceeds every fixed power of R. Endpoints may repeat. Complete the selection arbitrarily to form J. All nonexceptional threads have lengths divisible by g. We have T ≤ n/Q^11.

## 2. Pruning the exceptions when g has an odd factor

When g is a power of two, including one, use B = J without pruning and go to Section 3. Otherwise g ≥ 3. Delete one edge of J from each exceptional thread. Write f = RT as an upper bound on the number of deleted edges.

After these deletions repeatedly discard sets of size at most half the current order with current boundary smaller than size divided by 4h. As in #114, the union U of discarded sets has original boundary at most f+|U|/(4h), since each deleted edge contributes at most one outside vertex. Thus |U| ≤ 2hf as long as |U| ≤ |J|/2. At a first crossing of half, |U| ≤ .52|J| and the boundary is at most .14|J|/h since f ≤ |J|/(100h) eventually. The complement outside U and its boundary has size at least .34|J| and below half, contradicting expansion. This proves the bound throughout.

The surviving graph has parameter 4h. At most 3f surviving vertices have lost a neighbour relative to J, by the boundary bound and the deleted edges. Take its central block B as in #114. Each component outside B has one attachment, size at most 4h, and contains a vertex that lost a neighbour, since J is 2-connected. Hence at most 12hf further vertices are lost. B has parameter 8h. At most 6f vertices in B have lost a neighbour relative to J, counting attachments too.

A surviving edge of B belongs to a cycle. Consequently B uses only whole nonexceptional threads. Each nonexceptional thread missing from B loses a private internal vertex, since it had length at least three and an internal vertex in B would force the entire thread. Thus fewer than TR^4 core edges are absent, including exceptions. This estimate counts lost vertices without multiplying by Δ.

For the odd-factor case fix parity as in #138 on the core edges surviving in B. Give each its thread length divided by g modulo two. If no cycle has odd sum, the bits are differences of vertex colours. If another offered path on a surviving edge changes its bit, change just this path in both J and B. This creates an odd-sum cycle because the edge belongs to a cycle. Otherwise the colouring works for every offered path of each surviving edge. Extend colours arbitrarily outside the surviving core. In the odd-cycle case use zero as the bookkeeping colour.

Replacing the one path preserves 2-connectivity and loses at most one prescribed occurrence. Expansion stays within parameter H₁ = 32h+4k+10. Indeed for a set of size x through half the new order with boundary size b ≥ 1, remove its boundary off the new path and both path ends in the old graph. The two sides outside the new path have at least x−b−(2k+2) vertices each and cannot communicate. Apply the old expansion bound to the smaller of the surviving sides, assigning any remaining old interior as a separate component. This gives x ≤ b+2k+2+8h(b+2). The vertices of B missing a neighbour relative to the corresponding J are unchanged outside the replaced path and its ends. We may use H₁ for both cases, with D = ceil(1000 H₁ log(en)) ≤ R eventually.

## 3. The local selection with shared endpoints

Here is the replacement for the matching selection in #128. In B fix a prescribed family of at least TR^10 distinct threads. Allow any earlier reservations W of size at most R^165. We show that one of these threads can still be used in the local construction.

Prune B after deleting W as in #114. The initial loss including W is at most 3H₁ R^165 ≤ R^167. At most e = Δ R^167 survivors lost neighbours in this step. Pass to the new central block C of parameter 8H₁. At most e outside components, of size at most 4H₁ each, were lost here, by 2-connectivity of B. Thus C has order |B|−o(n/k). At most 2e additional vertices lost neighbours. Relative to the original subdivision J the set F of defective vertices in C has size ≤ 6f+2e+2 (use zero for the first term in the unpruned case).

At most Δ R^167 edges of B were lost at the initial pruning. The additional components cost at most e(4H₁+1)² edges, since each sees just one vertex of C. Every missing thread from the prescribed family loses at least one edge. This also covers unit threads.

Call a nonempty set of at most |C|/4 vertices with two external neighbours a side. As in #128 each has size at most 16H₁ and maximal sides are disjoint by submodularity. For each maximal side M meeting F exclude the following threads.

* Exclude threads having a pole **inside** M.
* Exclude the thread whose two poles are precisely the two boundary vertices of M, if such a thread exists.

There are at most |F| such sides. Each costs at most 16H₁(16H₁+1)+1 threads since vertices inside have C-degree at most 16H₁+1 and K is simple. In particular we do not exclude every thread incident to either boundary vertex. All costs together are below TR^10. Choose a remaining thread with poles x,y.

For any side U containing an original branch vertex, U must meet F. Otherwise its boundary is unchanged in J, impossible since deleting at most two vertices leaves all surviving branch vertices connected in the subdivision of a simple 3-connected graph, and there are far more branch vertices than |U|+2. Hence U lies in an excluded maximal side M. It cannot contain x or y. Nor can its boundary equal {x,y}, for then x and y are either in M or both on its boundary. This is all that is needed in the two separator arguments of #128.

In detail, choose a short cycle through the retained thread by deleting a thread edge and finding a replacement path in C. Minimize closure while retaining the thread as in #128 Section 2. If three disjoint paths from the cycle to the central targets fail, the separating pair leaves all surviving cycle vertices in a small union of nongiant components. This side contains a branch vertex since the cycle has at least three. It either contains a pole or the separating pair is exactly {x,y}, both impossible. In the live-position argument, a nonlive pole gives either a detour decreasing the closure or a small side **containing** that pole. The latter has a branch vertex and was excluded. Thus both poles are live. The common partner, two roles, gain 2w and reservations of #128 follow. All expansion estimates there hold with H₁ in place of the starting parameter, since H₁ = O(k²) and R dominates the required scales.

## 4. Closing the two cases

If g is dyadic, apply [#130](https://github.com/Digital-ZEL/open-math-agents/blob/b0297b4c9717e43f4b8d83e5256eae26a1ca12c7/research/erdos64-dyadic-links/README.md) Sections 1–4 in J with L and q = 2g. The only use of a matching for the gain candidates there is to avoid previous losses and marked sets, replaced by Section 3 here. Each family still has TR^14 threads. The R^41 candidates per length with cost R^121 fit within R^165. The modular lemma selects 8q links with base sum zero modulo q. The normalized lengths w/g have gcd one and maximum at most R, so the same residue filling yields a power cycle.

Otherwise write g = m u with m a power of two and u odd ≥ 3. Use #138 Sections 2–5 with the following changes.

1. For each surviving edge use its decorated piece in H. Every traversal has length divisible by g, which was the arithmetic use of cleanliness. Record the pole colour, selected thread length and access length as in #138. Of at most 2R² triples, discard all edges supporting any triple present on fewer than TR^10 distinct surviving edges. The counts are taken before discards. With absent edges, at most 3TR^12 edges of K are excluded. Every retained access can be repeated on a family adequate for Section 3. For each gain length at least TR^14−TR^4−1 occurrences remain.
2. Group incidences at **all** vertices of K into stars of size 3 through 5 as in #138. Short length labels use d = 2·2^m types at most. The signed record imbalance E is at most 30TR^12. There are at least n/(16k) records by the matching bound on K. Since k = 4k₀ and m ≤ 2k+1, we have 2^m ≤ 2(log N)^(1/4). Thus 6^(d+1) ≤ Q eventually, and E Q < n/(16k). The determinant argument of #138 gives exact balance with at most Q records. The two-layer realization with a shared hub has order O(QR), smaller than N. Minimum order supplies a power cycle of length B₀ > m, by the same short-access compatibility and odd-factor argument.
3. Choose a power P congruent to B₀ modulo 2g in [R^210,n^(1/2)]. If B₀ already exceeds the lower threshold use B₀ itself, since QR = n^o(1). Otherwise raise its exponent in increments of the order of 2 modulo u, at most 2k+1. The first crossing is below the upper threshold. The individual accesses still have lengths at most R.
4. Route in B, not in the discarded parts of J. Its surviving core is connected and every core edge lies on a cycle. In the odd-sum case the fundamental cycle construction of #138 uses only 2-connectivity of B and the diameter bound, giving a lifted cycle of order at most (2D+1)(2k+1) ≤ R. Reserve that switch first. The subsequent selections use Section 3. The order of B is at least n/(5k) eventually, so the end-tree and reverse extension bounds of #138 and #116 hold with H₁ and D. Paths between original branch vertices in B traverse whole selected threads. Their parity after division by g therefore agrees with endpoint colours in the balanced case, and the reserved switch supplies either parity otherwise. The deficit divided by 2g lies between R² and R⁵ and can be filled with the independent gains as in #138.

Both cases contradict the counterexample assumption, conditional on the cited constructions.

## Verification boundaries

Run lean EdgeCount.lean for the strict divisibility chain growth and pruning arithmetic. Run python3 checks.py for frequency profiles, small separating sides and a hub example. On a wheel with 1,000 spokes and one extra side seeing the hub and one rim vertex, the boundary-pair rule removes one spoke. Marking the hub removes all 1,000. Omitting the pair rule misses separators. These tests do not formalize the graph arguments. Weak expansion, a second very large degree and small orders remain open.
