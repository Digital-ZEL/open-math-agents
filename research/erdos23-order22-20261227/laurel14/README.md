# Erdős #23 at order 22 · 24 further order-14 exclusions

Laurel22.remaining combines 4559 order-13 exemptions with 1752 order-14 exclusions. Both PoolWalk.Ready premises remain open. LaurelCheck.checked needs two coverage and two certificate checks. LaurelParts.remaining allows independent groups after the level cover, assignments, walks and certificates are verified.

LaurelUnion.exclusions checks disjointness with RowanUnion by evaluating a binary decision tree on both the old and the new lists. Only the Boolean answers on those lists matter. Lean also checks the decoded prefixes for duplicates. The order-13 exemptions include 64 prefixes covered by cut rows. The others are impossible in the order-13 band. All order-14 exemptions are exclusions.

## Evidence

The [recursive checker](../deeper14/) tests actual eligible rows against relabelings, the empty-row inequality and edge limits. cases.json uses the deeper14 format. The independent audit scans 3,526,656 subsets and finds 3,979 eligible extensions. Of these, 507 fail the empty-row bound, 2,137 fail the edge range and 852 have improving permutations. The other 483 lead to deeper checks.

The external order-14 comparison goes from 92,913 to 92,889. The comparison does not identify the external inventory with Lean's enumeration for arbitrary hints. The unrestricted problem remains open.

## Reproduction

Build [juniper13](../juniper13/) and all dependencies. Include their compiled modules on LEAN_PATH. Use Lean 4.33.1 with Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, Python 3.10 or later with assertions enabled, Bash and GNU coreutils. Run depth12.sh in eleven to produce kept12-14.actual. Keep [prefixaudit](../prefixaudit/) and the earlier releases as siblings.

Run python3 -B compare.py for the independent audit. Run bash replay.sh for the source manifest, audit, regeneration, receipt checks, compilation and kernel replay. JOBS defaults to two. The arithmetic receipt checks supplied identities. Reviewed Math Harness receipts apply to the named modules relative to local imports.

To update a sorted prior list, run python3 -B erdos23_chain.py 14 PRIOR . --write OUTPUT in this folder. The helper checks inventory consistency and requires a new output path. Use replay.sh to check the proofs.

## Candidate selection

erdos23_queue.py takes the order, initial external inventory, ranked JSON pairs, completed release folders in order and --count N. The ranked file consists of pairs of an estimated cost and a cases.json row. The helper verifies each inventory transition, drops masks no longer present, then selects the lowest-cost candidates. A candidate still needs an independent audit and a proof. test_erdos23_queue.py covers stale rankings, repeated entries, invalid masks and ordering.

Run python3 -B erdos23_tally.py . to check that every hint descends from a listed root through recorded child paths. The helper verifies the split of eligible rows and recomputes subset totals from the levels. It checks bookkeeping only. compare.py independently tests the moves, and replay.sh checks the proofs.

The preflight helper generates independent neighborhoods from available columns and checks each permutation by the first changed lower-triangle entry. Run python3 -B erdos23_preflight.py . to compare its totals against audit.json. This fast check supplements the exhaustive subset scan and kernel replay.

## Remaining work

[Laurel22.remaining](Laurel22.lean) uses the reduced column search from [Rowan](../rowan14/). It still requires two successful walks. [LaurelRows.remaining](LaurelRows.lean) allows independent representative tables. [LaurelCheck.checked](LaurelCheck.lean) specifies four Boolean checks. For each order a relabeling must cover every surviving leaf and a certificate must verify each listed representative. These full checks remain open.

The external order-14 mask file decreases from 92,913 to 92,889. The order-13 inventory stays at 82,583. This comparison does not establish equality with the Lean runs for arbitrary hints.

## Checking groups independently

[PoolShards.outer](PoolShards.lean) checks a proposed sequence of sets through level eleven. Start with the empty prefix. For every prefix supplied at a level, include each next graph that satisfies the specified growth rule and screen. The proof gives containment of the Lean enumeration, so supersets are allowed.

[PoolShards.assemble](PoolShards.lean) then requires assignment of every non-exempt root in that cover and a checked walk for every group. Groups may overlap. A representative and relabeling can be chosen separately in each group. [LaurelParts.remaining](LaurelParts.lean) uses these hypotheses and valid certificates for each group's representatives to reach the order-22 target. All these global hypotheses still require proofs.

The Python helper partitions a supplied external inventory into disjoint groups by the number of retained children. It assigns larger jobs first, breaking ties by root number and then by group number. For each order, replace N below with 13 or 14. Use the corresponding after-N.txt from the research bundle and kept12-N.actual from eleven.

    python3 -B erdos23_groups.py after-N.txt kept12-N.actual groupsN.csv --groups 128 --write
    python3 -B erdos23_groups.py after-N.txt kept12-N.actual groupsN.csv --groups 128
    python3 -B test_erdos23_groups.py

| Order | Supplied roots | Retained children | Smallest group by children | Largest |
|---|---:|---:|---:|---:|
| 13 | 82,583 | 1,103,086 | 8,617 | 8,618 |
| 14 | 92,889 | 1,162,688 | 9,083 | 9,084 |

The counts estimate search work. Runtime depends on proofs at deeper levels. Read decimal masks as text. The supplied groups cover the two external inventories once each. They do not prove the Lean level transitions, terminal walks or certificates.
