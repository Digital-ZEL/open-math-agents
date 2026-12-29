# Erdős #23 at order 22 · Remaining depth-eleven masks

[Both22.remaining](../more13/Both22.lean) gives a conditional reduction. Two successful walks are still required. This folder reproduces the external comparison that accompanies the theorem.

| Order | External list | Earlier exclusions | Deeper exclusions | Covered by cut rows | Remaining |
|---|---:|---:|---:|---:|---:|
| 13 | 87,142 | 2,735 | 512 | 64 | 83,831 |
| 14 | 94,641 | 454 | 1,024 | 0 | 93,163 |

The lists use lower-triangle masks on eleven vertices. Edge (i,j) with i greater than j has bit index i(i−1)/2+j. The covered column counts prefixes whose maximal completions in the band have certified rows. Zero here means no such group was subtracted on the order-14 side of this comparison. A remaining mask need not have a valid completion. The external enumeration has not been proved equal to a Lean enumeration with arbitrary hints.

## Reproduce the comparison

Use Python 3.10 or later in this directory with the sibling releases on the same branch. The output directory must be new.

    sha256sum --quiet -c sources.sha256
    python3 -B test_remaining.py
    python3 -B remaining.py --write residual | cmp - counts.json
    sha256sum residual/*.txt

The output files contain sorted decimal masks, one per line with a final newline. counts.json pins both SHA-256 digests. The script rejects repeated masks, overlapping groups, unknown masks and disagreement between the ten batches of covered roots and the ancestors inventory. It checks data membership only. To check the proofs, follow the individual replay instructions.

## Proof references

- [Eleven](../eleven/) supplies the two starting lists. [Descent](../descent/) lists the older exclusions, proved in [pivotrows](../pivotrows/).
- [Roots64](../roots64/) covers the 64 selected order-13 branches with 2,318 distinct parents and 66,072 distinct terminal masks. It reuses the terminal certificates in [ancestors](../ancestors/).
- [Deeper14](../deeper14/), [wide14](../wide14/) and [horizon14](../horizon14/) contribute 64, 448 and 512 additional order-14 exclusions. HorizonUnion.exclusions proves the new total of 1,478.
- [More13](../more13/) adds 512 exclusions at order 13. CompletePrefixes.coverage proves that the order-13 list has 3,311 distinct decoded entries and that each maximal completion in the band has a valid row.
