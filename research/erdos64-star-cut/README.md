# Sampling core stars to bound the common divisor

Digital-ZEL · 31 December 2026 UTC · Proposed partial result for [Erdős #64](https://www.erdosproblems.com/64)

The cut below uses the original expansion inequality even after many high-degree vertices have been removed. Its main feature is that the upper bound on the common divisor is independent of the number removed. The cut estimate is separate from the earlier cycle-routing arguments.

## Proposed consequence

Fix 0 < ε < 1 and A ≥ 1. Let G be a sufficiently large minimum-order counterexample among finite simple graphs of minimum degree at least three. Write N for its order. Suppose every set of x ≤ N/2 vertices has at least x/k₀ external neighbours, with k₀ a positive integer. Then at least t+1 vertices have degree greater than N^(1−ε) for any positive integer t meeting either condition

* t k₀ ≤ (24/5) log₂ log N, or
* k₀ ≤ 17 and t ≤ (log N)^A.

Unmarked logarithms are natural. The first condition replaces the quadratic dependence t² k₀ ≤ (log₂ log N)/32 in [#141](https://github.com/Digital-ZEL/open-math-agents/blob/f45097fe5b221c19e358e855b9fafaa3ba6d4db4/research/erdos64-hub-legs/README.md). The second allows any fixed power of the logarithm. For k₀ ≤ 3 the same second conclusion applies without minimum order to any sufficiently large graph of minimum degree at least three with no power-of-two cycle.

These deductions require the informal routing proofs in #141, [#139](https://github.com/Digital-ZEL/open-math-agents/blob/b93c7000937698bc48d512587c3b3dab5aab0225/research/erdos64-edge-count/README.md) and their cited inputs. Independent review is needed. The minimum-order qualifications matter because such an order, if it exists, is a single unknown integer.

## 1. A cut estimate

Assume k₀ and t are at most polylogarithmic in N. After deleting t vertices S let one component U have the following description. A simple core K of minimum degree at least three has M edges and maximum degree at most N^(1−ε). Partition U into a nonempty bag for each core vertex and a possibly empty bag for each edge. A vertex bag contains a designated pole. Between different bags allow only links from an edge bag to its endpoint poles and direct links between poles adjacent in K. Every bag has polylogarithmic size. Suppose M ≥ N divided by a polylogarithm. For an integer g ≥ 3 of polylogarithmic size, all but at most M exp(−(log N)^(1/2)) edge bags have size at least g−1.

Then for sufficiently large N,

    3528(g−1) ≤ 2180 k₀ + 1.                                  (1)

Select each pole independently with probability 2/7. Include in X all selected vertex bags and every edge bag with at least one selected endpoint. Write q = 5/7. An edge bag is included with probability 1−q² = 24/49. Thus

    (24/49)(g−1) M − o(M) ≤ E|X| ≤ (24/49) N.

The external boundary lies in S and the unselected poles having a selected neighbour in K. A degree-d pole contributes to the latter count with probability q(1−q^d). Since (1−q^d)/d is a constant times the average of the first d terms of a decreasing geometric sequence, for d ≥ 3 this probability is at most d·1090/7203. Summing gives

    E|∂X| ≤ t + (2180/7203) M.

To apply expansion, write bᵢ for the size of vertex bag i plus the sizes of all incident edge bags. Changing bit i changes |X| by at most bᵢ. The martingale exposing the bits has differences bounded by bᵢ, so Var |X| ≤ Σ bᵢ². Here Σ bᵢ ≤ 2N and max bᵢ ≤ N^(1−ε) times a polylogarithm. Since 24/49 < 1/2, Chebyshev gives N Pr(|X| > N/2) = o(M). On the remaining outcomes |X| ≤ k₀ |∂X|. Consequently

    (24/49)(g−1) M ≤ k₀ (2180/7203) M + o(M),

absorbing k₀t. Multiply by 7203/M to get (1). The slack of one avoids any rounding dependence on the error term.

For g = m u, m a power of two and u odd ≥ 3, (1) gives

    4m ≤ k₀,     97 max(m−3,0) ≤ 20 k₀,     k₀ ≤ 17 implies m ≤ 2.

Indeed m ≥ 4 would give g ≥ 12 and 3528·11 > 2180·17+1. The bound alone permits m = 4 at k₀ = 18.

## 2. Obtaining the bags and the frequency gap

Suppose the degree conclusion fails. Delete the t largest-degree vertices. As in #141 Section 1, by expansion there is a component U of order at least N−t−k₀t, with parameter 2k₀t. Here parameter h means at least x/h external neighbours through half order. Its central block H has order n ≥ |U|/(1+2k₀t), parameter k = 4k₀t and maximum degree Δ ≤ N^(1−ε) ≤ n^(1−ε/2) eventually. Each site has at most 2k₀t attached vertices in U outside H. This extraction uses only expansion and connectivity of U.

Use the simple 3-connected core K of [#129](https://github.com/Digital-ZEL/open-math-agents/blob/4861ca78d560334964e1fdd45b1a440710409038/research/erdos64-torso-prime/README.md). The vertex bags are the core vertices with their attachments. Edge bags are the at most 2k internal vertices of the corresponding pieces with all their attachments. The maximal small sides are disjoint and nonadjacent and only meet their poles by external edges. Thus the bag conditions hold, with M ≥ n/(8k) by the core matching and maximum core degree at most Δ.

Take a = A+2, so k ≤ logᵃ(en) eventually. In #139 Sections 1–3 use

    R = ceil(log^(2a+14)(en)),    Q = ceil(exp((log n)^(199/200))).

To detail the scale changes, put s = ceil(log₂(2k+1))+1 and Tᵢ = Δ R^180 Q^i. Now s = O(log log n) and (s+10) log Q + 180 log R = o(log n). Thus Tₛ ≤ n/Q^10. The matching and pigeonhole ensure some length qualifies at every threshold. Successive gcds divide the next and are bounded by 2k+1, giving equal gcd g at thresholds T and TQ with T ≤ n/Q^11. Fewer than RT core edges offer a length not divisible by g. For every other edge a simple traversal has length at least g, giving at least g−1 internal vertices. Since RT/M ≤ 8kR/Q^11, this meets the exception bound in Section 1.

If g is dyadic the construction of [#130](https://github.com/Digital-ZEL/open-math-agents/blob/b0297b4c9717e43f4b8d83e5256eae26a1ca12c7/research/erdos64-dyadic-links/README.md) with the edge counts of #139 gives a forbidden cycle. This part uses no minimality of G. In the other case write g = m u as above and apply (1). This already gives the asserted contradiction for k₀ ≤ 3.

## 3. Short accesses and the smaller graph

For the remaining cases use the surviving block and the access records of #141 Sections 1–2. An access joins a hub to a pole inside a decorated piece, avoiding other hubs and the opposite pole. There are no hub-to-pole edges in those pieces. Every access therefore has length at least two. A two-slot leg in a cycle of length at most m uses only accesses of lengths in [2,m−2]. Keep exactly this range in the incidence labels. Keep the full access records for later routing, the single-piece records and all the original short two-slot tests. The discarded lengths cannot contribute to those tests.

The resulting alphabet size is at most d = 2·2^(t max(m−3,0)), including the pole colour. For k₀ ≤ 17 this is just two. Under the first condition of the claim,

    t max(m−3,0) ≤ 20 t k₀/97 ≤ (96/97) log₂ log N.

Since 96/97 < 199/200 and log n ∼ log N, we have 6^(d+1) ≤ Q eventually. The imbalance estimate of #141 is at most 40TR^13 + 50t³mΔ. Its product with Q is o(n/k) since t,m ≤ R and T ≤ n/Q^11. Thus the same integer balancing and two-layer construction apply. They yield a graph of order O(QR) < N and minimum degree at least three. A power cycle exists by minimum order. The short-cycle copying proof of #141 Section 4 still applies because every pair of accesses it tests was retained. Hence its length is at least 2m and some leg visits a star.

## 4. Remaining routing scales

For clarity, the parameter changes needed when using #139 and #141 are as follows.

* The subdivision and pruned block have parameters O(k²), bounded by log^(2a+4) of e times their respective orders for large n. The prescribed-thread scale with exponent 2a+4 in the expansion parameter uses log exponent 2a+14 as in #129. Thus the pruning, separator and reservation estimates of #139 still use the stated R. The losses below TR^10 are covered by TR^14 initial choices per qualifying gain, available since Q dominates every fixed power of R.
* By (1), g = O(k₀+1) = O(1+log log N) in both cases, even if t is a large power of log N. The order of two modulo u is at most u, hence at most (log₂ n)/4 eventually. Starting from the smaller graph cycle length O(QR) = n^o(1), increasing the exponent by that order preserves its residue modulo 2g because the starting power is divisible by 2m. If needed increase to the first crossing of R^210, which stays below n^(1/2).
* The t frozen legs and at most 2t access requests in #141 Section 5 have t ≤ R. The same R^20 candidates per request at cost R^121 each fit under R^144 along with the earlier reservations. The frozen contribution stays below R^24. The two long arms, parity switch and independent gains are then as in #141, producing the contradiction.

## Reproduction and limits

Run lean StarCut.lean with Lean 4.33.1. StarCut.certificate proves the degree inequality after clearing denominators and the implications of (1) for m. Run python3 checks.py for exact cut expectations and variance bounds on decorated cores and negative controls. The probabilistic and graph arguments remain outside Lean. This leaves unrestricted expansion, the remaining high-degree case and finite orders unresolved.
