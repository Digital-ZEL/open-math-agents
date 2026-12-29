# Erdős #23 at order 22 · 16 further order-14 exclusions

Ash22.remaining combines 3999 order-13 exemptions with 1616 distinct impossible order-14 prefixes. Both general walks remain open.

AshUnion.exclusions checks disjointness with TwinUnion by evaluating a binary decision tree on both the old and the new lists. Only the Boolean answers on those lists matter. Lean also checks the decoded prefixes for duplicates. The order-13 exemptions include 64 prefixes covered by cut rows. The others are impossible in the order-13 band. All order-14 exemptions are exclusions.

## Evidence

The [recursive checker](../deeper14/) tests actual eligible rows against relabelings, the empty-row inequality and edge limits. cases.json uses the deeper14 format. The independent audit scans 1,687,552 subsets and finds 1,581 eligible extensions. Of these, 250 fail the empty-row bound, 841 fail the edge range and 256 have improving permutations. The other 234 lead to deeper checks.

The external order-14 comparison goes from 93,041 to 93,025. The comparison does not identify the external inventory with Lean's enumeration for arbitrary hints. The unrestricted problem remains open.

## Reproduction

Build [alder13](../alder13/) and all dependencies. Include their compiled modules on LEAN_PATH. Use Lean 4.33.1 with Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, Python 3.10 or later with assertions enabled, Bash and GNU coreutils. Run depth12.sh in eleven to produce kept12-14.actual. Keep [prefixaudit](../prefixaudit/) and the earlier releases as siblings.

Run python3 -B compare.py for the independent audit. Run bash replay.sh for the source manifest, audit, regeneration, receipt checks, compilation and kernel replay. JOBS defaults to two. The arithmetic receipt checks supplied identities. Reviewed Math Harness receipts apply to the named modules relative to local imports.

To update a sorted prior list, run python3 -B erdos23_chain.py 14 PRIOR . --write OUTPUT in this folder. The helper checks inventory consistency and requires a new output path. Use replay.sh to check the proofs.

## Candidate selection

erdos23_queue.py takes the order, initial external inventory, ranked JSON pairs, completed release folders in order and --count N. The ranked file consists of pairs of an estimated cost and a cases.json row. The helper verifies each inventory transition, drops masks no longer present, then selects the lowest-cost candidates. A candidate still needs an independent audit and a proof. test_erdos23_queue.py covers stale rankings, repeated entries, invalid masks and ordering.
