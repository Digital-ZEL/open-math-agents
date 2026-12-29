# Weighted prefix certificates at order 22

SweepTransfer.verified proves that the two tables have 133 and 52 entries respectively, with distinct edge sets within each order. For every matrix in the specified band that contains one of those edge sets, it constructs the original BaseCut.Weights certificate. This covers all extensions satisfying the band hypotheses.

SweepReduction.checked uses these certificates for the exact Erdős 23 H1 reduction. It still requires the two displayed checks over the computed pools. The theorem does not supply either family of remaining leaf certificates.

| Order | Previous external inventory | Newly handled by weights | Remaining |
| --- | ---: | ---: | ---: |
| 13 | 82,384 | 133 | 82,251 |
| 14 | 92,760 | 52 | 92,708 |

The counts reconcile the supplied files only. The prior 225-graph experiment concerns nine of these same prefixes. The weighted cases can have valid completions, so they are separate from exclusions. The two earlier supplemental order-13 exclusions now join Relay's original 326 in the updated reduction.

## Proof

Each row stores edges with the larger vertex first, two cuts, an upper price bound and a branching tree. At a split vertex, an independent set either omits it or avoids its neighbors. At a terminal node the remaining vertex set itself must meet the price bound. Monotonicity passes it to every subset. The proof does not require trusting the tree generator.

Edges crossing both cuts bound the remaining cost. The independently proved prefix inequality gives a strict bound in the single-edge convention. Symmetry and the absence of loops let Lean double the count for the original matrix definition. Assigning unit weight to each of the two distinct cuts gives the required inequality for every free set. The ordinary graph traversal uses this certificate as an alternative to finding a stored row.

The reduction skips exact depth-11 prefixes. The certificate theorem allows containment as well. A separate inventory audit finds no further matches by direct containment in the given labeling. Permuted containment was not searched.

## Reproduction

Use Lean 4.33.1 with the pinned earlier research imports from commit 203f93253d4b639459dc4ba3f2f2780ea0e38496 on LEAN_PATH. Include [PrefixCutBudget](../dense-pilot/), [SafePoolTransfer](../safe-pool/), [Relay and both supplemental blocks](../relay/) and their prerequisites. The inventory directory in the archive includes the preceding after13.txt and remaining14.txt. Run from sweep185.

```sh
set -e
sha256sum --quiet -c sources.sha256
python3 audit.py ../inventory
python3 negative.py ../inventory
python3 check_bounds.py ../inventory
export LEAN_PATH=".:$LEAN_PATH"
for name in SweepCertificate SweepReduction; do
  lean -DautoImplicit=false -o "$name.olean" "$name.lean"
  leanchecker -v "$name"
done
lean -DautoImplicit=false SweepControls.lean
```

The optional Math Harness manifests check each module relative to its imports. Build the certificate module first. The archive includes the two replay receipts. The independent audit checks the literal entries against decimal masks and cut witnesses. The controls reject a damaged tree, duplicated cuts and an understated bound.
