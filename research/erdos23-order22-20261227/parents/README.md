# Order 22 · Certificates below 79 order-13 parents

The [aligned](../aligned/) package verified 87 special rows with 79 distinct depth-twelve parents. This package supplies a checked weighted-cut row for **every one of the 3,045 children in the external census of those parents**. The two next examples, 47274877929064957003 and 50156899663717270603, each have one prior listed child and three additional children.

## Proof boundary

Each Group module proves validity of a block of at most 96 records using Lean kernel reduction. Census79.verified joins all 32 proofs, checks the length and proves the masks are distinct via a linear scan with a strictly increasing lower bound. Each record passes Quick13.good and agrees on every ordered vertex pair with the graph decoded from its mask. As in eleven, the bit for i > j is i(i−1)/2+j.

Dispatch79 uses a binary search on those masks. A returned position is a suggestion. The verifier fetches the corresponding checked row and compares the entire adjacency matrix. Dispatch79.safe proves soundness even with an arbitrary proposed position. Dispatch79.remaining permits this lookup at order 13 and the ordinary weighted cut fallback. Both complete depth-eleven walk hypotheses remain open. Neither the table theorem nor the executable checks prove that the whole search reaches precisely this set of parents.

## Why the full attachment check matters

The earlier cut search in base13/cuts.cpp restricts its constraints to maximal independent sets of sizes three through seven at order 13. Of its proposals on these graphs, 23 fail when tested on every independent attachment. For example, the proposal for mask 505460759067657291 has margin −74 at attachment mask 254. It extends to the eight-vertex maximal set 4350. For each of the 23 saved failures the minimizing attachment extends to exactly one maximal set, of size eight. The replacement for this example has minimum margin 18. The counterexamples concern these particular proposals. They do not invalidate the earlier 87 verified rows.

The accepted proposals come from base13/full.cpp, which includes every maximal independent set. Its floating-point search supplies integer weights. Python independently visits all independent subsets and evaluates each sum with integers. The 3,045 graphs have 32,711 weighted cut entries and 786,708 independent attachments including empty ones. The minimum margin is one, attained as the minimum on 138 graphs.

Each line of margins.out or counterexamples.out gives graph mask, cut count, attachment count, minimum margin, and an attaining attachment. The margin is the weighted sum over cuts S of 18 minus the number of monochromatic edges minus eight times the smaller of |T ∩ S| and 1 + |T ∖ S|, for attachment T. Only proposals.out supplies rows to the proofs. The 23 entries of rejected.out are negative tests. The counts receipt checks grouped subtotals and partition identities.

## Reproduce

Use Lean 4.33.1, Python 3.10+ with assertions, GNU coreutils and a C++17 compiler supporting 128-bit integers. Start with the sibling directories from this branch. Run the commands in this directory.

1. Run the standalone replay in aligned first. Then run bash replay.sh here. It regenerates the rows from proposals.out, checks their source hashes, reproduces both margin files, builds the group modules and runs leanchecker on them and Census79.verified. Set JOBS to adjust concurrency. Each group imports the standalone aligned build.
2. Run bash origins.sh to regenerate the graph6 records from eleven/Terminal.cpp and the parent list. It compares the ordered records, reruns full.cpp and checks each newly proposed margin. Floating-point proposal choices can depend on the platform.
3. For the project bridge, use Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474 and build OpenEnd and Outside87 as in aligned. Include all their dependencies and Base9 on LEAN_PATH. Run bash bridge.sh. This replays Dispatch79, then tests each key and a modified matrix that preserves the key. Three workers run each walk implementation. Indexed uses an empty fallback proposal. Walk79 uses the 87-row table and ordinary cuts for the remaining 2,958 children. Both compare every child mask and per-parent count. Symmetry hints are used only on the last extension.

The reviewed replay receipts are relative to imports. The individual group proofs have their own leanchecker step in replay.sh. The two walk runs are executable tests, separate from the kernel proofs. The remaining order-13 parents and order-14 search are outside this package.
