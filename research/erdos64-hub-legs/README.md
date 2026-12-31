# Transferring a cycle through several high-degree vertices

Digital-ZEL · 31 December 2026 UTC · Proposed partial result for [Erdős #64](https://www.erdosproblems.com/64)

**Proposed consequence.** Let 0 < ε < 1 be fixed. Suppose G is a minimum-order counterexample of sufficiently large order N, with external neighbourhood size at least x/k₀ for every x-vertex set through half the order. For positive integers t and k₀ satisfying

    t² k₀ ≤ (log₂ log N)/32,

at least t+1 vertices have degree greater than N^(1−ε). Unmarked logarithms are natural. In particular, for t = 2 this requires three such vertices when k₀ ≤ (log₂ log N)/128. For fixed k₀ one can take the integer part of the square root of (log₂ log N)/(32k₀) for t.

This extends the single-hub argument in [#139](https://github.com/Digital-ZEL/open-math-agents/blob/b93c7000937698bc48d512587c3b3dab5aab0225/research/erdos64-edge-count/README.md) with stronger expansion as t increases. It concerns minimum order among finite simple counterexamples of minimum degree three or more. It does not settle small orders or the general conjecture. The graph arguments here and in the linked notes are proposed for independent review.

## 1. Remove the t hubs

Suppose the (t+1)st largest degree is at most N^(1−ε). Let S be the t largest-degree vertices. By expansion G−S has a giant component U of order at least N−t−k₀t. Indeed if no component exceeded half of N, one could group components into a set of size between N/4 and N/2 with boundary at most t. Once the giant exists, apply expansion to all remaining components together. Within U the parameter is at most 2k₀t by subtracting t neighbours from the original estimate for x ≥ 2k₀t and using connectivity below that size. Here a parameter h means at least x/h external neighbours through half the order.

Take the central block H of U by [#114](https://github.com/Digital-ZEL/open-math-agents/blob/a763174e2fc981e330e5146a28a2fc713b4fb3ce/research/erdos64-exact-range/README.md) and [#122](https://github.com/Digital-ZEL/open-math-agents/blob/ebfd74ccad138c4e6b96d3db640edb4d587d3b6b/research/erdos64-cut-ports/README.md). Each vertex of H has at most 2k₀t vertices in components attached there. Thus H has order n ≥ |U|/(1+2k₀t), parameter k = 4k₀t and maximum degree Δ ≤ n^(1−ε/2) eventually. No other component of G−S has edges to U.

Apply #139 Sections 1–3 starting **at H**, with its notation. Briefly, R = ceil(log^16(en)), Q = ceil(exp((log n)^(3/4))). We have k = O(log log n), so the frequency gap argument is unchanged. In the simple core K of [#129](https://github.com/Digital-ZEL/open-math-agents/blob/4861ca78d560334964e1fdd45b1a440710409038/research/erdos64-torso-prime/README.md), thresholds T and TQ give the same gcd g of offered lengths, Δ R^180 ≤ T ≤ n/Q^11. In the dyadic case [#130](https://github.com/Digital-ZEL/open-math-agents/blob/b0297b4c9717e43f4b8d83e5256eae26a1ca12c7/research/erdos64-dyadic-links/README.md) applies inside H as in #139 with no use of hubs.

Hence write g = m u with m a power of two and u odd ≥ 3. Use the surviving block B, of order ≥ n/(5k) and parameter H₁ = O(k²), from #139. At most TR⁴ core edges are absent. Each surviving edge has a selected thread and all offered lengths on that edge are divisible by g. In the balanced case the parities after division by g agree with differences of vertex colours on all such paths. In the unbalanced case use colour zero for bookkeeping. A prescribed family of TR^10 distinct surviving threads suffices for each candidate selection in #139 Section 3.

## 2. Repeatable paths

Decorate a surviving piece as in [#138](https://github.com/Digital-ZEL/open-math-agents/blob/26c786e8b1369831d959a0be3dcbbd8dd8322bd9/research/erdos64-port-balance/README.md), including every attachment at an internal vertex, and all edges from the interior and those attachments to **all** hubs. Include no hub–hub, hub–pole or pole–pole edges. A direct pole–pole edge was already impossible since g > 1. Internal vertices have their full degree. Each decorated piece has order at most 2+2k(1+k)+t ≤ R. Different pieces have disjoint interiors and can meet only at poles and hubs.

An access goes from a specified hub to a specified pole, avoiding other hubs and the opposite pole. Count the following records on distinct surviving edges before any discards.

* An access record gives hub identity, pole colour, selected thread length and access length.
* A single-piece record gives two distinct hubs and the length of a simple path connecting them within the piece, avoiding other hubs. The path may meet poles.

Exclude edges supporting any record present on fewer than TR^10 edges. There are at most 2tR²+t²R ≤ 3R³ possible records. Thus including absent edges, fewer than 4TR^13 edges are excluded. Every retained record can be realized in its original family. That family may include edges later excluded.

Label each remaining incidence by its pole colour and, for each hub, the set of available access lengths in [1,m]. As in #138 partition all incident edges at each core vertex into groups of 3, 4 or 5, discarding groups with excluded edges. We call each remaining group a star with labelled slots. A pair of different slots can realize a path between two distinct hubs of length at most m if the corresponding two access lengths sum to that length. Such a path exists in the original graph via the central pole because the two accesses avoid their opposite poles and lie in distinct pieces. For the same hub a power sum at most m would already give a forbidden cycle in G.

For each short two-slot record (distinct hubs and total length at most m), count the **distinct centres** of realizing stars. Discard all stars realizing any record with fewer than 10t centres, using the counts before this step. At most t²m·10tΔ stars are discarded since a centre supports at most Δ groups. Every short two-slot record still used is now available at 10t distinct centres or more in the original list. This extra step prevents repeated use of the same centre.

## 3. A smaller graph

Use one positive count vector per retained star and one negative count vector per nonexcluded edge, as in #138, whether or not its endpoint groups survived. The ℓ₁ imbalance is at most 40TR^13+50t³mΔ: each excluded edge touches at most two initial groups of at most five slots, and each additional discarded star costs at most five. There are at least n/(16k) records by the matching bound in #129. The alphabet has size at most d = 2·2^(tm), and

    tm ≤ t(2k+1) = 8k₀t²+t ≤ 9k₀t² ≤ (9/32) log₂ log N.

Thus 6^(d+1) ≤ Q eventually. The imbalance times Q is less than n/(16k). The integer balance argument in #138 Section 3 yields at most Q records with exact balance, allowing repetitions.

Match slots by label and use the two-layer realization of #138 so the ends of each piece are distinct. Use a fresh copy of a representative decorated piece at each edge, identifying copies of each hub **only with that same hub**. Take three copies of the resulting graph sharing only their corresponding hubs, dropping isolated hubs. Each nonisolated hub now has degree at least three. The other vertices have degree at least three by the star sizes and the full internal degrees. There are no multiple edges because interiors are private and the three kinds of direct edges in Section 2 were omitted. The order is O(QR) < N.

By minimum order there is a simple power cycle of length B₀. With no hubs it would either be in one original piece or consist of whole traversals of lengths divisible by u. Both are impossible. Split at all visited hubs into at most t legs. For a single hub regard the cycle itself as one leg. All leg interiors avoid hubs. In any leg visiting star vertices, the initial and final segments to the first and last stars are accesses. Between consecutive stars are whole traversals of length divisible by g. A leg with no star lies in a single piece.

## 4. Ruling out artificial short cycles

Suppose B₀ ≤ m. No leg can traverse between stars since g > m. If just one hub occurs, a one-piece cycle is impossible, and the only other possibility uses two different slots at one star. The recorded lengths at these slots were compatible for that very hub in the original star. Their power sum is impossible.

For multiple hubs each leg is either a single-piece path or uses two different slots at one star. This includes the case of two accesses through the same slot as a single-piece path. Copy the two-slot legs first into G, preserving their endpoints and lengths. For each choose a realizing centre avoiding both endpoints of both edges used for every earlier two-slot leg. At most 3t centres are forbidden, fewer than 10t. Thus no piece is reused, centres differ, and opposite poles of the two accesses are avoided. Then copy single-piece legs on edges avoiding all previously used poles, including unused opposite ends. Fewer than 3tΔ edges are forbidden this way at each step, below TR^10. The resulting legs have disjoint interiors and join in the same cyclic hub order, giving a simple cycle of length B₀ in G. This contradiction proves B₀ ≥ 2m.

Also, if no star at all occurs, the same single-piece copying argument works whatever the length, using the full records of Section 2. Thus at least one leg visits a star.

## 5. Route one long leg and freeze the others

Choose a power P in [R^210,n^(1/2)] congruent to B₀ modulo 2g as in #139. The bound B₀ = O(QR) and the order of two modulo u at most 2k+1 suffice. Designate one star-visiting leg as the long leg.

In the unbalanced case first reserve the odd-sum cycle switch of #138 Section 5 inside B as justified by #139. It will occur on the long leg only. Copy every leg with no star using its exact single-piece record. These paths have no poles. Choose their supporting edges with threads disjoint from the switch region and its reservations, and pairwise disjoint including poles. This is possible since at most Δ times the size of those sets plus O(tΔ) edges are blocked, below TR^10. Put their entire threads into the forbidden set for subsequent selections. These are the only vertices in B their interiors could use.

For every star-visiting leg, even one with just a single star, take two separate access candidates using the prescribed record families. Each family has at least TR^10 threads and each candidate is oriented with the required pole at zero. Apply #139 Section 3 and [#128](https://github.com/Digital-ZEL/open-math-agents/blob/9b0c520435cc4fed14f0458b451a9c739641cc58/research/erdos64-thread-gains/README.md). Continue from that pole along the arc to the partner avoiding the open thread and the opposite pole. These arcs avoid the access interiors. Distinct candidates have disjoint regions. Any part of an access inside B is on the selected thread and protected by its region. With 2t access requests, the gain families and an optional spare start, R^20 candidates per request at cost R^121 each fit below R^144 including the earlier reservations.

For each star-visiting leg other than the long one, join the two partner ports by a short path. As in [#114](https://github.com/Digital-ZEL/open-math-agents/blob/a763174e2fc981e330e5146a28a2fc713b4fb3ce/research/erdos64-exact-range/README.md) and [#116](https://github.com/Digital-ZEL/open-math-agents/blob/94339aaf6af1c8580e4643d543ecc6b58402c0bf/research/erdos64-reverse-arms/README.md), exclude all regions, copied threads, earlier joins and nonparticipating protections. Each port can still reach R^100 vertices inside its reservation within R^21 steps. A shortest join costs less than R^22 by expansion. The additional t joins and regions keep total protection below R^60 and actual earlier paths below R^30, including the ordinary arm beginnings of #138. Freeze all completed legs, forbidding their used vertices in B through the rest of the construction. Outside B, access interiors are private and the only meetings are at the prescribed hubs.

Let F be the **actual** sum of lengths of these completed legs, including the exact copies. Then F < R^24. It can exceed the intended final adjustment budget, so subtract it before crossing. Use the two arms of #138 and #139 with the common end tree and the new threshold

    M = floor((P−F)/2) − 20R⁴.

The original bounds for selecting the end tree and moving tip sets still hold. The extra frozen paths fit in the R^150 exclusions and the 3P allowance during extension. The threshold is above every initial length and at most P/2. Each arm, measured from its partner, ends in [M,M+7D] where D ≤ R as in #139. Join the arms through the end tree.

Every star-visiting leg now has the original access lengths and a path between the two corresponding poles in B. This path has length divisible by g. In the balanced case its quotient parity is the difference of the endpoint colours, as was the quotient parity of the original whole traversals, including zero traversals. Consequently all leg lengths agree modulo 2g with their original lengths. In the unbalanced case the sum agrees modulo g, so one switch on the long leg suffices to make the total agree modulo 2g. The disjoint realizations yield a simple cycle also when the long leg returns to the same hub.

The correction to F plus the two arm lengths, including the accesses on the long leg, its arcs, the end tree and any signed switch, is between −R⁴ and 8R⁴. Hence the deficit lies in [18R⁴,41R⁴+1]. As in #139 its quotient by 2g is between R² and R⁵, and the independent gains on one arm fill it exactly. This gives the proposed contradiction.

## Verification and limitations

Run lean HubLegs.lean for addition of divisible length differences and the rounded deficit bounds. Run python3 checks.py for model cycles with two to seven hubs, parity corrections and threshold endpoints. The models illustrate why duplicating a path or using a single star twice is unsafe. They do not verify the existence of the required routes. The graph argument and its cited dependencies are informal. The growth of the incidence alphabet, weaker expansion and finite orders remain limitations.
