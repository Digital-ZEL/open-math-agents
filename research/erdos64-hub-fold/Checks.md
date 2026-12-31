# Reproducing the finite checks

Run the following in this directory with Python 3.10 or later, g++ with C++17, bash and Lean 4.33.1 on PATH. No additional Lean library is needed.

```sh
bash run.sh quick
bash run.sh full
```

The quick mode includes the Lean file, Python tables, closure model tests and two 14-vertex smoke tests. The **full** mode compiles the same files, runs the complete 23-vertex searches in parallel and checks the final counts. Allow time for two CPU-intensive searches. The script prints the temporary directory used for binaries and logs. Check that the exit code is zero and the final line is "Both searches reproduced." Run without optimization flags that disable Python or C++ assertions.

## Two-terminal test

The proof of completeness of [fragments.cpp](fragments.cpp) is in [Fragments §1](Fragments.md). The default ranking processes the first deficient ordinary vertex. This program checks new cycles by looking for a path from one endpoint to the other of length one less than a forbidden power. The direct edge just added cannot be such a simple path. Terminal path sums are tested by recording lengths during a depth-first search.

The second implementation [audit.cpp](audit.cpp) picks a vertex with least remaining room after a four-cycle filter. The filter excludes endpoints of three-edge paths and the algorithm stops a branch when too few possible neighbours remain. This is safe because adding edges never destroys a path. Before adding a batch it excludes every reachable endpoint at distance 3, 7 or 15 **along a simple path**, regardless of shortest distance. It updates those exclusions after each old neighbour in a batch. Fresh leaves cannot close cycles. The search separately computes all terminal path lengths as a bit set and checks power sums by integer operations. Both programs allow the two terminal paths to coincide. They share the mathematical enumeration principle and differ in implementation, order and pruning.

| Computation | Observed result |
|---|---:|
| First search, cap 23, recursive visits | 313,040,821 |
| Second search, cap 23, recursive visits | 119,261,508 |
| Surviving candidate in either | None |

These are search-tree counts, not counts of nonisomorphic graphs. A surviving candidate would invalidate this finite step and require checking the candidate. Both searches include isolated terminals, which is useful when an attached component has no edge to a hub.

## Further checks

* [checks.py](checks.py) recomputes all state rows and compares the actual critical pairs of access sets to the Lean literals. It rebuilds one representative of each of 1,276 stored states and checks the end flags, exception counts, traversal weights and guaranteed lengths by direct path enumeration. Eight representatives have additional detour conflicts omitted by the necessary tests, as explained in Fragments §3. They remain in the table. The critical residue checks cover 504 positions.
* The same script checks 3,328 rational cases in the boundary inequalities, 272 neighbour group partitions and 185,976 modular changes. At q = 577/1000 and c = 2 the large-q pointwise estimate fails, demonstrating the need for the separate argument. Reversing a single path instead of constructing a second one fails the simplicity test.
* [closure.cpp](closure.cpp) tests the local rule from Routing §3 on all marked graphs on six vertices, with each marked vertex adjacent to a separate common target clique larger than six. Among 1,092,112 biconnected models, 4,848,240 edges on ordinary cycles passed the separator rule. All tested minimum closures for those edges had both ends live and at least three live vertices. Dropping the rule gave 4,526,520 failed closure checks. This is a finite model test.
* [routes.py](routes.py) checks the modular calculation with 16,393 short sequences of odd generators and 135 synthetic cyclic cost tables. The switches in these examples are planted. They do not prove the packing argument.
* The same script constructs the example of §7 on the base graph K₄,₄. It checks 16 edge-disjoint four-cycles through the common vertex and all 163 cuts on up to half the original groups. The infinite family uses the cited spectral theorem.

## Lean scope

```sh
lean -o HubFold.olean HubFold.lean
```

[HubFold.lean](HubFold.lean) proves the finite residue checks for the supplied critical rows, the geometric packing inequality for a list of multiplicities, the final apex example inequality, the route deficit margins, selected numerical bounds after clearing denominators, an implication about doubled parity and the small arithmetic steps in the reversible-edge proof. The two lists in Lean contain the full end sets for the ten weight-six and sixteen weight-twelve states. The proof evaluates the tests by kernel reduction. The right-hand residue offset 9m−2P differs from −2P−3m by a multiple of 6m.

The Math Harness manifest [HubFold.json](HubFold.json) and [receipt](receipt.json) refer to the named theorem HubFold.certificate. Where the runner is installed, put this directory on LEAN_PATH after building the module and run its command `lean-replay --reviewed HubFold.json`. The manual Lean command above is independent of that installation.

**Limits.** Lean does not certify the graph argument, the numerical estimates before the arithmetic reductions, the completeness of the generated state lists or the C++ searches. The graph proof needs independent review, particularly the local selection after pooled exclusions, the reservation and joining arguments, the reduction with one unlabelled site and the interpretation of the two-terminal computation.
