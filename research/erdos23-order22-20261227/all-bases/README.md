# Erdős 23 · All triangle-free bases of orders 13 and 14

**Computer-assisted result.** Every triangle-free simple graph on 22 vertices with a vertex of degree seven or eight has a two-coloring with at most 17 monochromatic edges. No maximum degree assumption on the other vertices, saturation or minimum degree assumption is used. The finite enumeration is external. This result alone leaves graphs without a degree-seven or degree-eight vertex untreated.

## Why the base tests suffice

Fix a pivot of degree a in {7,8}. Its a neighbors form an independent set. Delete the pivot and those neighbors. The remaining graph H has n = 21 − a vertices. For each deleted neighbor its neighbors in H form an independent set J. Allow any a independent sets, with repetitions and empty sets allowed.

Give the pivot color zero and color a set S in H with color one. Write L(S) for the number of edges of H whose endpoints have the same color. Each deleted neighbor can be colored independently at cost

    f(J,S) = min(|J ∩ S|, 1 + |J ∖ S|).

The extra one charges its edge to the pivot. For every base with at least 18 edges the search found nonnegative integer weights of positive total such that, for every maximal independent set M,

    sum over S of w(S) [18 − L(S) − a f(M,S)] > 0.

For fixed S both arguments of the minimum are monotone in the attachment. Each J extends to a maximal M, so the same bound holds for J. Sum the a bounds for the given attachments and divide by a. The weighted average of L(S) plus the sum of their fees is strictly below 18. Some S costs at most 17. For fewer than 18 edges choose S empty and give every deleted neighbor color one. Relabeling preserves the inequality and the existence of a coloring.

## Census

The columns partition the triangle-free graph6 records up to isomorphism. The degree cap for the earlier searches was seven at order 13 and six at order 14.

| Base size | Fewer than 18 edges | Earlier capped 18–27 | Capped 28 at order 14 | Other denser capped | Above cap with at least 18 edges | Total |
|---|---:|---:|---:|---:|---:|---:|
| 13 | 1,674,004 | 18,838,128 | — | 219,161 | 65,709 | 20,797,002 |
| 14 | 4,038,869 | 387,874,004 | 20,690,289 | 19,910,539 | 35,357,668 | 467,871,369 |

The two totals give 488,668,371 records. The earlier [13-vertex](../base13/) and [14-vertex](../base14/) checks cover 406,712,132 of them. The new work covers 76,243,366 further records with at least 18 edges. The other 5,712,873 follow by the empty cut.

| New search | Records | Independent cuts sufficient | Passed after allowing general cuts |
|---|---:|---:|---:|
| Capped 13, at least 28 edges | 219,161 | 219,152 | 9 |
| Capped 14, exactly 28 edges | 20,690,289 | 20,660,342 | 29,947 |
| Capped 14, at least 29 edges | 19,910,539 | 19,861,929 | 48,610 |
| Above cap, order 13 | 65,709 | 65,709 | 0 |
| Above cap, order 14 | 35,357,668 | 35,356,938 | 730 |

The independent-cut stage verified 1,250,965,736 strict inequalities by integer arithmetic. For the other 79,296 records the separate weighted_cut.py checker verified 1,827,107 maximal-set inequalities. Minimum margin was one in 4,278 of those records. An empty-cut replacement and a missing maximal set are negative controls in packed.py. A failed proposal only rejects those weights.

## Reproduction

Use Python 3.10 or later with assertions enabled. Run bash verify.sh for the stored general-cut witnesses. This regenerates all Lean data modules and compares their source digests. Each weights file contains a graph6 key, a search stage and pairs of S-prefixed decimal masks and positive weights. Vertex zero uses the low bit. The direct Python audit enumerates independent sets in increasing label order. The packed checker covers all subsets by binary columns. The search proposes weights using floating point, then verifies every accepted inequality with integers. Independent-cut proposals are regenerated during a full search.

Use nauty-geng 2.8.8 on PATH, g++ with C++17 and bash for the full new search. Set GENG to the executable path if needed. Run JOBS=4 PROPOSE=1 bash reproduce.sh. It writes to a fresh temporary directory, compares every partition digest and reruns the general-cut proposals. Exact graph6 output and search proposals can depend on build and platform. The root handles 500 classes at 28 edges. The higher/dense directory covers 100 classes per order with explicit upper bound 45, automatically reduced to 42 by the generator. The wide directory recenses all triangle-free graphs in 20 and 250 classes and only solves the high-degree records. Class totals for earlier and dense searches are checked against this census. Use the linked earlier folders to regenerate the two prior computations.

In partitions.json the totals for band28 and upper13/14 are records, remaining after independent cuts, terms and comparisons. For whole13/14 they are total, low, prior, 28 at order 14, denser capped, high degree, remaining high degree, terms and comparisons. The per-class rows append digests. The earlier manifests are previous13.json and previous14.json. The supplied counts receipt verifies addition only.

## Formal verification boundary

Run JOBS=2 bash replay.sh with Lean 4.33.1, leanchecker and GNU coreutils for the general-cut batches. Budget several GB per worker. These standalone modules use Std. The kernel checks the encoded lists with Quick13.good and Quick14.good. List coverage and the prices use integer bit masks. The graph6 parser, nauty coverage and bulk independent-cut search remain external. The [two-tree reduction](../two-trees/) explains the remaining logical obligations. Neither a count match nor an external run closes those Lean obligations.

NewRows.certified asserts the combined length 79,296 and all four packed Boolean checks. kernel-replays.json lists SHA-256 digests of the generated source and the local Lean object for each of 828 batches and four concatenated tables. The generated source should match across hosts. Object files can be environment dependent. The reviewed aggregate checks the theorem against the rebuilt table imports. The complete portable replay regenerates and checks the individual batches before the aggregate.

For an optional end-to-end control, build the portable modules in the neighboring two-trees directory. With those modules on LEAN_PATH run lean controls/RootCases.lean. This traverses the nine-vertex tree from the root. The positive trial returns true and replacing a single cut by the empty cut returns false. The control is an executable example, separate from the two full proof obligations.
