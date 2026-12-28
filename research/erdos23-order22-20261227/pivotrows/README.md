# Erdős 23 at order 22 · All 3,189 listed empty prefixes

For every prefix in the external [empty-branch list](../descent/dead.out), this release proves in Lean that no maximal labeling in the stated band can start with that prefix. The earlier [pairbound](../pairbound/) result treated 1,469 of these cases. The new proofs account for the other 1,720.

| Graph order | Previously proved | All nonempty rows improved | Mixed checks | Distinct prefixes excluded |
|---|---:|---:|---:|---:|
| 13 | 1,461 | 191 | 1,083 | 2,735 |
| 14 | 8 | 253 | 193 | 454 |

**Scope.** AllRows.exclusions proves the two list lengths, distinctness of the decoded prefixes within each list and impossibility of a completion satisfying RangeTree.Peak. At order 13 the band requires a triangle-free graph with maximum degree at most 7 and 18 through 27 edges. At order 14 the maximum degree is 6 and there are 18 through 28 edges. In each case the lower-triangle key must be lexicographically maximal over all vertex permutations. A prefix ruled out in this order may occur in a different labeling.

PivotRows22.remaining exempts both lists from the order-22 walk obligations. Two universal checks still have to be proved. Comparing to the external depth-eleven census leaves 84,407 and 94,187 prefixes respectively. This comparison does not show that the executable census equals the theorem's enumeration for particular hint functions. No new terminal cut certificates are claimed. The unrestricted problem remains open.

## Exclusion method

1. Generate independent neighborhoods of the next vertex among the open, unsaturated columns. Eligible.extend ensures that the next row of every maximal completion is included.
2. An empty row separates the earlier and later vertices under maximal labeling. The earlier TailBound.capacity theorem bounds the remaining edges by Mantel's theorem. Each of these prefixes then falls below the 18-edge threshold.
3. For a nonempty row the Python search may supply swaps. PivotRows.beat constructs a permutation and checks that it stays inside the prefix and strictly improves the lower-triangle key. The lookup key and the Python search have no authority to discard a row.
4. MixedRows also tests the visible degree sum, remaining capacity and independent neighborhoods. TightRows adds the degree bound from the first vertex. WideRow checks neighborhoods before mapping them to edge sets in the largest case.

For example, order-13 prefix 18029796009785419 has only one nonempty choice. The next vertex joins vertex 10. Swapping positions (0,5), (4,9) and (8,10) gives a larger key. ControlRows checks that deleting the witness or substituting an identity permutation loses this exclusion. It also keeps a live control for both orders.

The separate integer audit covers 16,625 candidate rows for the 1,720 added prefixes. It checks 10,494 permutations, 4,411 nonempty rows excluded by bounds, and 1,720 empty rows. Together with the 9,179 earlier candidates these account for the original 25,804. The columns of audit.out are graph order, proof family, prefixes, candidate rows, improving permutations, swaps, and counts by first sufficient bound in the order independence, fork, joint and degree. These last columns describe the independent audit. The Lean predicates may test the bounds in a different order.

## Reproduction

Build pairbound and its dependencies using Lean 4.33.1 and Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474. Include the built modules on LEAN_PATH. Keep ancestors, eleven, descent and pairbound as sibling directories. From this directory run `bash replay.sh` with Python 3.10 or newer, assertions enabled, and GNU coreutils. JOBS defaults to three. Use one worker on memory-constrained machines.

select_rows.py regenerates proposed swaps. audit.py independently enumerates subsets, tests each relabeling and checks the numerical bounds. The generators construct 49 relabeling batches and 114 mixed batches. generated.txt pins the generated inputs and proofs. The kernel evaluates each concrete proposition using decide +kernel. The RowSplit binary predicates only separate lists after both sides have been checked. The final comparison uses ReadRows.lean to emit the proof's masks and table.py to check exact equality including multiplicity and graph order.

The Math Harness receipts cover individual named results relative to their imports. The arithmetic receipt covers the supplied identities. The original census, Python computations and table comparison are separate from the Lean theorems.

## Degree regression

The 17 rows classified as degree checks warrant separate attention. In DegreeControl.lean the prefix 2252910146750859 gains one vertex adjacent only to vertex 6. The visible graph then has 14 edges. Five vertices form an available independent set, but the final vertex has degree at most three. It can bring the total only to 17. The regression checks that the weaker predicate accepts this child and the strengthened predicate excludes it.
