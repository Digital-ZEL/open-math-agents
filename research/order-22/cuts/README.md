# The 22-vertex triangle-free cut bound

**Digital-ZEL research record, December 12, 2026**

## Claim and verification boundary

For a simple triangle-free graph on 22 vertices, one can delete at most **17 edges** to obtain a bipartite graph. Equivalently, there is a two-coloring with at most 17 monochromatic edges. The Lean formulations count both orientations, giving 34. The statement is a finite subproblem in a reduction of [Erdős 23](https://www.erdosproblems.com/23), whose general question concerns every order 5n.

The evidence is a **computer-assisted argument**. The search assumes the completeness of nauty geng and correctness of the external programs. The graph search has no end-to-end Lean certificate. A formal proof of the exhaustive search, a novelty check, and external mathematical review remain outstanding. The [public reduction](https://github.com/lefttosolve2/open-math-agents/pull/272597) has a [passing hosted check](https://github.com/lefttosolve2/open-math-agents/actions/runs/48996434090). The public check covers only the reduction.

## Reduction to a maximal graph

Enlarge the graph to a maximal triangle-free graph on the same vertices. Any coloring loses at most as many edges on the original graph as on its enlargement. All degrees below refer to the **enlarged graph**. In particular, this argument never assumes a maximum-degree cap survives enlargement. In a maximal triangle-free graph every nonedge has a common neighbor, since otherwise the missing edge could be added safely.

The [standalone proof](high/) covers maximum degrees at most 5 and at least 11 in Lean. See Low.degreeFiveBound and Scope.bothEnds. The same package contains the external integer computation for degrees 8–10, covering 19,946,855 remainders without a minimum-degree restriction. The present work treats degrees 6 and 7.

Bridge.reduction formalizes the reduction to the stated middle cases on a 22-element subset of Fin 25. It takes Bridge.Middle as a premise. Relabeling any 22 vertices as such a subset and leaving other vertices isolated preserves the graph. PivotCover proves structural conditions needed in the search. Scalar verifies specific arithmetic steps. The coverage and the argument for minimum degree three below remain outside Lean.

## When a vertex has at most three neighbors

A vertex of degree δ reaches at most 1 + δd vertices within two steps at maximum degree d. Every vertex must be reached. Thus if d ≤ 7 and δ ≤ 3, equality holds, δ = 3 and d = 7. Call this vertex u, its neighbors a,b,c, and their other neighbors X,Y,Z respectively. Equality partitions the other 18 vertices into three sets of six. Each is independent. Vertices in a group have no other neighbors among u,a,b,c.

**Counting the exceptional vertices.** Call a vertex of X balanced if it sees three vertices in each of Y and Z. Define balance in the other two groups cyclically. Color Y and Z uniformly in opposite colors, and b,c opposite their groups. Try both colors for a, and choose each vertex of X independently to minimize its cost. Color u against the majority of a,b,c for a cost of one. If the two degrees of an X vertex into Y and Z are i and j, its cost summed over the two trials is

    f(i,j) = min(i,j+1) + min(j,i+1).

Assume for a contradiction every cut costs at least 18. Then the sum of f over X is at least 34. Since i+j ≤ 6, we have f ≤ 6 with equality precisely at (3,3). Thus at most two vertices are unbalanced. Each has f ≥ 4, so each individual degree lies between 2 and 4. These statements hold for every group.

**A split from one balanced vertex.** Choose a balanced x in X. Write B in Y and C in Z for its neighborhoods, each of size three. Write B′ and C′ for their respective complements in the two groups. No edge joins B to C. Let k count the edges joining B′ to C′. In the Y–Z graph the sum of degrees on B′ and C′ minus the sum on B and C is 2k. Subtracting three from each degree leaves this difference unchanged. Each of Y and Z has at most two deviations, of magnitude at most one, so 2k ≤ 4.

**All balanced vertices align.** For another balanced vertex in X let i,j be the numbers of its neighbors in B,C. If i is positive, a neighbor in B needs at least two neighbors in C′, none adjacent to the chosen vertex. Hence j ≥ 2. Symmetrically j positive forces i ≥ 2. If j < 3, the i selected vertices of B all miss a vertex of C′ and have degree at most two into Z. At most two such exceptions are possible. Likewise i < 3 implies j ≤ 2. This leaves (0,0), (3,3), and (2,2).

In the last case two vertices in B and two in C are already unbalanced. Every vertex in B′ and C′ must therefore be balanced. The selected vertex in C′ misses the two selected vertices in B, so it has at least two edges into B′. The selected vertex in B′ likewise has at least two edges into C′. Those two lists share at most one edge, forcing k ≥ 3, a contradiction.

**The final cut.** Give B and C one color and B′ and C′ the other. This costs k ≤ 2 inside Y and Z taken together. Vertices b and c each cost three and u costs at most one. Try both colors for a again. For each balanced X vertex all six other neighbors now have the same color, so its total cost across both trials is one. Each unbalanced vertex contributes at most six. If there are r ≤ 2 unbalanced vertices, the combined cost is at most 6−r+6r ≤ 16. One orientation therefore costs at most eight on X. The total is at most 2+6+1+8 = 17, a contradiction. The separate degree3.py check enumerates 3,160 labeled matrices consistent with the necessary local conditions and confirms a sufficient bound. The argument above does not need that enumeration.

## Search when every vertex has at least four neighbors

Fix a pivot v of maximum degree d in {6,7}. Its neighborhood N is independent. The remainder T outside the closed neighborhood has 21−d vertices. If T has at most 17 edges, put N on one side and everything else on the other. Otherwise consider each j in N and let J be its neighbors in T.

1. Each J is independent. For x in T outside J, the nonedge jx has a common neighbor. That neighbor cannot be v or in N, so J dominates T and is maximal independent. Its size is between 3 and d−1.
2. Every x in T belongs to at least one J by the nonedge vx. It belongs to at most d−deg_T(x) of them. Thus the maximum degree in T is at most d−1.
3. Every nonadjacent pair in T with no common neighbor inside T must occur together in some J. For x of internal degree d−1 there is only one available J containing x. All such partners of x must fit with x inside this independent set.
4. Those are necessary conditions. The search may include spurious multisets. Including them makes the verification stronger.

Give v color zero. For S in T assigned color one, let u(S) count monochromatic edges inside T. The cost is exactly

    u(S) + Σⱼ q(S,Jⱼ),      q(S,J) = min(|S ∩ J|, 1 + |J ∖ S|).

The extra one accounts for v. Each neighbor can take its cheaper color independently. For independent S the internal cost is the number of edges in T minus the sum of degrees on S.

## Why the program covers the cases

The generator enumerates triangle-free remainders up to isomorphism, with maximum degree 6 on 14 vertices and 5 on 15 vertices. The lower edge count is 18 and upper counts are 42 and 37 by the degree sum. All tests are invariant under relabeling in their mathematical conclusion. Candidate selection may depend on labels.

The first pass enumerates maximal independent sets by pivoted clique search in the complement. The pending and excluded sets must both be empty at a maximal leaf. A maximal extension must contain the pivot or a vertex adjacent to it in T. This gives the branch set. The only accepted attachments have the size restrictions above.

The first shortcut tests a list of cuts. If, for every allowed type J, the sum of u(S)+d q(S,J) over the list is strictly below 18 times the list length, summing over the d actual attachments and dividing by d proves that some cut costs at most 17 by integrality. Integer weights guide selection only. The verdict uses the exact sums.

If this fails, branch on an unmet vertex or pair requirement. In each possible completion some remaining type covers it. Take the earliest such type in the branch order. Exclude previously considered alternatives for that requirement, retain the chosen type for repetition, and remove types meeting a saturated capacity. When no requirement remains, branch over all remaining types in the same way. This visits every feasible multiset up to ordering. A branch is safe if no completion is feasible or one cut already succeeds even charging every remaining slot its worst possible fee. The fee never exceeds three. At a full assignment, the code tries other cuts and can enumerate every subset. A first-pass limit or failure emits the entire graph for rechecking.

The second pass starts from the graph alone. It enumerates independent dominating sets by inclusion and exclusion, uses wider type sets, and has no node limit. It exhausts cuts when needed. Every spilled graph must pass. The driver requires all 256 generator classes, reconciles every generation count and category total, checks the spill rows, and fails on an unresolved result. The two programs also agreed on a diagnostic sample of 20,000 graphs and rejected zero loss for a saturated 7-regular test graph. These checks do not independently regenerate the full classification.
## Results of the search

| Maximum degree | Vertices in T | Generator classes | Remainders checked | Sent to second program | Unresolved |
|---|---:|---:|---:|---:|---:|
| 6 | 15 | 128 | 5,746,683,318 | 384 | 0 |
| 7 | 14 | 128 | 428,474,832 | 71,033 | 0 |
| **Total** | | **256** | **6,175,158,150** | **71,417** | **0** |

These count graphs on the remainder up to isomorphism, not graphs on 22 labeled vertices. The second pass explored 497,143,960 search nodes. A clean replay of the spill rows reproduced the complete JSON report byte for byte. The second pass and sample checks do not constitute an independent exhaustive replay of the fast path. The conditional argument for all 22-vertex graphs combines this search, the small-degree argument, and the first package.

## Reproduction

Run the following commands from this directory on Linux. Use Python 3.11 or later, Bash, GNU tools and GNU C++17. Full generation needs nauty 2.8.8 with its shared libraries. The recorded machine was ARM64. The quick replay uses the supplied first-pass logs. It does not regenerate every graph.

```bash
sha256sum -c SHA256SUMS
bash degree6-7/replay.sh quick
GENG=/path/to/nauty-geng JOBS=9 RECOUNT=1 bash degree6-7/replay.sh full
GENG=/path/to/nauty-geng bash degree8-10/replay.sh
```

The two search scripts use disposable directories. The quick wrapper passed from a clean directory. A count-only run on order 14 and a second partition of order 15 into 61 classes gave the same totals as the 128-class runs. Both use nauty, so this checks partitioning and counting only. To compare shard fingerprints use the recorded generator release and ordering. The program pass.cpp is the primary filter, branch.inc and extra.inc contain its recursive search and cut tests, and finish.cpp is the fallback. See checks/verified.json for the shard totals and spill hashes. In order, the ten count columns are unused, forced-neighbor contradiction, uncovered vertex, one cut, two cuts, three or four cuts, unfillable pair, recursive resolution, unused, and spill. The program close.py checks the accounting. The archive contains generator logs with the executable path shortened for privacy. The two separate matrix generators are degree3.py and check_matrix.py.

For Lean, set P to the absolute path of the high directory. From the [pinned Mathlib environment](../README.md) run `lake env bash "$P/replay.sh"`. The [low-vertex argument](../criteria/LowVertex.lean) has its own [replay instructions](../criteria/).

The interactive Explore-22.html uses saved optima from the local math harness and counts edges in the browser. Click a vertex to flip it. The exported JSON is a witness for a single graph. It does not prove the optimum independently. No network or account is needed for the demo.


## A reusable example

To run the graph solver on a single example, use

```bash
python3 solver/triangle_cut.py solver/circulant.json
```

The input is a graph on 22 vertices with 88 edges. Every single neighborhood cut loses 24. The exact solver returns 16 uncut edges, a maximum cut of 72, and the vertex colors. The harness matched independent brute force on all 439 labeled triangle-free graphs of orders one through five and on 120 random test inputs of orders six through eleven. It also rejected triangle-containing and malformed inputs. This test supports the workflow on supplied graphs. It does not certify the separate C++ searches.
