# Erdős #23 at order 22 · 48 further order-14 exclusions

Rowan22.remaining combines 4463 order-13 exemptions with 1728 order-14 exclusions. ColumnPool.exactTest proves completeness of the reduced column search. PoolWalk.equivalent removes explicit selectors. Both PoolWalk.Ready premises remain open. RowanRows.remaining allows independent representative tables when both coverage and certificate checks are supplied. RowanCheck.checked separates two relabeling checks and two certificate checks. All four remain to be supplied.

RowanUnion.exclusions checks disjointness with YewUnion by evaluating a binary decision tree on both the old and the new lists. Only the Boolean answers on those lists matter. Lean also checks the decoded prefixes for duplicates. The order-13 exemptions include 64 prefixes covered by cut rows. The others are impossible in the order-13 band. All order-14 exemptions are exclusions.

## Evidence

The [recursive checker](../deeper14/) tests actual eligible rows against relabelings, the empty-row inequality and edge limits. cases.json uses the deeper14 format. The independent audit scans 6,324,224 subsets and finds 6,645 eligible extensions. Of these, 906 fail the empty-row bound, 3,869 fail the edge range and 1,012 have improving permutations. The other 858 lead to deeper checks.

The external order-14 comparison goes from 92,961 to 92,913. The comparison does not identify the external inventory with Lean's enumeration for arbitrary hints. The unrestricted problem remains open.

## Reproduction

Build [cypress13](../cypress13/) and all dependencies. Include their compiled modules on LEAN_PATH. Use Lean 4.33.1 with Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, Python 3.10 or later with assertions enabled, Bash and GNU coreutils. Run depth12.sh in eleven to produce kept12-14.actual. Keep [prefixaudit](../prefixaudit/) and the earlier releases as siblings.

Run python3 -B compare.py for the independent audit. Run bash replay.sh for the source manifest, audit, regeneration, receipt checks, compilation and kernel replay. JOBS defaults to two. The arithmetic receipt checks supplied identities. Reviewed Math Harness receipts apply to the named modules relative to local imports.

To update a sorted prior list, run python3 -B erdos23_chain.py 14 PRIOR . --write OUTPUT in this folder. The helper checks inventory consistency and requires a new output path. Use replay.sh to check the proofs.

## Candidate selection

erdos23_queue.py takes the order, initial external inventory, ranked JSON pairs, completed release folders in order and --count N. The ranked file consists of pairs of an estimated cost and a cases.json row. The helper verifies each inventory transition, drops masks no longer present, then selects the lowest-cost candidates. A candidate still needs an independent audit and a proof. test_erdos23_queue.py covers stale rankings, repeated entries, invalid masks and ordering.

Run python3 -B erdos23_tally.py . to check that every hint descends from a listed root through recorded child paths. The helper verifies the split of eligible rows and recomputes subset totals from the levels. It checks bookkeeping only. compare.py independently tests the moves, and replay.sh checks the proofs.

The preflight helper generates independent neighborhoods from available columns and checks each permutation by the first changed lower-triangle entry. Run python3 -B erdos23_preflight.py . to compare its totals against audit.json. This fast check supplements the exhaustive subset scan and kernel replay.

## Why the reduced column search is exact

Let t be the number of remaining vertices. The Duo budget is t times the largest eligible neighborhood size after removing the selected columns, plus the selected columns' remaining degree capacities. [ColumnPool.trim](ColumnPool.lean) intersects any selection with the available columns having strictly fewer than t free slots. Dropping an unavailable column cannot increase the neighborhood size. Each other dropped column can increase that size by at most one, while saving at least t slots. The trimmed budget is therefore no larger.

ColumnPool.optimum proves existence of a global minimum in this smaller family. ColumnPool.exactTest proves that the Boolean test on the reduced family rejects exactly when some selection would reject. This is a statement about the Duo test. It does not say that every impossible graph fails the test. The existing Python selector uses the same pruning principle. Its implementation is tested separately.

[PoolWalk.equivalent](PoolWalk.lean) replaces the explicit selector with the reduced search at each node. This works for arbitrary hints and skips and leaves the starting enumeration unchanged. [Rowan22.remaining](Rowan22.lean) still assumes two successful walks.

## Separating relabelings from certificates

[PoolLeaves.independent](PoolLeaves.lean) describes the surviving terminal graphs after all screens, including the screen at the last level. A proposal can be chosen independently for each survivor. A representative can cover a target when a supplied permutation makes their adjacency functions equal. PoolLeaves.transport composes that permutation with the proposal's permutation. It keeps the cuts and weights unchanged. If every representative is a survivor and all survivors are covered, PoolLeaves.representatives gives an equivalence. With extra representatives the reverse use still suffices if all are certified, as proved by [PoolTable.sufficient](PoolTable.lean).

PoolTable.lookup allows the order-14 packed row to be chosen separately for each representative. When several proposals ask for the same labeled graph, any successful row for that graph works. A proposal using the weighted-cut test does not depend on that choice.

[PoolLinks.complete](PoolLinks.lean) checks coverage recursively without first constructing the union of the leaf sets. [RowanRows.remaining](RowanRows.lean) states the representative reduction and [RowanCheck.checked](RowanCheck.lean) gives four explicit Boolean premises for it.

| Premise | Evidence still needed |
|---|---|
| links13 | A relabeling from every surviving order-13 graph to a listed representative |
| links14 | The corresponding order-14 coverage |
| proof13 | An accepted proposal for every order-13 representative |
| proof14 | An accepted proposal, possibly including a packed row, for every order-14 representative |

None of these four global checks has been discharged. The two prefix packages prove the particular exclusions described above. Counts of external masks and passing examples alone cannot prove full coverage.

## Relabeling helper

    python3 -B erdos23_links.py example.json
    python3 -B test_erdos23_links.py

Use a JSON object with order, targets, representatives and links. Masks are canonical decimal strings. Bit i(i−1)/2+j denotes edge (i,j) for j<i. Each link contains a target mask, a representative mask and a permutation p of the zero-based vertices. The representative edge at (i,j) must equal the target edge at (p[i],p[j]). For a representative proposal with permutation q, use p[q[i]] for the target proposal.

[LinkControl.orientation](LinkControl.lean) and the Python tests use the same example. The permutation [1,2,0] takes target mask 1 to representative mask 2. The inverse fails. The helper checks only the supplied targets. Its inside flag means that every listed representative was also listed as a target. It makes no claim about the actual frontier or the validity of a cut.
