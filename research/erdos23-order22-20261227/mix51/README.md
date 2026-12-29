# Finite cut mixtures and a limit on the 11-vertex test

Mix.solve permits an arbitrary finite family of weighted cuts. Mix.verified certifies 51 distinct order-13 masks. MixReduction.checked connects them to the conditional order-22 reduction via MixSkip.small and PairSkip.large. The two global certificate checks remain open.

## Positive certificates

Take (a,b) = (8,27) at order 13 and (7,28) at order 14. For each side S, let c(S) count crossing prefix edges. For a prefix-independent set J on all n vertices, write

    price(J,S) = min(|J ∩ S|, 1 + |J ∖ S|)
    bill(J,S) = b − c(S) + a price(J,S).

The sufficient test asks for nonnegative weights on sides such that for every J, the weighted sum of bills is strictly less than 18 times total weight. Internal edges of any completion are bounded by b − c(S). A tree splits independent sets according to whether a vertex is absent or all its prefix neighbors are absent. Each terminal uses monotonicity of price to check its entire remaining vertex set. Lean converts this bound to the symmetric matrix convention.

For mask 497958235702347, sides 1921, 78 and 126 cross 24, 18 and 24 edges. Weights 3, 1 and 2 give total internal cost at most 24 and weighted price at most 10. Thus 24 + 8 × 10 = 104 < 108. The 51 witnesses use three sides in 38 cases, four in 11 and five in two. These are witness sizes, with no assertion of minimality.

## Exact computational limit

For each of the other 82,133 order-13 and 92,706 order-14 masks in the supplied lists, the archive contains a distribution of prefix-independent sets. For every one of the 2,048 sides contained in the first eleven vertices, the average bill under that distribution is at least 18. If any mixture passed the strict test for every J, averaging that strict inequality over the distribution and exchanging the finite sums would contradict this lower bound. This rules out even real nonnegative mixtures for this particular test.

An independent C++ checker verifies each distribution using integers. This part is computational and outside the Lean proof. The bound allows all later vertices to be added freely to J and uses the full edge cap on every cut. It leaves room for stronger completion-specific bounds, sides using later vertices and more detailed branching. No claim is made that the supplied lists contain every relevant graph.

## Reproduction

Use Lean 4.33.1 with the [previous PairCut module](../pair18/) at commit 2c229da102b8990e7fdece36114e1d6d34158fc5 and its compiled dependencies on LEAN_PATH. From mix51 on the branch or in the companion archive run

    sha256sum --quiet -c sources.sha256
    g++ -std=c++17 -O3 verify.cpp -o verify
    python3 unpack.py
    python3 audit.py inventory
    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false -o MixCut.olean MixCut.lean
    leanchecker -v MixCut

The audit matches the inventories by order and mask, checks the exact Lean literals, enumerates all subsets for each positive witness and calls the integer checker for the negative rows. It rejects an edge reversal, a weight mutation, a dependent sample and a distribution that fails the average test.

To repeat discovery on the same inputs, compile game.cpp with C++17 and optimization. Prefix each inventory line with the order and a space and pipe it to the executable. It uses floating-point simplex to suggest witnesses, then integer checks. Different builds can produce different witnesses. For stored rows, P means a sequence of side and weight pairs, D means a sequence of independent prefix mask and weight pairs. Both begin with the type, order and decimal edge mask. Add all late vertices to each D sample. Verify the stored rows independently of discovery.

The two text ledgers are gzip data encoded with base64. The unpacker reconstructs inventory order from the mask column, then checks each input list against its SHA-256 recorded from the previous batch. The companion archive also carries the original input files separately.
