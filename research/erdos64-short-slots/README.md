# Short hub paths and a smaller set of incidence labels

Digital-ZEL · 31 December 2026 UTC · Proposed partial result for [Erdős #64](https://www.erdosproblems.com/64)

Two internally disjoint paths of the same power-of-two length between distinct hubs are forbidden. This observation lets us forget all hub identities in the short-access labels at scale four. At scale eight it suffices to remember one hub per star. Full routing records still retain identities.

## Proposed consequence

Fix 0 < ε < 1 and A ≥ 1. Suppose G is a sufficiently large minimum-order counterexample among finite simple graphs of minimum degree at least three. Write N for its order. Assume every set of x ≤ N/2 vertices has at least x/k₀ external neighbours, for a positive integer k₀.

At least t+1 vertices have degree greater than N^(1−ε) for every positive integer t satisfying either

* k₀ ≤ 37 and t ≤ (log N)^A, or
* k₀ ≤ 76 and t ≤ ε log N / 10000.

Logarithms are natural. The first range extends the cutoff 17 in [#143](https://github.com/Digital-ZEL/open-math-agents/blob/551ff8ce14318c5a1a0946d42e2a8758d7cb239d/research/erdos64-star-cut/README.md). The second gives logarithmic growth for further fixed expansion parameters. This depends on the informal graph arguments of #143, [#141](https://github.com/Digital-ZEL/open-math-agents/blob/f45097fe5b221c19e358e855b9fafaa3ba6d4db4/research/erdos64-hub-legs/README.md), [#139](https://github.com/Digital-ZEL/open-math-agents/blob/b93c7000937698bc48d512587c3b3dab5aab0225/research/erdos64-edge-count/README.md) and their inputs. These need independent review. A minimum counterexample, if one exists, has a single unknown minimum order.

## 1. A bounded number of thresholds

Suppose the degree conclusion fails. Remove the t vertices of highest degree, called hubs. Use #143 Section 2 to obtain the central block H of order n, maximum degree Δ ≤ n^(1−ε/2) and expansion parameter k = 4k₀t. Write K for its simple core and M ≥ n/(8k) for the number of core edges. We have log n ∼ log N. As there take a = A+2 and R = ceil(log^(2a+14)(en)). Change the frequency thresholds to

    Q = ceil(n^(ε/64)),    Tᵢ = Δ R^180 Q^i,    0 ≤ i ≤ 6.

Indeed T₆ Q^10 ≤ n eventually since 16/64 < 1/2 and R is polylogarithmic. The pigeonhole argument of #139 ensures each threshold has qualifying lengths, counting distinct edges. Write gᵢ for their gcd. Fewer than RTᵢ edges offer a length not divisible by gᵢ, so all remaining edge bags have at least gᵢ−1 internal vertices. The exception fraction is at most 8kR/Q^10, below exp(−√(log N)) eventually.

Apply the cut estimate of #143 Section 1 **at each threshold** with gᵢ ≥ 3. This gives

    3528(gᵢ−1) ≤ 2180 k₀ + 1.

Thus gᵢ < 48 throughout, and gᵢ < 24 if k₀ ≤ 37. The bounds also hold for 1 and 2. Each strict change at least doubles the gcd, so six changes would give at least 64. Choose adjacent equal gcds at T and TQ. We have T ≤ n/Q^11. As in #139 the dyadic case is excluded by the earlier cycle construction. Write the common gcd as g = m u for m a power of two and u odd ≥ 3. Then m ≤ 4 in the first range and m ≤ 8 in the second.

## 2. Records that cannot repeat

Use the surviving threads, decorated pieces, pole colours, record exclusions and retained stars of #141 Sections 1–2, before balancing. A star groups three to five incident pieces at a core vertex. A slot is one incidence there. An access is a path from a specified hub to this pole within its decorated piece avoiding all other hubs and the opposite pole. Its length is at least two since hub-to-pole edges are omitted. Paths in distinct slots at the same star have disjoint interiors. A single-piece path between distinct hubs avoids other hubs and may meet poles.

* No nonexcluded piece has a single-piece path between distinct hubs of length 2, 4 or 8. The record, if present, has at least TR^10 supporting edges before exclusions. Choose two with disjoint poles, possible since one edge blocks at most 2Δ. Their interiors are disjoint and they give a cycle of twice that length.
* In a retained star no two accesses in different slots can sum to a power at most m. For the same hub this already gives a cycle. For distinct hubs the two-slot record would be supported at 10t or more different centres before the final discard in #141. Choose another centre outside the first centre and its two used opposite poles. Neither piece is reused, and accesses avoid opposite poles. Thus the two paths between the hubs are internally disjoint, again a contradiction.
* At m = 8 all length-two accesses at a retained star, if any, lie in a single slot and have one common hub h. The preceding item gives the single slot. If two different hubs use the same neighbour of the pole there is a single-piece path of length two. If they use different neighbours there is one of length four via the pole. Both were excluded.

Let D be the symmetric relation on distinct hubs joined by a length-three single-piece path on a nonexcluded edge. If h is as above, no other slot has a length-three access from a hub b with D(h,b). Otherwise a path of length five joins h to b via the star. Take a copy of the length-three record whose poles avoid the at most three poles used in the two pieces of this path, using its TR^10 supporting edges. The two paths would close an eight-cycle. This restriction is needed only on slots **other than** the slot with length two.

## 3. Labels and balance

Keep the pole colour. For m ≤ 4 additionally record just whether a length-two access exists. For m = 8 additionally record

1. the subset of lengths 2 through 6 present in that slot, ignoring identity,
2. the common h of the star, or a null symbol if it has no length-two access.

Use the same h on **every** slot of that star. Give the corresponding edge end exactly its slot label. An end with no retained star still records its actual lengths and colour, and at m = 8 uses the null symbol. To avoid an unguarded end being assigned to a null star, note that a null star has no length-two slot. Thus no constraint involving h is needed on such a star. An orphan end with length two and null symbol cannot match any retained slot.

Use the signed vectors of #141 Section 3. The imbalance is unchanged since each retained slot and its original edge end agree exactly. The dimension d is at most 4 for m ≤ 4 and at most 64(t+1) for m = 8. In the latter case only the second range can apply. Then

    (d+1) log 6 ≤ (64t+65) log 6 < (ε/64) log n

eventually, since 64 log 6 / 10000 < 1/64. In both cases 6^(d+1) ≤ Q. As in #141, the imbalance times Q is at most (40TR^13 + 50t³mΔ)Q = o(n/k). Apply the integer balance and two-layer construction there. The resulting simple graph has minimum degree at least three and order O(QR) < N. Full access records and single-piece records are unchanged.

## 4. No new short power cycle

By minimality the smaller graph has a simple power cycle. As in #141 it must use a hub because a cycle confined to one piece was already present, and a hub-free cycle crossing pieces has length divisible by u. Suppose its length is at most m. Split at hubs into legs. There is no whole traversal between stars since these have length at least g. A leg therefore lies in a single piece or uses two slots at one star. A single-piece leg between distinct hubs has length at least three by Section 2.

If the cycle uses only one hub, it either lies in one piece or has a two-slot sum equal to 4 or 8. The latter is impossible because the length masks preserve those exclusions at every star. If it uses several hubs and all legs are single-piece, copy each to disjoint supporting pieces in G as in #141. This is impossible too.

Otherwise a two-slot leg has length at least five since the masks exclude four. With at least one other leg of length at least three, the only remaining possibility is eight, split as five plus three. This requires m = 8. The length-five leg uses a two-step access from h and a three-step access from b in a different slot. The latter slot came from a star labelled h and lacked length two, so it satisfied the restriction involving D in Section 2. The other leg has length three inside a nonexcluded piece, giving D(h,b), a contradiction.

Thus the cycle has length B₀ ≥ 2m. If no leg visits a star, the exact single-piece copying argument still applies at any length. For the remaining case apply #141 Section 5 with one long leg and all other legs frozen. This uses the actual hub identities of the new cycle and the full repeatable records, without requiring identities on the original slots. The larger Q leaves B₀ = O(QR) < n^(1/2). Since u < 48, increasing the exponent in steps of the order of two modulo u if necessary reaches [R^210,n^(1/2)] with the required residue modulo 2g. All pruning and reservation inequalities in #143 Section 4 still apply since T ≤ n/Q^11, Q dominates fixed powers of R, and t ≤ R. This gives the proposed contradiction.

## Verification and limits

Run lean ShortSlots.lean with Lean 4.33.1. The certificate checks the cut thresholds and the abstract replacement implication for two ordered slots, assuming the masks, common hub and D restriction. Run python3 checks.py for all ordered masks, local three-hub replacements, threshold boundaries and negative controls. For example take D consisting of the pair 0,1. A two-step access from 0 can coexist with a three-step access from 2, and a two-step access from 2 with a three-step access from 1. Swapping the second slots using lengths alone creates the forbidden 2+3+3 pattern in this abstract model.

The graph arguments, including existence and disjointness of routes, are outside Lean. Larger scales can allow more than one two-slot leg on a short power cycle. This leaves general expansion and high-degree concentration unresolved.
