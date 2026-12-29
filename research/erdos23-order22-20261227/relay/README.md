# Erdős 23 at order 22 · Further exclusions at depth eleven

This package proves 326 additional depth-11 exclusions. The order-22 target remains conditional.

| Matrix order | Newly excluded | Depth-11 exclusions | External roots left |
| --- | ---: | ---: | ---: |
| 13 | 197 | 4692 | 82386 |
| 14 | 129 | 1881 | 92760 |

The exclusion column omits the 64 cut certificates. The Lean statements concern canonical triangle-free matrices in the two specified degree and edge ranges. At order 13 the covered list also includes 64 distinct roots handled by cut certificates. Depth-12 results from ordered14 are separate.

## Proof method

Mass.upper bounds the degree sum by twice the size of the edge set. At the last vertex, adding a neighborhood J can introduce at most |J| more edges. The new checker rejects a candidate whenever even that upper bound misses 18 edges. It checks only subsets of available columns, using the cardinality bound before testing independence. Relabeling hints must increase the actual prefix. An absent hint requires a separate rejection or recursion. Control.lean checks an example where empty hints fail.

IndexedRows uses a binary search tree to find permutation hints. A wrong hint must still pass the permutation test on the actual prefix. For block Front14B050, SplitRows divides the next neighborhood into codes 4, 8, 1032 and their complement. The joining proof checks that every code is covered.

Each numbered Front block proves a list of exclusions. Relay.lean joins those lists with Juniper and Laurel and checks distinctness. Relay14Coverage.coverage records the two lengths and their guarantees. Relay14Check.checked still takes two coverage checks and two certificate checks. The external counts come from subtracting verified roots from the earlier inventories. This arithmetic does not establish completeness of those inventories.

## Reproduction

Use Lean 4.33.1 and the prior research imports up to [Laurel](../laurel14/) on LEAN_PATH. The parent commit is 98a217ca62af245e7a667ddd9758f75f53f865d5. Build serially from a clean directory with bash replay.sh. The two JSON manifests are optional Math Harness checks relative to installed imports. A single review of Relay does not rebuild its imported blocks. The replay script checks each local module. Large blocks can require tens of GiB. A resource failure leaves the block unverified.

For an independent inventory audit run python3 audit.py . PRIOR . from this directory after placing the two remaining lists beside new13.txt and new14.txt. PRIOR should contain Erdos23-Juniper-remaining.txt, Erdos23-Laurel-remaining.txt and Erdos23-after-Laurel-queue.csv. Both lists and the queue belong to the separate inventory archive. The decimal masks require exact integer parsing.

## Separate order-13 proofs

After fixing the inputs to Relay, 2 more order-13 exclusions passed kernel replay. See supplement.json and theorem e0 in each named module. These are separate from the lengths in Relay14Coverage.coverage. The replay script includes them. Together the two batches cover 328 of 328 ranked cases, leaving 82384 supplied order-13 roots and 92,760 order-14 roots. The four obligations in Relay14Check.checked remain.

With the three inventory lists remaining13.txt, remaining14.txt and after13.txt from the archive in this directory, run python3 extra_audit.py . PRIOR to check both batches.
