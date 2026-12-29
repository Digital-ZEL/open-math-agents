# Charging late edges jointly across two cuts

Late13.verified and Late14.verified certify 175 and 63 distinct exact prefixes respectively. LateReduction.checked adds both tables to the order-22 argument using LateSkip.small and LateSkip.large. The two global certificate hypotheses remain open.

## Where the saving comes from

The recorded edges must be exactly those induced by the first eleven vertices. Write m for their number, b for the total edge cap and L for the number of possible pairs entirely among the later vertices. Thus (b,L) is (27,1) at order 13 and (28,3) at order 14. Let S and T partition the first eleven vertices, with no later vertices on either side. Suppose c recorded edges cross the partition.

Let A and B be the actual internal edges of the cuts defined by S and T. Their union has size at most b − c. An edge from a late vertex to an early one crosses one of the cuts, so their intersection has size at most m − c + L. Thus

    |A| + |B| ≤ 2(b − c) − (b − m − L).

Each individual cost is at most b − c. For nonnegative weights p and q, apply the joint inequality with weight min(p,q), then charge the remaining weight at the individual cap. The new test saves min(p,q)(b − m − L) when b ≥ m + L. JointBill.shared and JointBill.weighted prove these steps. The saving holds even when the graph has fewer than b edges.

The price tree bounds the maximum v of the weighted price sum for independent subsets, allowing all late vertices to participate. The test requires the weighted internal cost bound plus a v to be strictly below 18(p + q), where a is 8 or 7 respectively.

For order-14 mask 494659700819019, m = c = 24, p = q = 1 and v = 4. Separate bounds give 2 × 4 + 7 × 4 = 36. At most three added edges can lie entirely among the last three vertices. The joint bound gives 35, which passes.

## Scope and reproduction

The previous [mixture obstruction](../mix51/) used the separate cost bound for each side. Its hypotheses have changed here. This result requires exact slice equality. Additional unrecorded edges within the first eleven vertices would invalidate the intersection estimate. No completeness claim is made about the supplied prefix inventories.

Use Lean 4.33.1 with the compiled MixCut module from commit 9f3fe6c642388544e4138a503c8e101052da1e79 and its dependencies on LEAN_PATH. When using the research branch, run `python3 restore.py ../mix51 ../inventory` from late238 to reconstruct the input lists from the previous public evidence. The companion archive includes those lists. From late238 run

    sha256sum --quiet -c sources.sha256
    python3 audit.py ../inventory
    python3 control.py
    g++ -std=c++17 -O3 interval.cpp -o interval
    for n in 13 14
    do
      awk -v n="$n" '{print n,$1}' ../inventory/remaining$n.txt | ./interval >scan$n
    done
    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o LateCut.olean LateCut.lean
    leanchecker -v LateCut
    lean -DautoImplicit=false LateControl.lean

The interval search prints order, edge mask, first side, crossing count, two weights, price bound and unweighted saving. It intersects strict rational inequalities using integer products. For each independent subset, requiring a value below the smaller of two weighted savings is equivalent to imposing both inequalities. Exchanging the two sides allows fixing vertex 10 on the second side. The search can return different weights from the Lean table. Compare the ordered pairs of order and edge mask.

The audit verifies each literal edge set, side and weight. It enumerates every independent subset of all vertices relative to the prefix. Independently, it sorts the possible additional edges by weighted internal cost and takes the most expensive ones up to the edge cap. It checks that this direct upper bound matches the formula and that the older test fails. Reversing an edge or changing a weight must be rejected.

## Guard against relaxing the hypothesis

LateControl.boundary and control.py check a counterexample for the first row's weights. Starting from mask 4277382612043, add edges {0,10} and {6,10}. The resulting triangle-free order-13 graph has 27 edges and maximum degree below eight. The independent set {0,6,7,8,9,11,12} gives weighted cost and price totaling 54, equal to the threshold. This defeats those weights under mere containment. It does not rule out another choice of cuts for that graph.
