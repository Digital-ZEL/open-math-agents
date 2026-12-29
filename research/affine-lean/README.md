# From a multiset identity to a Lean candidate

Use this exporter for finite arithmetic progressions whose first term and count are integer-affine functions of nonnegative integer parameters. Steps are fixed nonzero integers. Counts must be nonnegative everywhere, and fixed positive integer multiplicities are allowed.

Run `python3 -B affine_lean.py < example.json > Example.lean` in this folder. Inspect the statement and its variables. From a directory with Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and dependencies on LEAN_PATH, run

```bash
export LEAN_PATH="$PWD:$LEAN_PATH"
lean -DautoImplicit=false -o Example.olean Example.lean
leanchecker -v Example
printf 'import Example\n#print axioms ProgressionExport.affineLaw\n' | lean --stdin
```

The generator runs the exact identity decision first. A discrepancy produces a numerical counterexample on standard error and a nonzero exit code. It emits no theorem for a false formula. In the harness, `workflow affine-lean` returns a candidate source and its SHA-256, or a counterexample. The workflow does not run Lean. The input for `workflow affine-identity` can be reused after removing the optional independent and claim fields. The model field returned by `workflow affine-fit` is also a valid input.

For each progression, first and count list the constant and then one coefficient per parameter. An input with k parameters gives k natural number variables x0 through x(k−1). The generated theorem states equality after summing an arbitrary integer-valued test function over both sides. Taking point indicators gives equality of multiplicities. Negative steps stay negative in the statement. Include corresponding counts of zero when fitting an observation.

## Proof method

For stride d > 0 write Δd g(z) = g(z) − g(z+d). This operator is onto on integer-valued functions on the integers. The proof constructs a preimage by summing along the residue class on each side of zero. Take an antiderivative for each distinct absolute step. The difference operators commute. Put the matching one first for each sequence and telescope, using the backward rule for decreasing rows. Polynomial normalization cancels the remaining signed evaluations.

The Python decision uses one mixed-radix evaluation and weighted intersections. The generated Lean proof instead starts from the original rows and proves the identity by telescoping. It depends only on Mathlib and the Lean kernel. Generated files use the same declaration names and should be checked in separate modules, without importing multiple generated examples into the same environment. A large collection of distinct steps can cause exponential expression growth. Compilation failure leaves a candidate unverified.

The test archive includes all 25 cube labeling identities. Its manifest links each reviewed input to the generated text and the compiled object from the independent replay. These are direct kernel checks, separate from indexed library receipts. Each example covers its stated multiset identity. The geometric argument that identifies these lists with cube lines is in the [research note](https://github.com/Digital-ZEL/open-math-agents/pull/54).

## Reproducing the 36 checks

Run the first two commands in this folder. The generated source imports Mathlib. In the loop use a clean copy of the examples directory and a configured Lean installation. The Python checks compare input and source digests. The loop performs a fresh kernel replay.

```bash
set -euo pipefail
python3 -B test_affine_lean.py
python3 -B verify.py
cd examples
export LEAN_PATH="$PWD:$LEAN_PATH"
for f in *.lean
do
    m=${f%.lean}
    lean -DautoImplicit=false -o "$m.olean" "$f"
    leanchecker -v "$m"
done
```

The names A0 through A8 and B0 through B1 are regression inputs. Label1 through Label25 are the multiset laws extracted in order from the [cube construction](../odd-theta/README.md) using `job(seed,check_tiles())` in its audit.py. Check them independently under their own filenames. The object hashes record one particular build and can vary across environments.
