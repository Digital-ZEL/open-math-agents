# Extending a sparse 13-set to unequal group sizes

This partial result for [Erdős 128](https://www.erdosproblems.com/128) strengthens the [two-block transfer](https://github.com/Digital-ZEL/open-math-agents/commit/32933e64d03cf901598ab1fab48ff75b5eb7edb4). The allowed shortfall of the smallest group from the global mean increases from 1/150 to 1/74. No priority claim.

## Theorem

Let F be a triangle-free graph on 26 labels of maximum degree at most eight. Suppose some 13 labels S span at most 13 edges. Replace each label by a nonempty independent group and each edge by the complete bipartite graph between its groups. If every group has size at least 73/74 of the mean q across all 26 labels, the expanded graph has floor(N/2) vertices spanning at most N²/50 edges. Edge deletions preserve the conclusion.

For two copies of the graph on labels modulo 13 with differences ±1 and ±5, any triangle-free link between the copies has maximum degree at most four on each side, since each row and column is independent and no five labels are independent. Thus the total degree is at most eight. The earlier two-block result supplies S for this application, subject to its cited computational reductions. The new implication for a supplied S is independent of those searches. Existence of S for every relevant order-26 graph remains open here.

## Proof

Write group sizes as t+hᵢ with t the minimum and r=q−t. Then 73r ≤ t and Σhᵢ = 26r. Assigning amounts xᵢ to groups costs Σ xᵢxⱼ over unordered label edges. Start with t on every label in S, leaving 13r to reach exactly half. Let e count edges of S and let d be the fewest neighbors in S of a label outside it.

* If e ≤ 12, put the remaining 13r on any one outside label. This fits because 13r ≤ t and costs at most 12t²+104tr in total.
* If e = 13 and d ≤ 5, choose an outside label attaining d. The cost is at most 13t²+65tr.
* Otherwise e = 13 and all 13 outside labels have at least six neighbors in S. There are at least 78 crossing edges. Summing degrees outside S gives at most 104, so the complement also spans at most 13 edges.

In the last case use two candidates. Put t on all labels of S in one and on its complement in the other. Add hᵢ/2 on every label in both. The average core cost is at most 13t². Each label sees an average core amount of at most 4t among its neighbors, so the average mixed cost is at most 52tr. The excess costs at most 169r²/4 by Mantel applied to the triangle-free expansion with sizes hᵢ, then scaling by one half on each endpoint. The cheaper candidate therefore costs at most 13t²+52tr+169r²/4.

All three expressions are at most [26(t+r)]²/50. For instance, substituting t=73r+u in the second case leaves only nonnegative coefficients in the difference. The bound for that expression alone fails at t=72r for positive r, which does not rule out other constructions.

Transfer fractional mass toward the group with smaller selected neighbor sum until one of the two counts becomes integral. The linear change is nonpositive and any quadratic correction is nonpositive. Drop the last fractional part if necessary. This gives the claimed subset.

Extend.lean verifies the numerical implications and rounding under explicit cost, capacity, order and mass hypotheses. Assign each individual vertex in group i the weight xᵢ/(t+hᵢ). Lean counts both edge directions. The derivation of the three cost bounds is a written proof.

## Reproduction

Use Python 3.10+ with assertions enabled.

    sha256sum -c sources.sha256
    python3 -B test.py
    python3 -B pair.py < example.json

For the two-block constructor use two lists of 13 positive sizes and 13 binary row masks with bit j denoting column j. The 47-edge example at the balance limit yields 962 of 1,924 vertices with 72,124 edges, within the integer limit of 74,035. For arbitrary label graphs call pair.expand(cap, edges, selected) with 26 sizes, undirected pairs of zero-based indices and a supplied 13-set. The two returned lists concatenate in label order. Outside the sufficient range the routine may still return a checked witness or report an inconclusive result.

Tests include a link at each size from 0 through 52 on both unit and odd-order expansions. Separate cycle-based cases cover all three proof branches, both complementary choices and single-label completion. The tests also reject malformed graphs and invalid cores.

With Lean 4.33.1 and Mathlib available run

    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o Extend.olean Extend.lean
    leanchecker -v Extend
