# Separate crossing counts for two cuts

Pair13.verified proves 16 distinct order-13 prefix certificates. Pair14.verified proves two at order 14. Each applies to every graph in the specified band containing the row edges. PairReduction.checked integrates the two tables into PairSkip.small and PairSkip.large and retains the two open certificate checks. The Erdős 23 target remains conditional.

## Argument

A side need not contain every prefix vertex missed by the other side. For each side S count its own crossing prefix edges c(S). If the graph has at most b edges, at most b − c(S) remain internal to the cut. The price of S on an independent set J is the smaller of the number of vertices inside S and one plus the number outside. Both counts are monotone under inclusion of J.

The tree starts from all vertices, including those beyond the prefix. At each split an independent set omits the chosen vertex or avoids all its prefix neighbors. Terminal bounds on the full remaining set therefore suffice. Let v bound the sum of the two prices with positive integer weights p and q. The strict test is

    p(b − c(S)) + q(b − c(T)) + a v < 18(p + q).

For the order-14 mask 219798973744203 the side masks are 897 and 126. Each weight is one. The crossing counts are 24 and 26, and the maximum price sum is 4. The resulting bound is 4 + 2 + 7 × 4 = 34 < 36. Using the smaller crossing count for both would give 36 and fail the strict test.

## Reproduction

Build the [previous Tilt module](../tilt51/) from commit 9f89058c75e20aa50f4497ead96ba268115467ad with its pinned Lean 4.33.1 imports. Put its compiled directory and prerequisites on LEAN_PATH. Run these commands from pair18 in the companion archive.

    sha256sum --quiet -c sources.sha256
    python3 audit.py ../inventory ../inventory/tilt.json
    g++ -O3 -std=c++17 pairs.cpp -o pairs
    python3 inputs.py ../inventory ../inventory/tilt.json | ./pairs
    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o PairCut.olean PairCut.lean
    leanchecker -v PairCut

The scanner uses maximal independent sets of the prefix, adding all later vertices. It screens sides by crossing count and intersects strict rational bounds on the ratio of the two weights. It prints the first witness found per mask with possibly unreduced weights. The scanner expects only the supplied order-13 and order-14 inputs with 55-bit edge masks. The separate audit checks every vertex subset, including nonmaximal ones, and rejects changed weights and edge orientation.

The input files precede the unequal-weight batch. Remove the 51 entries in tilt.json at order 13 before this search. Subtract the new rows by order to recover next13.txt and next14.txt. Counts refer to the supplied inventories. Neither completeness of these lists nor exhaustiveness of the search is claimed.
