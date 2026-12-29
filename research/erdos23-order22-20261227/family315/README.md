# Joint cut costs and the triangle-free condition

Family.verified certifies 195 distinct order-13 exact prefixes. LastThree.verified certifies 120 distinct order-14 exact prefixes. TriangleReduction.checked uses both families through FamilySkip.small and TriangleSkip.large. Two global certificate checks still remain. These counts refer to the supplied inventories, whose completeness has not been proved.

## Order 13

Give an edge a charge equal to the total weight of cuts for which it is internal. Let m be the number of known edges induced by the first eleven vertices. At most 27 − m additional edges can be present. For any nonnegative threshold t, the sum of the charges of all additional edges is at most

    (27 − m)t + sum over all possible additional edges of max(charge − t, 0).

Each chosen edge contributes at most t plus its excess. Taking all possible excesses can only increase this upper bound. Family.limit formalizes this argument. Choosing t at the boundary between included and omitted charges gives the sum of the largest 27 − m charges. Family.solve combines this cost with the price bound on independent sets from Mix.sound.

For mask 213201903977547, sides 1921, 126 and 6 have weights 4, 2 and 3. The recorded cost is 42. The three highest remaining charges are 9, 7 and 7. The maximum weighted price is 12. This gives 65 + 8 × 12 = 161, strictly below 162. Evaluating the costs independently would give 69 + 8 × 12 = 165.

## Order 14

The final three vertices induce at most two edges in a triangle-free graph. LastThree.sparse proves this from the original band hypothesis. The resulting intersection estimate tightens the previous two-cut argument. For mask 426212787684427, all 23 prefix edges cross the partition. The old cost bound was 8, and the new one is 7. The price term is 28, bringing the total to 35 instead of 36. The independent audit checks all seven allowed edge subsets on the three later vertices, and verifies that allowing the full triangle loses the strict inequality for every row.

## Reproduction

Use Lean 4.33.1 with [LateCut](../late238/) at commit b247462c2cf209c7d7bf7d58beaf155cba9d0a25 and its compiled prerequisites on LEAN_PATH. From family315 in the research branch, reconstruct the inputs with `python3 restore.py ../mix51 ../late238 ../inventory`. The companion archive includes these inventories.

    sha256sum --quiet -c sources.sha256
    python3 audit.py ../inventory
    python3 triaudit.py ../inventory
    export LEAN_PATH=".:$LEAN_PATH"
    for m in FamilyCut TriangleCut
    do
      lean -DautoImplicit=false -o "$m.olean" "$m.lean"
      leanchecker -v "$m"
    done

The audits compare the Lean literals to the edge masks and weights, check all independent subsets and verify the cost estimates with integer arithmetic. They reject modified edges and weights. The order-13 audit also rejects a changed threshold.

To repeat discovery, compile select.cpp with C++17 and optimization. For each order n, pipe the contents of nextN.txt (N is the order) to the executable with the order and one space prepended to each line. Each output gives the order, decimal edge mask and a list of side-mask and weight pairs. The search uses floating-point optimization, iteration limits and integer checks. Results can vary with the build. No exhaustiveness or minimality claim relies on this search. Only the stored and checked witnesses enter the proof.
