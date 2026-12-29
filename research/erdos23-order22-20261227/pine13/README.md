# Erdős #23 at order 22 · 128 further order-13 exclusions

Pine22.remaining combines 3951 order-13 exemptions with 1598 distinct impossible order-14 prefixes. Both general walks remain open. Refined22.remaining also permits the intersection test at each recursive step. Refined.reuse preserves successful earlier walks.

PineUnion.exclusions checks disjointness with MapleUnion by evaluating a binary decision tree on both the old and the new lists. Only the Boolean answers on those lists matter. Lean also checks the decoded prefixes for duplicates. The order-13 exemptions include 64 prefixes covered by cut rows. The others are impossible in the order-13 band. All order-14 exemptions are exclusions.

## Evidence

The [recursive checker](../deeper14/) tests actual eligible rows against relabelings, the empty-row inequality and edge limits. cases.json uses the deeper14 format. The independent audit scans 2,736,128 subsets and finds 7,455 eligible extensions. Of these, 732 fail the empty-row bound, 4,598 fail the edge range and 1,521 have improving permutations. The other 604 lead to deeper checks.

The external order-13 comparison goes from 83,319 to 83,191. The comparison does not identify the external inventory with Lean's enumeration for arbitrary hints. The unrestricted problem remains open.

## Reproduction

Build [crown14](../crown14/) and all dependencies. Include their compiled modules on LEAN_PATH. Use Lean 4.33.1 with Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, Python 3.10 or later with assertions enabled, Bash and GNU coreutils. Run depth12.sh in eleven to produce kept12-13.actual. Keep [prefixaudit](../prefixaudit/) and the earlier releases as siblings.

Run python3 -B compare.py for the independent audit. Run bash replay.sh for the source manifest, audit, regeneration, receipt checks, compilation and kernel replay. JOBS defaults to two. The arithmetic receipt checks supplied identities. Reviewed Math Harness receipts apply to the named modules relative to local imports.

To update a sorted prior list, run python3 -B erdos23_chain.py 13 PRIOR . --write OUTPUT in this folder. The helper checks inventory consistency and requires a new output path. Use replay.sh to check the proofs.

## Using the intersection test throughout the walk

[Refined.lean](Refined.lean) keeps the previous depth-eleven starting enumeration and the same exceptions. At each recursive node the usual screen must pass and [Crown.reject](../crown14/Crown.lean) must be false before the branch needs further work. Refined.cover proves that every actual maximal completion survives this stronger screen. Refined.preserve shows by induction that the very same successful proposals still work when another Boolean condition is conjoined to a screen. Refined.reuse applies that fact to the earlier Outside.Ready obligations.

[Refined22.remaining](Refined22.lean) uses the new walk for both orders. Each of its two Refined.Ready premises is still open. The test can terminate branches earlier. No additional numerical reduction is attributed to the new walk without a complete comparison.
