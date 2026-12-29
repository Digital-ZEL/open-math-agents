# A limit on independently chosen neighborhoods for Erdős 23

This integer audit concerns the [family315](../erdos23-order22-20261227/family315/) inventories. It adds no exclusions or positive prefix certificates. The two global proof obligations remain.

## The relaxation

Let n be 13 or 14, b = n + 14, a = 21 − n and k = n − 11. The first eleven vertices induce the recorded prefix P. The k later vertices can span at most L edges, with L = 1 or 2 respectively by triangle-freeness. Each later vertex has an independent neighborhood in P.

The test permits these neighborhoods to be chosen separately, without requiring adjacent later vertices to have disjoint neighborhoods. It also allows the price set J to be any independent subset of the prefix plus all later vertices, regardless of the chosen neighborhoods. A completion is bounded by this relaxation. In maximizing cost for sides confined to the prefix one may fill the late edge budget first. Such edges cost the full weight, and replacing an early-to-late edge by a late edge cannot increase the required number of edges or destroy neighborhood independence. The ledger uses L late edges and at most b − |P| − L neighborhood edges.

For each side S among the 2,048 subsets of the prefix, charge its internal prefix edges, L, the number of neighborhood incidences outside S, and a times min(|J ∩ S|, 1 + |J ∖ S|). A nonnegative cut mixture would have to give weighted charge strictly below 18 times its total weight for every allowed scenario.

## Certificate

For each of 81,763 order-13 and 92,523 order-14 inputs, the ledger supplies a weighted distribution of scenarios. For every S the average charge is at least 18. If a mixture succeeded for all scenarios, averaging and interchanging finite sums would contradict that inequality. This obstruction is specific to the relaxation. The scenarios need not be realizable graphs. It does not rule out linking adjacent neighborhoods or coupling J to the actual graph.

The independent checker uses integers. This is computational evidence, outside Lean. Inventory completeness for the full conjecture is not assumed. No floating-point solver verdict is needed to check a ledger.

## Reproduction

    sha256sum --quiet -c sources.sha256
    g++ -std=c++17 -O3 verify.cpp -o verify
    python3 -B audit.py

Each gzip ledger is stored as base64. Each row starts with the order and decimal prefix mask, followed by groups of five integers giving the independent prefix mask of J, positive weight and three neighborhood masks. At order 13 the third neighborhood must be zero. The edge bit for i less than j is j(j−1)/2 + i. The checker verifies independence, budgets, all side inequalities, unique counts and SHA-256 equality with the previous input inventories. Controls corrupt independence, the averaging inequality and the unused third neighborhood.

The optional dual.cpp search uses floating-point optimization and may vary by build. Compile with C++17 and optimization. Feed one order and decimal mask per line. Only the independently verified stored certificates support the result.
