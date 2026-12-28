# Erdős 23 · Complete unscreened 14-vertex computation

The 14-vertex search finished with no unresolved records. It includes all 500 nauty classes for triangle-free graphs with 18 through 27 edges and maximum degree at most six. The attached vertices may have **any seven independent neighborhoods** in the base. Empty sets, repeats and sets larger than the original degree constraints permit are allowed. The pivot and seven attached vertices bring the order to 22.

| Check | Count |
|---|---:|
| Generated records | 387,874,004 |
| Certified in the independent-cut search | 387,851,691 |
| Remaining records | 22,313 |
| Exact keys in the previous Lean table | 19,569 |
| Additional records checked in Lean | 2,744 |
| Unresolved records | 0 |

The pilot is included once. This run tries maximal independent cuts first and then all independent cuts. Its first partition has the same nine exceptions as the [pilot](../pilot14/), with a different number of weighted terms. The new records were outside the [earlier table](../universal-cuts/). The search did not need the preliminary moment, gap, local cover or row-family filters.

## Certificate and verification

Let L(S) count monochromatic edges of the base and place the pivot outside S. Coloring a vertex attached to M optimally costs f(M,S) = min(|M ∩ S|, 1 + |M ∖ S|). For each maximal independent M the certificate satisfies

    sum w(S) [18 − L(S) − 7 f(M,S)] > 0.

The fee is monotone under inclusion. Add the inequalities for the seven neighborhoods, extending each to a maximal independent set if necessary. The weighted average of total cost is strictly below 18. Some cut therefore costs at most 17. General cuts need not be independent. See BaseCut.lean and MaxCert.lean in [base13](../base13/) for the argument.

The first search produced 3,179,667,939 terms. audit.hpp reconstructs the graph and computes its cost from individual edges. It enumerates maximal independent sets separately by pivoted clique recursion on the complement and checks strict margins with signed 128-bit integers. It verified 8,595,857,907 inequalities. Only the certificates for the 2,744 additional general-cut records are stored here. The bulk proposals are regenerated during replay.

All 19,569 earlier table keys occur in exceptions.g6. The remaining new.g6 entries have 33,601 weighted terms and 60,321 maximal masks. The minimum strict integer margin is one. A second checker uses bit columns over all 16,384 masks to verify coverage. Lean replays each of the 29 batches and the combined table. Additional.lean proves the 17-edge result directly on any relabeling of the new bases.

## What remains open

BothLists.remaining combines this table and the earlier results for the specific order-22 H1. The remaining hypotheses are representative coverage and certificate checks at both sizes, plus the regular case. Routed14.Covers allows a permutation of the labels. Routed14.Checked accepts a matching table row or a weighted inequality for every maximal independent set. **The large enumeration and its bulk inequalities remain external to Lean.** Ledger14.counts verifies arithmetic on supplied counts only.

Together with the 13-vertex search, the two computations cover 406,712,132 generated records and 8,916,935,878 bulk inequalities. These counts do not describe distinct expanded 22-vertex graphs. No unrestricted order-22 result or solution of the general conjecture is claimed.

## Reproduce

Use Python 3.10+ with assertions enabled. The quick check regenerates the Lean literals and tests the additional records, including deliberate corruptions.

    python3 build.py
    python3 packed.py
    python3 ledger.py
    sha256sum --quiet -c sources.sha256

For the complete external run, keep the sibling universal-cuts directory available or set PREVIOUS to its path. Use nauty-geng 2.8.8 and g++ with C++17 and signed 128-bit support. Allow at least 10 GB of scratch space. GENG may specify an absolute generator path.

    JOBS=4 bash reproduce.sh

The generator command is nauty-geng -tD6 14 18:27 i/500 for i from 0 through 499. The record and exception hashes are in summary.json. Completed partitions are checkpointed. Start in a fresh directory when changing code, inputs or toolchains. Floating-point trajectories may change the chosen weights or exception list. Inspect any discrepancy before drawing conclusions. Repeating the optional general-cut search uses full.cpp with new.g6 on standard input. Its order may differ from weights14 because the stored weights follow batch completion order.

For Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, first build the Cert14, Masks14, Columns14, Average14, Just14, GraphCost and GraphLift14 modules in universal-cuts. In the pinned Mathlib environment run JOBS=2 bash checklean.sh. Ledger14 is independent and imports only Std. Routed14 and BothLists require the historical order-22 project, including Routed13 and FinishUni. Math Harness reviews apply to the recorded modules relative to imports. replays.json records the local Lean source and object hashes.
