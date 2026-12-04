# Erdős 23: C5 blow-up research certificates

These Lean modules check eleven finite averaging certificates for dense blow-ups
of the five-cycle on ten labeled vertices. The pattern theorem covers positive
cyclic block sizes summing to ten with at least eighteen edges, up to dihedral
symmetry. For each representative record, `c5_good_cut` gives a cut of mixed
cost at most 17 when the independent-set multiplicities sum to 11.

The modules do **not** prove the full Erdős 23 conjecture. In particular, the
transport of certificates from an arbitrary relabeling to the representative
edge lists has not been formalized. The connection to the 22-vertex target and
the remaining graph cases also require proof. This directory is research
material, not an Open Math Agents `proofs/` submission.

The certificate core deliberately excludes three unrelated fallback records
from the local working copy. All five modules use `decide` for finite claims;
none use `sorry`, `admit`, or `native_decide`.

To verify with a built formal-conjectures checkout and matching Lean 4.33.1
toolchain:

```sh
OMA_FC=/path/to/formal-conjectures \
LEAN_TOOLBIN=/path/to/lean-4.33.1/bin \
python3 research/erdos23-c5/verify.py
```

The script compiles each module to an `.olean` and runs `leanchecker` over all
five modules. Generated `.olean` files are local build products.
