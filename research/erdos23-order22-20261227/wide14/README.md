# Erdős #23 at order 22 · 966 order-14 exclusions

This release extends [deeper14](../deeper14/) by 448 distinct order-14 prefixes. Each has a retained child in the external depth-twelve list. The Lean checker follows up to three additional rows and proves that no maximal completion satisfies the required band. See [DeepRows](../deeper14/) for the recursive test.

## Combined coverage

United64.coverage proves both decoded list sizes and distinctness. It also proves the corresponding claims for every prefix in each list.

| Order | Distinct prefixes | Conclusion under the maximal labeling and band assumptions |
|---|---:|---|
| 13 | 2,799 | 2,735 impossible and [64 covered](../roots64/) by a valid row |
| 14 | 966 | 454 earlier exclusions and 512 deeper ones, all impossible |

Both orders require triangle-free graphs and lexicographically maximal lower triangles. Order 13 has degree at most seven and 18 through 27 edges. Order 14 has degree at most six and 18 through 28 edges. A coverage proof gives a row whenever a completion exists.

PrefixUnion.same relates the 55-bit prefix decoder to full graph decoding. PrefixUnion.join then uses injectivity on that range and checks that the selected masks are disjoint from the older exclusions. DecodeControls shows why the width matters. The first bit beyond the prefix is invisible to Joint.unpack but visible to LiveBranch.unpack.

Unified22.remaining accepts both lists as exemptions from the remaining walks. Both walks and the unrestricted problem are open. The external depth-eleven comparison leaves 84,343 order-13 and 93,675 order-14 prefixes. These lists do not establish the output of a Lean enumeration with arbitrary hints.

## Independent check

Across all 512 deeper prefixes, audit14.py scans 16,953,344 subsets and finds 12,878 eligible rows. It rejects 2,877 by the empty-row bound, 2,351 by a direct permutation comparison and 5,285 by the edge range. The remaining 2,365 descend another level. The counts describe this audit. The Lean proof independently checks the actual edge sets.

## Reproduction

Use the sibling releases on this branch. Build roots64, deeper14 and all dependencies, including the full order-22 imports. Run depth12.sh in eleven to produce kept12-14.actual. Include the compiled modules on LEAN_PATH and run bash replay.sh with Lean 4.33.1, Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, Python 3.10+ with assertions and GNU coreutils. JOBS defaults to two.

cases.json contains the new masks and hints in the [deeper14 format](../deeper14/). gen.py and collect.py rebuild the proof inputs pinned by generated.txt. The Math Harness arithmetic receipt checks the supplied identities. Reviewed replay receipts apply to their named modules relative to installed imports.
