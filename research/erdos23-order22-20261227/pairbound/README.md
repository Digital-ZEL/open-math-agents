# Erdős 23 at order 22 · Kernel proofs for 1,469 impossible prefixes

At depth eleven, the [previous search](../descent/) found 3,189 cases with no child in the external census. Of those cases, 1,469 had no surviving child even when the screen received no permutation suggestions. This release proves that none of those 1,469 decoded prefixes can occur in a lexicographically maximal graph in its respective band.

| Target order | Joint bound | Direct walk | Distinct prefixes proved impossible | Remaining from the earlier empty list |
|---|---:|---:|---:|---:|
| 13 | 1,433 | 28 | 1,461 | 1,274 |
| 14 | 0 | 8 | 8 | 446 |

**Scope.** Certified.exclusions proves the two list sizes, absence of duplicate decoded prefixes in each list and nonexistence of any completion satisfying RangeTree.Peak. The order-13 graph has maximum degree at most 7 and 18 through 27 edges. The order-14 graph has maximum degree at most 6 and 18 through 28 edges. Both graphs must be triangle-free and maximally labeled in the project's lower-triangle order. The exclusion does not rule out arbitrary nonmaximal labelings.

Outside22.remaining removes exactly these listed exceptions from the two universal walk obligations. Both restricted obligations still require proof. The external census and its correspondence with formal enumeration remain separate. No new terminal cut rows are added. Erdős #23 remains open.

## Why the bound works

Suppose there are two unseen vertices. Write e for the number of visible edges, b for the number of available earlier vertices and α for the largest independent subset of those vertices. An earlier vertex is available if its column is still open and its degree is below the certified cap.

* If the last two vertices are nonadjacent, each has at most α visible neighbors. The final graph has at most e + 2α edges.
* If they are adjacent, triangle-freeness forbids any shared neighbor. They add at most b crossing edges and one internal edge.

For example, mask 27021735769441355 has e = 13, α = 2 and b = 3. Either choice gives at most 17 edges. The band requires at least 18. Joint.capacity proves the corresponding general degree-sum inequality for any number of unseen vertices, using the earlier reduced degree budget and Mantel bound when a hidden edge exists.

The independent Python scan of all 87,142 entries in eleven/kept11-13.txt finds exactly the same 1,433 masks. The triples (e, α, b) and counts appear in census.out after its summary line. For the other 36 cases, the kernel evaluates the entire restricted walk with an always-false terminal predicate. Descent.excluded then rules out a maximal completion.

## Reproduction

Build [descent](../descent/) and its dependencies with Lean 4.33.1 and the project's Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474. Include those modules on LEAN_PATH. From this directory run `bash replay.sh` with Python 3.10+ and assertions enabled. JOBS controls parallelism and defaults to three. Use JOBS=1 on memory-constrained machines. Keep the two earlier release folders as siblings.

The generated.txt manifest pins the generated files including 45 batches of bound checks and nine batches of direct walks. Each batch uses decide +kernel. The individual reviewed replay receipts check the named theorems relative to their imports. The counts receipt checks arithmetic only. Controls.lean includes prefix 3890152523, which must survive the bound and defeat the always-false walk at both orders.

The initial Joint.capacity review used module Joint. The historical order-22 dependencies already provide a different Joint module, so the identical source is published as PairCapacity.lean. InitialGate and InitialReview record the original module name. JointCapGate and JointCapReplay record the final name. CertifiedReplay repeats the aggregate check with the final imports. The replayed.out file lists the auxiliary modules replayed separately from the three named results.
