# Erdős 23 · Uniform cuts for the surviving bases on 13 and 14 vertices

For **each listed base** there is a cut costing at most 17 monochromatic edges after attaching any eight independent rows on 13 vertices or any seven independent rows on 14 vertices. The cut can depend on the rows. They may repeat, may be empty and need no degree, domination or saturation conditions. Nine of the 14-vertex bases admit the stronger bound of 16 under these same conditions.

This removes the need to enumerate the final attachment families on the [previous residual lists](../residual-tests/). The number of 22-vertex instances covered is **not** the number of base records. Also, the new and historical tables can overlap. The counts below are distinct graph6 strings within each new list.

| Base size | Graph records | Maximal independent masks | Weighted cut terms |
|---|---:|---:|---:|
| 13 | 82 | 1,500 | 922 |
| 14 | 19,569 | 520,392 | 282,716 |

## The inequality

Color the pivot outside S, where S is the set of base vertices given the opposite color. Let L(S) count the monochromatic edges inside the base. An attached vertex has neighbors J in the base and one edge to the pivot. Coloring it optimally costs

    f(J,S) = min(|J ∩ S|, 1 + |J ∖ S|).

In particular, a three-element J contained in S costs one. The edge back to the pivot matters. Attached vertices have no edges between them, so the costs add.

For a = 21 − n rows, the certificate gives positive integer weights w(S) on a short list of cuts, which need not be independent. With B = 18, check for every maximal independent M that

    ∑_S w(S) [ L(S) + a f(M,S) ] < B ∑_S w(S).

Both arguments of the minimum are monotone in M under inclusion. The inequality therefore holds for every independent J. Add it for the a rows, including repeats, and divide by a. The weighted mean of the total cost is strictly below B. Some cut has integer cost at most B − 1. Nine records pass with B = 17. This last count describes the stored weights and does not rule out stronger certificates elsewhere.

## Formal scope

The public Lean sources use Lean 4.33.1 and Mathlib commit 0df444a360eaa60ab8c11dca51a86af692955474. The portable statements are in Applications13.lean, Applications14.lean and NineBetter.lean. GraphCost.loss counts each internal edge once in an arbitrary linear order. The row index type is separate from the vertex type. The graph on the base must agree with a listed adjacency matrix under a bijection.

The checker covers every mask by proving it contains an edge or is a subset of a stored mask. Columns and Just justify the packed bit operations against direct definitions. Average proves the weighted argument. The generated tables use kernel reduction. The proof does not trust the floating-point search, the maximal-set generator or its interpretation of graph6.

CoverUni.lean and FinishUni.lean additionally use the historical order-22 project, including Cut27 and LiftRow. They are separate from the portable build. UniformCover.remaining reduces the specific H1 to the regular case and the two tests outside both the historical and new tables. Proving that graph generation and earlier filters cover those remaining inputs, and formalizing the regular computation, are still open. This is a conditional reduction. Neither unrestricted order 22 nor the general conjecture follows here.

## Reproduction

From this directory use Python 3.10 or later with assertions enabled.

    python3 generate.py
    python3 independent.py
    python3 strength.py
    python3 families.py ../residual-tests

The last command uses the previous families.txt and extra.txt. It checks all 744 families, including 144 with repeated rows. The packed check reconstructs adjacency directly from graph6 and tests coverage of all masks without the maximal-clique algorithm. It rejects removing a maximal set and replacing the cut list by the empty-side cut on the first record of each size.

For a complete portable proof replay use a fresh directory containing this release with Lean, leanchecker and the pinned Mathlib environment on the path. Run the following from that directory, or invoke it through lake env in the Mathlib project with the working directory set to this release.

    JOBS=2 bash replay.sh

This regenerates the large Lean literals from weights13 and weights14, checks the source hashes, compiles the support modules and replays the batches and graph results. Allow several GB of disk and substantial time. The build can resume completed batches with matching source and object hashes. Use a clean directory after changing imports. The generated sources are represented by their generators and digests. The historical import hashes are in imports.json. Local replay hashes are in replays.json. Binary hashes can be platform dependent. Math Harness manifests and receipts record their precise scope relative to imports.

To repeat the optional search, compile full.cpp with g++ -std=c++17 -O3 and run it with case13 or all14 on standard input. Each output line contains a graph6 key, search stage, then alternating cut masks prefixed by S and weights. Different floating-point trajectories can change the weights. The included weights suffice for replay. The base lists were taken before the last family search in the preceding residual tests. For an exact comparison of generator runs, collect the sorted retained lines at the point where search.py reads the retained file in each shard, combining stages fourteen and top for all14. A different filter trajectory requires a new coverage comparison.
