# Erdős 23 at order 22 · Excluding prefixes before looking for cuts

The same recursive test now works for any number of remaining vertices. On the two depth-eleven lists from [eleven](../eleven/), we checked every prefix that had no retained child in the earlier external census. This reproduces the earlier empty-branch counts using the restricted Lean walk. It adds no terminal certificates to the 66,072 in [ancestors](../ancestors/).

| Order | Original prefixes | Empty prefixes checked | Eligible next rows tried | Permutation suggestions | Prefixes with a retained child |
|---|---:|---:|---:|---:|---:|
| 13 | 87,142 | 2,735 | 22,800 | 10,426 | 84,407 |
| 14 | 94,641 | 454 | 3,004 | 2,225 | 94,187 |

The order-13 count with children includes the 64 previously studied prefixes. That leaves 84,343 other order-13 prefixes with children in this census. A surviving child can still have no completion.

## Proof

At each step the new neighbors must form an independent set of visible vertices with room for another incident edge. Frozen columns cannot gain a neighbor. Eligible.extend proves that this restricted generator contains the next row of every maximal labeling in the degree band. Descent.follow applies this fact inductively while preserving a passing screen. The base case tries the certificate before testing whether a terminal can be discarded.

* Descent.reach gives a relabeling with a validated row or a weighted cut certificate, assuming a successful restricted walk below every enumerated prefix at the chosen depth.
* Descent.excluded takes a single successful walk with the terminal predicate identically false. No maximal labeling in the band can then have that prefix. Other prefixes require no assumptions.
* Descent22.remaining applies the reduction at depth eleven with two steps at order 13 and three at order 14. The latter includes degree sum 56. The earlier order-13 table remains available. Both full walk hypotheses are open.

The reviewed Lean 4.33.1 replays check each named theorem relative to installed imports. The individual runs in dead.out are executable checks. No kernel proof identifying the external lists with the formal enumeration or evaluating all these walks is claimed. The unrestricted problem remains open.

## Reproduce

Use the imports of ancestors with its complete table, Base9 from [nine](../nine/), and Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474. Put the built modules and their dependencies on LEAN_PATH. Run `bash replay.sh` with Python 3.10+ and assertions enabled. For parallel runs use `lean --run Dead.lean i w` for every zero-based worker i below w. Pass all output paths to verify.py. Plain.lean and compare.py support the same split.

To recreate the two sample files in a scratch directory, run sample.py with three arguments in order. Supply the eleven source directory, ancestors/roots.out, and the directory with the regenerated kept12-13.actual and kept12-14.actual. Their SHA-256 values are 09fc1cad3ee50aa90eac04b34b03584ff700018390e91e59c953ce6fbff132c3 and ccd9cfb7b8d719645ab9302ee4c9162fc86a0872d20d0a06bc54deca873235ac respectively. The low 55 bits give the parent. Each sample ends with four live controls.

make.py constructs optional permutations that improve the labeling at depth twelve. The Lean screen checks each suggestion. dead.out gives order, prefix mask, number of eligible rows and number of suggested permutations. Live.lean accepts all leaves and then withholds exactly one reachable mask. All eight omission tests must detect the missing graph. These are traversal tests only. The separate counts receipt checks arithmetic identities only.

## Effect of skipping permutation suggestions

With empty hint lists, the depth-twelve screen alone leaves no child at 1,461 of the 2,735 selected order-13 prefixes and 8 of the 454 order-14 prefixes. The other 1,720 prefixes have 6,420 surviving children at that stage. They pass the complete exclusion test using suggestions. This comparison does not establish that the suggestions are necessary for deeper walks.

plain.out lists order, mask, eligible rows and surviving children without hints, including the eight controls. comparison.out reports order, selected count, immediate empty count and surviving children with controls excluded. The parallel run can also be compared line by line after numeric sorting by order and mask.
