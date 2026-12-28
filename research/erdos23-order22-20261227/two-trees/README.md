# Erdős 23 · Two finite tests at order 22

The Lean reduction now has two remaining finite tests for the specific H1 in the order-22 branch. In [the previous version](../orderly/), the 14-vertex tree ended at 27 edges and required a separate regular-graph result. TwoTrees.remaining includes the 28-edge layer in the larger test. Both tests still require proof. This is a conditional reduction.

| Base | Number of independent attachments | Maximum base degree | Ordinary base edges | Sum of degrees |
|---|---:|---:|---:|---:|
| 13 | 8 | 7 | 18–27 | 36–54 |
| 14 | 7 | 6 | 18–28 | 36–56 |

RangeTree.complete generalizes canonical coverage to an inclusive interval for the sum of degrees. It retains the previous generator, permutation tests and incidence bound. For a partial graph with r vertices still to be added and degree cap a−1, future edges increase the sum of degrees by at most 2r(a−1). Any triangle-free base satisfying the input constraints appears up to relabeling.

ProofLeaves.reach connects those representatives to weighted cuts. For each generated leaf a proposer may choose a permutation. It may then supply a checked packed certificate on the relabeled graph or cuts and natural weights for the [branching checker](../branchcut/). TwoTrees.seven invokes the existing degree-seven pivot argument through Band28.seven. TwoTrees.eight retains the earlier separate proof at 28 edges for degree eight. TwoTrees.remaining combines these with the existing degree-six proof.

## Executable interface

TwoBooleans.remaining reduces the same H1 to two Boolean equalities, parameterized by arbitrary proposal functions and lists of symmetry tests. The proof checks each packed row's adjacency bits against the actual graph and verifies its cut inequalities. An invalid lookup falls back to the branching test. The proposer itself need not be trusted. No proposal functions have yet been verified for the entire two target runs.

WalkLeaves.split_at allows the tree to be checked in disjoint tasks by prefix. Each task checks the continuations of its assigned prefix. The logical equivalence requires all generated prefixes at the split. The recursive walk filters the children locally. WalkLeaves.checked proves that a passing walk supplies the required leaf hypothesis. ScanLeaves gives a separate check by counting failures in the materialized set of leaves.

Prefer walk or misses for computation. In ProofLeaves.run the typeclass for the bounded universal quantifier selected a Fintype enumeration over arbitrary edge sets. Its logical statement is correct, but the evaluation grew prohibitively expensive. A full scan of the generated leaves avoids that enumeration. The scan with the degree cap five and range zero to twenty at order five found all 388 labeled triangle-free graphs. The empty cut with unit weight gave zero failures. Zero weights gave 388 failures. The example consisting of a complete 5-by-5 bipartite graph and a four-vertex path has sum of degrees 56 and passes exactly the wider of the two upper bounds.

## Another reduction with fewer graph restrictions

OpenPivot.pivot needs no maximum degree, saturation or minimum degree condition on the other vertices. It deletes the chosen pivot and its neighbors, then applies the general cut inequality with arbitrary independent attachments. Across.anyPivot specializes the result to a vertex of degree seven or eight. Across.remaining shows how the larger tests also imply H1. For this route both trees cover every triangle-free base of the relevant order with at least 18 edges. The two corresponding premises are stronger than those in TwoTrees.remaining.

The [all-bases computation](../all-bases/) is external evidence. It does not formally match nauty representatives with every leaf of the Lean trees. Repeated representatives and differing vertex labels must be accounted for.

## Reproduction

Use Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. Run bash replay.sh in the pinned Mathlib environment with Python 3.10 or later. The script builds the twelve portable modules and runs controls. The nine-vertex test uses the same 18–27 edge and maximum degree six restrictions as the earlier small execution. An independent Python search checks all independent attachments for each proposed cut.

The historical project bridges TwoTrees, TwoBooleans, OpenPivot and Across additionally use the order-22 project imports, including Routed13, Seven28 and MoveBase, on LEAN_PATH. Build them in that order. The reviewed receipts check individual theorem statements relative to their imports. Check the explicit hypotheses in each receipt. No full-library replay is claimed.

For the fast split regression, BranchControl checks seven depth-three nodes at order five. They lead to 388 leaves. Damaging the proposal for the empty leaf changes the number of failing nodes from zero to one and flips the root verdict. LastRow starts with the six distinct order-eight prefixes represented by the twelve earlier nine-vertex outputs. It regenerates exactly those twelve labeled graphs as final children. Damaging one proposal gives one failed leaf in one failed subtree. This last-row control alone does not prove that the six prefixes exhaust the entire tree.
