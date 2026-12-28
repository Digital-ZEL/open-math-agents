# Erdős 23 · The 13-vertex test without preliminary filters

The computer-assisted check covers every graph6 record generated for a triangle-free graph on 13 vertices, with 18 through 27 edges and maximum degree at most seven. It allows **any eight independent attachment sets**, including empty sets, large sets and repeats. The objective includes the cost of the edge from each attachment vertex to the common pivot.

| Stage | Result |
|---|---:|
| nauty geng records | 18,838,128 |
| Certified by weighted independent cuts | 18,838,041 |
| Certified using general cuts | 87 |
| Unresolved records | 0 |

The check bypasses the previous moment, gap, local cover, degree-demand and family filters. Five of the 87 general-cut records lie outside the previous list of 82. Both runs with size-limited maximal attachments and with arbitrary maximal attachments left exactly the same 87 keys. The stronger run is the one audited here.

## Why the certificate works

For a base graph H, a cut S and an attachment J, put

    price(J,S) = min(|J ∩ S|, 1 + |J ∖ S|).
    cost(H,S) = twice the number of internal edges with endpoints on the same side.

A certificate is a finite set of cuts with positive integer weights satisfying, for every maximal independent M,

    sum w(S) [cost(H,S) + 16 price(M,S)] < 36 sum w(S).

Each independent J lies in a maximal one. Its price cannot be larger. Summing the inequalities for eight rows and dividing by eight gives a weighted mean below 36 for the doubled cost. Some cut therefore costs at most 17 undirected edges after each attached vertex is colored optimally. Independence of the cuts themselves is unnecessary. It only makes the first search cheaper.

BaseCut.lean and MaxCert.lean prove this argument for arbitrary dimensions and positive row counts. MoveBase.lean transports the label calculation to the pivot problem. BaseOnly.lean gives the alternative reduction for both dimensions. Routed13.lean connects the 13-vertex calculation to the earlier order-22 work while retaining the [previous reduction for 14 vertices](../universal-cuts/).

## Formal boundary

Routed13.remaining is a **conditional theorem**. For the set D of representative matrices, Covers asks for coverage up to a permutation. Checked asks for each representative to have a weighted certificate or match the 87-entry table. The actual generator and the large certificate audit remain external. The 87 individual table certificates were replayed in Lean, and the other outstanding premises concern the regular case and the remaining 14-vertex test. No solution of unrestricted order 22 or the general conjecture is claimed.

## Replay

Use Python 3.10+ with assertions enabled, g++ with C++17 and signed 128-bit integers, and nauty-geng 2.8.8. For just the table, run python3 verify87.py. For the complete audited calculation run bash reproduce.sh from this directory. Set GENG to the generator executable if needed. Ten shards run concurrently. The generator uses -tD7 13 18:27 i/10 and includes disconnected graphs. results.json stores raw shard SHA-256 hashes, histograms and counts. A different generator or floating-point trajectory can change intermediate hashes or weights. Investigate any mismatch before using a new run.

The search in audited.cpp uses cuts.cpp for simplex proposals. audit.hpp reconstructs each graph independently, lists maximal independent sets via pivoted clique recursion in the complement and sums exact signed 128-bit margins using direct edge counts. It checked 143,095,660 weighted terms across the first group of records and 321,077,971 maximal-set inequalities. Repeated cut terms, if any, can be combined by adding weights. negative.cpp tests a valid example, a nonpositive margin, zero weight, an invalid mask and an empty proposal. The 87 remaining keys use weights13 from full.cpp. Their 948 terms and 1,536 maximal masks are checked by generate.py and packed.py against the literal Lean table. The packed check rejects both a deleted maximal mask and a bad cut.

With Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, build BaseCut then MaxCert. To replay Bare87 and Apply87, use the Cert13, Masks13, Columns13, Average13, Just13, GraphCost and GraphLift13 modules supplied in the sibling universal-cuts directory. Run lean -DautoImplicit=false -o NAME.olean NAME.lean and leanchecker -v NAME for each module in dependency order. MoveBase, BaseOnly and Routed13 additionally require the historical project imports including AnyMove, Cut27 and FinishUni. The Math Harness receipts are scoped to their listed modules relative to local imports.
