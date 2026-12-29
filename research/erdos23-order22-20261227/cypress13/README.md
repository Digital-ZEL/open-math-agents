# Erdős #23 at order 22 · 144 further order-13 exclusions

Cypress22.remaining combines 4463 order-13 exemptions with 1680 order-14 exclusions. Both DuoWalk.Ready premises remain open.

CypressUnion.exclusions checks disjointness with HazelUnion by evaluating a binary decision tree on both the old and the new lists. Only the Boolean answers on those lists matter. Lean also checks the decoded prefixes for duplicates. The order-13 exemptions include 64 prefixes covered by cut rows. The others are impossible in the order-13 band. All order-14 exemptions are exclusions.

## Evidence

The [recursive checker](../deeper14/) tests actual eligible rows against relabelings, the empty-row inequality and edge limits. cases.json uses the deeper14 format. The independent audit scans 4,354,048 subsets and finds 15,058 eligible extensions. Of these, 1,135 fail the empty-row bound, 10,400 fail the edge range and 2,532 have improving permutations. The other 991 lead to deeper checks.

The external order-13 comparison goes from 82,823 to 82,679. The comparison does not identify the external inventory with Lean's enumeration for arbitrary hints. The unrestricted problem remains open.

## Reproduction

Build [hazel13](../hazel13/) and all dependencies. Include their compiled modules on LEAN_PATH. Use Lean 4.33.1 with Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, Python 3.10 or later with assertions enabled, Bash and GNU coreutils. Run depth12.sh in eleven to produce kept12-13.actual. Keep [prefixaudit](../prefixaudit/) and the earlier releases as siblings.

Run python3 -B compare.py for the independent audit. Run bash replay.sh for the source manifest, audit, regeneration, receipt checks, compilation and kernel replay. JOBS defaults to two. The arithmetic receipt checks supplied identities. Reviewed Math Harness receipts apply to the named modules relative to local imports.

To update a sorted prior list, run python3 -B erdos23_chain.py 13 PRIOR . --write OUTPUT in this folder. The helper checks inventory consistency and requires a new output path. Use replay.sh to check the proofs.

## Candidate selection

erdos23_queue.py takes the order, initial external inventory, ranked JSON pairs, completed release folders in order and --count N. The ranked file consists of pairs of an estimated cost and a cases.json row. The helper verifies each inventory transition, drops masks no longer present, then selects the lowest-cost candidates. A candidate still needs an independent audit and a proof. test_erdos23_queue.py covers stale rankings, repeated entries, invalid masks and ordering.

Run python3 -B erdos23_tally.py . to check that every hint descends from a listed root through recorded child paths. The helper verifies the split of eligible rows and recomputes subset totals from the levels. It checks bookkeeping only. compare.py independently tests the moves, and replay.sh checks the proofs.

The preflight helper generates independent neighborhoods from available columns and checks each permutation by the first changed lower-triangle entry. Run python3 -B erdos23_preflight.py . to compare its totals against audit.json. This fast check supplements the exhaustive subset scan and kernel replay.
