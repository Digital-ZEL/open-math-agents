# Erdős #23 at order 22 · 128 further order-13 exclusions

Hazel22.remaining combines 4319 order-13 exemptions with 1680 order-14 exclusions under the Duo column test. Both DuoWalk.Ready premises remain open. HazelJoint checks 46 depth-twelve exclusions including seven from Duo and 39 also found by the earlier intersection scan.

HazelUnion.exclusions checks disjointness with LarchUnion by evaluating a binary decision tree on both the old and the new lists. Only the Boolean answers on those lists matter. Lean also checks the decoded prefixes for duplicates. The order-13 exemptions include 64 prefixes covered by cut rows. The others are impossible in the order-13 band. All order-14 exemptions are exclusions.

## Evidence

The [recursive checker](../deeper14/) tests actual eligible rows against relabelings, the empty-row inequality and edge limits. cases.json uses the deeper14 format. The independent audit scans 3,727,360 subsets and finds 10,620 eligible extensions. Of these, 974 fail the empty-row bound, 7,249 fail the edge range and 1,551 have improving permutations. The other 846 lead to deeper checks.

The external order-13 comparison goes from 82,951 to 82,823. The comparison does not identify the external inventory with Lean's enumeration for arbitrary hints. The unrestricted problem remains open.

## Reproduction

Build [duo14](../duo14/) and all dependencies. Include their compiled modules on LEAN_PATH. Use Lean 4.33.1 with Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, Python 3.10 or later with assertions enabled, Bash and GNU coreutils. Run depth12.sh in eleven to produce kept12-13.actual. Keep [prefixaudit](../prefixaudit/) and the earlier releases as siblings.

Run python3 -B compare.py for the independent audit. Run bash replay.sh for the source manifest, audit, regeneration, receipt checks, compilation and kernel replay. JOBS defaults to two. The arithmetic receipt checks supplied identities. Reviewed Math Harness receipts apply to the named modules relative to local imports.

To update a sorted prior list, run python3 -B erdos23_chain.py 13 PRIOR . --write OUTPUT in this folder. The helper checks inventory consistency and requires a new output path. Use replay.sh to check the proofs.

## Candidate selection

erdos23_queue.py takes the order, initial external inventory, ranked JSON pairs, completed release folders in order and --count N. The ranked file consists of pairs of an estimated cost and a cases.json row. The helper verifies each inventory transition, drops masks no longer present, then selects the lowest-cost candidates. A candidate still needs an independent audit and a proof. test_erdos23_queue.py covers stale rankings, repeated entries, invalid masks and ordering.

Run python3 -B erdos23_tally.py . to check that every hint descends from a listed root through recorded child paths. The helper verifies the split of eligible rows and recomputes subset totals from the levels. It checks bookkeeping only. compare.py independently tests the moves, and replay.sh checks the proofs.

The preflight helper generates independent neighborhoods from available columns and checks each permutation by the first changed lower-triangle entry. Run python3 -B erdos23_preflight.py . to compare its totals against audit.json. This fast check supplements the exhaustive subset scan and kernel replay.

## Selecting multiple columns

For two remaining vertices, every selected visible column can lower the independent neighborhood size by at most one. If the column has at least two degree slots left, removing it from the selected set increases the first term of the budget by at most two and saves at least two in the other term. Columns outside the available set cannot reduce the neighborhood size. The same argument works with t remaining vertices using threshold t. The helper minimizes the Duo budget, breaking ties by fewer columns and then lexicographic order.

On 1,162,898 order-14 depth-twelve children whose parents remain after Yew, the optimized budget decreased for 365,780 children. Of those, 59,227 needed multiple columns to achieve the minimum. There were 46 rejections in total. The earlier intersection scan covered 39, and DuoSeven covered the other seven. Multi-column selection produced no additional rejections in this comparison.

[HazelJoint.checked](HazelJoint.lean) checks both the Crown and Duo tests on the 39 overlapping masks. HazelJoint.exclusions proves distinctness and impossibility for the combined 46. These depth-twelve cases are separate from the new order-13 exclusions at depth eleven. The full survey is an external computation. No equivalence to arbitrary Lean hint enumerations is assumed.

The Python helper grows independent sets and searches selected subsets. The independent C++17 program uses an include-or-exclude recurrence and considers every available column, including those with spare degree at least two. Both agreed on the rejection list, minimum selector size distribution and number of improvements.

    python3 -B erdos23_select.py 14 11 72447235753035
    python3 -B test_erdos23_select.py
    python3 -B survey.py PRIOR CHILDREN > repeated.json
    cmp repeated.json survey.json
    python3 -B compare_survey.py PRIOR CHILDREN ../twin14/intersect12.txt ../duo14/masks.txt

Use the sorted external order-14 inventory after Yew for PRIOR and eleven/kept12-14.actual for CHILDREN. The first command selects columns 2 and 3 and improves the crossing bound from 18 to 16. It leaves the prefix unresolved. The tests compare against all visible column subsets on four examples.

The external order-13 inventory decreased from 82,951 to 82,823. The corresponding order-14 inventory stays at 92,961. These are counts of masks in files, not counts of proof obligations.

[HazelSplit.partition](HazelSplit.lean) proves the exact two filtered lists and verifies that every entry passes the budget rejection test. This reviewed declaration imports HazelJoint, whose finite checks are replayed separately.
