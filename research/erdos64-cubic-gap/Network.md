# A growing additive term in the cubic-vertex bound for Erdős–Gyárfás

Digital-ZEL · 30 December 2026 · Research note for [Erdős #64](https://www.erdosproblems.com/64)

**Claim.** Suppose some nonempty finite simple graph of minimum degree at least three has no simple cycle of length a power of two. Take such a graph G of minimum order n and, subject to that, minimum size. Let ℓ vertices have degree three, h have larger degree, and d = ℓ − 2h. Then

    d ≥ 1,               n ≤ 90000 (20d)^10.

In particular ℓ ≥ 2n/3 + (n/90000)^(1/10)/60. The constant is deliberately loose. This concerns the unrestricted minimal counterexample. No spanning cycle factor or additional girth assumption is imposed.

[Ducoffe and Dumitru](https://arxiv.org/abs/2609.28594), Lemmas 3.2 and 3.5 and Theorem 3.7, give ℓ ≥ 2n/3 + 1. Their Section 6 asks for h ≤ n/k for a constant k > 3. The growing additive term here still falls short of that target. We use the paired cubic vertices studied by [Bisch](https://ajbisch.github.io/papers/erdos-gyarfas.html) and the marked triangles and lifting interval of [MathLab, Sections 4–5](https://hexagonmath.org/pdf/2612.01080v1). We give the reductions for clarity. The idea of joining many local pieces to control cycle lengths is also motivated by [Ma, Section 2](https://arxiv.org/abs/2612.42014). We do not require the large-girth theorem.

The key step below is a bound on the longest path through an acyclic network. A dense arrangement of marked triangles produces many vertices but few boundary edges in this network. We show that 85 successive intervals with long directed paths would give two disjoint paths and a succession of cycles in the marked graph. Their ranges of attainable lengths in G cannot skip a power of two.

## 1. Reduction to marked triangles

High vertices (degree at least four) form an independent set, since otherwise one could delete an edge. Each cubic vertex has a cubic neighbour, since otherwise one could delete that vertex. Both operations would preserve minimum degree at least three and cannot introduce cycles. If h = 0 the claimed inequalities are immediate, so take h > 0.

Let e be the sum of degree minus four over high vertices. Let the graph induced by the cubic vertices have c components, of sizes s_i ≥ 2, and ℓ − c + b edges, with b ≥ 0. Counting edges to high vertices gives

    4h + e = ℓ + 2c − 2b,          2d = Σ(s_i − 2) + 2b + e.

Each component of order two is a pair of adjacent cubic vertices with four outgoing edges to high vertices. Deleting the pair must leave some vertex of degree at most two. So a common neighbour has degree four. It is unique by exclusion of four-cycles. Call it the centre, and mark the resulting triangle. No centre can serve two pairs. In that case its four cubic neighbours would have four distinct other high neighbours, again by exclusion of four-cycles. Removing the centre and the four cubic neighbours preserves minimum degree three on the nonempty remainder.

Write p for the number of marked triangles. They are disjoint. Since s ≤ 3(s − 2) for s ≥ 3,

    ℓ − 2p ≤ 6d − 3e,             2(h − p) ≤ 5d − 3e.

Make a graph J on the p centres. For each cubic vertex of a marked triangle at x whose other high neighbour y is a centre, put an edge oriented x → y. These edges are simple since two witnesses for the same unordered pair would make a four-cycle. Each centre has at most two edges going out and at most two coming in. The orientation just defined is called the **physical orientation** below. In particular

    δ = 2p − |E(J)| ≤ 4(h − p) + e

by counting outgoing edges to high vertices that are not centres.

A cycle of r centres with s sinks in its physical orientation lifts to simple cycles of every integer length in

    [L,U] = [2r − s, 3r − 2s].

Indeed, use r exterior edges. At a sink the two contacts coincide at the centre. At each other triangle the contacts are distinct, so use one or two internal edges independently. In particular 2s ≤ r, L ≤ 2r ≤ U and 4L ≤ 3U. Thus J has no four-cycle. It is 2-degenerate, since a subgraph of minimum degree at least three would by minimality contain a power-of-two cycle, which lifts at twice its length. Also d = 0 would force p = h, e = 0 and δ = 0, making J nonempty and 4-regular. Thus d ≥ 1.

## 2. An acyclic network

Order J by reversing a 2-degeneracy deletion order. Direct its edges forwards for routing. This **routing orientation** can differ entirely from the physical orientation. The indegrees are at most two. At each vertex discard any outgoing edges beyond two. At most δ edges are discarded in total, since the excess at a vertex is at most two minus its indegree. Retain the physical labels on the remaining edges. All the cycle restrictions above still apply.

Complete the routing indegree and outdegree of every vertex to two with boundary half-edges, called inputs and outputs. We call these internal vertices switches. The number k of inputs equals the number of outputs and satisfies

    k ≤ 2δ ≤ 20d.

One can pair incoming and outgoing edges arbitrarily at each switch, obtaining k paths, also called wires, each passing through distinct switches in order. We permit empty wires. At each cut of the order exactly k edges cross, counting boundary edges that pass the cut. Any contiguous interval of switches inherits such a network, using the crossing edges as its boundaries.

A directed path visiting r switches has score 2r minus the number of internal physical sinks on the path. The two ends are never counted as sinks, even if boundary edges are used. A single switch scores two. The empty path scores zero. Extending by a switch increases the score by one or two. Concatenating two nonempty pieces along an edge loses at most two from their combined score. These statements follow by inspecting the ends.

Define

    A(k) = 10                                       for k ≤ 4,
    A(k) = 85 · (6 · (A(⌊k/2⌋ + 2) + 100) + 1)     for k ≥ 5.

**Network lemma.** In any such network of width k, with a simple internal graph and the physical cycle restrictions from Section 1, every directed path has score at most A(k).

For k ≤ 4, the first six switches, if present, would span at least 12 − 4 = 8 edges. A four-cycle-free graph on six vertices has at most seven edges. To check this, keep just eight edges. If some vertex has degree four or five, its neighbours induce a matching and any other vertex has at most one neighbour there, giving at most seven edges. Otherwise the maximum degree is three. At least four vertices have degree three. Each of them needs a neighbour of degree at most two, since six distinct endpoints of two-step paths from it cannot fit among five other vertices. The only possibility is four vertices of degree three and two of degree two, with each degree-three vertex having exactly one such low neighbour. The four then induce a four-cycle.

## 3. Intersecting reachable sets across a cut

Proceed by induction on k ≥ 5. Set q = ⌊k/2⌋ + 2 < k, a = A(q), T = a + 100 and W = 6T. If a path has score greater than A(k), greedily take 85 consecutive windows of switches. End each at the first switch where the maximum directed path score in that window reaches W. This maximum is at most W+1 by deleting the last switch of a maximizing path. There are enough windows since splitting a path at cuts can only increase its total score. Ignore any trailing switches. In window i fix a maximizing path P_i, starting at x_i and ending at y_i.

At each cut between successive windows retain only those crossing edges reachable within the left window from x_i and from which y_(i+1) can be reached within the right window. The tests use the original windows. Each retained crossing edge has an endpoint in each of the two windows. Permit arbitrary starting switches in the first window and arbitrary ending switches in the last, using a common external source and sink.

Here is a reachability observation inside one window. Temporarily remove j switches. Suppose a surviving path of score greater than a starts at v. Then the number of right boundary edges reachable from v is greater than q − 2j. Indeed, take the switches reachable from v in the surviving window and all internal edges between them. Their outgoing boundary consists of reachable right edges and at most 2j edges to removed switches. The incoming boundary has equal size by balance. If that size were at most q this would be a network of width at most q containing the indicated path, contrary to induction (pad to width q with empty wires). The reversed assertion holds for paths ending at v. Reversing the routing order preserves the physical sink test.

Remove any two or fewer switches in total. In each window a surviving portion of P_i has score at least 2T − 1. Indeed at most four units were removed and splitting the remainder into at most three paths loses no further score. Choose a pivot on this portion with both prefix and suffix, including the pivot, of score greater than a. For instance the shortest prefix scoring above a scores at most a+2, leaving ample length.

If i and j switches are removed in adjacent windows, the forward and backward reachable sets from the two pivots have sizes greater than q − 2i and q − 2j. Their sum exceeds k, since i+j ≤ 2. They share a cut edge. It passes both original retention tests because the pivots lie on the P paths. Join the pivots successively. This gives a directed path across all windows even with the deletions.

With no deletions we can retain a long portion of each P_i. Choose the earliest pivot with prefix score greater than a for arrival, and the latest pivot with suffix score greater than a for departure. Use the same intersection argument at each cut, and traverse P_i between the pivots. The two omitted portions each have score at most a. In the full path at most two further units on the retained portion are lost at its ends. Thus this path scores at least 85 · 4T.

## 4. Two disjoint paths and a sequence of cycles

By directed vertex Menger, with an external source and sink as above, there are three switch-disjoint paths across the windows. Add the long path just constructed, allowing repetitions in this collection. The combined flow of value four has load at most two per switch. Split it into two integral flows of value two with load at most one per switch in each. For detail, split each switch into an in-node and an out-node with a capacity edge. On every arc of combined load f impose lower and upper bounds ⌊f/2⌋ and ⌈f/2⌉. Half the combined flow is feasible. Integral flow with integral lower bounds gives one integral half, and subtraction gives the other. The routing graph is acyclic, so each half decomposes into two disjoint paths.

Across the two halves the four path scores sum to at least the original long path score. At a switch used by that path alone its two incident flow edges are unchanged, including source or sink edges. If used twice the two visits together score at least two. All other contributions are nonnegative. Select a half whose two paths together score at least 85 · 2T.

Fix a connector in window one between the tails of the two selected edges crossing the first cut. Both are reachable from x_1, so take directed paths to them and keep the portions from their last common switch. For each j from 2 through 85 the heads of the two selected edges entering window j can both reach y_j. Take the portions to the first common switch. The two connectors and the intervening parts of the selected paths, including the cut edges, give a simple cycle C_j. The connectors lie in separate windows and the middle paths are switch-disjoint. All these statements concern the underlying undirected graph.

Write L_j, U_j for its lifting limits. We use three bounds.

* L_2 ≤ 4(W+1), since each connector uses at most two directed path pieces and their scores dominate its contribution to L.
* L_85 ≥ 85 · 2T − 4(W+1) − 4. Discard the portions of the two selected paths in the first and last windows. Each of these four pieces scores at most W+1. When closing the middle portions at most four endpoint contributions can fall by one.
* L_(j+1) ≤ L_j + 4(W+1) + 2. The cycles agree through window j−1, with the same first connector and outgoing cut edges. Even allowing two endpoint changes there, the only new contributions are from two path portions in window j and two directed pieces in window j+1. A shared connector vertex may be counted twice in an upper bound.

Take the largest power P of two at most U_85. Then 2P > U_85 ≥ 4L_85/3, so P > 16(W+1) + 8 by W = 6T and T ≥ 100. In particular L_2 < P. Take the first j with U_j ≥ P. If j > 2 then L_(j−1) ≤ 3U_(j−1)/4 < 3P/4, and the third bound gives L_j ≤ P. Thus in every case C_j lifts to a cycle of length P. This contradiction proves the network lemma.

## 5. Counting and verification

The recurrence gives A(k)+101 ≤ 56832 · max(1,k−4)^9. Check k ≤ 5 directly. Thereafter q−4 = ⌊(k−4)/2⌋ and A(k)+101 ≤ 512(A(q)+101). Each switch occurs on two of the k wires counted with multiplicity, and a path scores at least its number of switches. Thus 2p ≤ kA(k). Combining this with n ≤ 3p + 9d and k ≤ 20d gives the claimed bound.

The Math Harness replay of Growth.certificate in Lean 4.33.1 checks the recurrence estimate, the reachability count, the degree and order inequalities, and the arithmetic of crossing a power of two. The graph arguments, Menger step and integral flow construction are mathematical proofs outside Lean. Run with assertions enabled.

    lean Growth.lean
    python3 checks.py

The finite checks are regression tests. The argument for arbitrary orders does not extrapolate from them. Neither the Erdős–Gyárfás conjecture nor the constant-fraction question is settled here.
