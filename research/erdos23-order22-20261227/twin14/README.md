# Erdős #23 at order 22 · 2 further order-14 exclusions

Twin22.remaining combines 3951 order-13 exemptions with 1600 distinct impossible order-14 prefixes. Both general walks remain open.

TwinUnion.exclusions checks disjointness with CrownUnion by evaluating a binary decision tree on both the old and the new lists. Only the Boolean answers on those lists matter. Lean also checks the decoded prefixes for duplicates. The order-13 exemptions include 64 prefixes covered by cut rows. The others are impossible in the order-13 band. All order-14 exemptions are exclusions.

## Evidence

The [recursive checker](../deeper14/) tests actual eligible rows against relabelings, the empty-row inequality and edge limits. cases.json uses the deeper14 format. The independent audit scans 192,512 subsets and finds 216 eligible extensions. Of these, 28 fail the empty-row bound, 126 fail the edge range and 36 have improving permutations. The other 26 lead to deeper checks.

The external order-14 comparison goes from 93,043 to 93,041. The comparison does not identify the external inventory with Lean's enumeration for arbitrary hints. The unrestricted problem remains open.

## Reproduction

Build [pine13](../pine13/) and all dependencies. Include their compiled modules on LEAN_PATH. Use Lean 4.33.1 with Mathlib 0df444a360eaa60ab8c11dca51a86af692955474, Python 3.10 or later with assertions enabled, Bash and GNU coreutils. Run depth12.sh in eleven to produce kept12-14.actual. Keep [prefixaudit](../prefixaudit/) and the earlier releases as siblings.

Run python3 -B compare.py for the independent audit. Run bash replay.sh for the source manifest, audit, regeneration, receipt checks, compilation and kernel replay. JOBS defaults to two. The arithmetic receipt checks supplied identities. Reviewed Math Harness receipts apply to the named modules relative to local imports.

To update a sorted prior list, run python3 -B erdos23_chain.py 14 PRIOR . --write OUTPUT in this folder. The helper checks inventory consistency and requires a new output path. Use replay.sh to check the proofs.

## From depth twelve back to depth eleven

The [intersection bound](../crown14/) applies at any depth. The external order-14 file has 1,164,767 retained depth-twelve entries. Restricting to the 93,043 depth-eleven masks left after Crown gives 1,163,105 children. In 12,889 cases the old edge bound is exactly 18. The intersection test excludes 1,910 of them under 1,910 distinct parents. This leaves 1,161,195 children in that comparison. The intersecting families force at most 17 edges, either 11 + 2 × 3 or 13 + 2 × 2.

deeper.py finds those masks by growing independent sets on the available columns. It then checks the reported hits by iterating all 4,096 subsets per hit, including sets above the degree cap. A separate C++17 program recomputes the full list using the independent-set recurrence that either omits a vertex or includes it and deletes its neighbors. It checks whether any maximum set leaves room for another maximum set in its complement. compare.py builds alternate.cpp using g++ with 128-bit unsigned integers and requires exact agreement on the retained count, tight count and sorted output bytes.

The 1,910 results in intersect12.txt are external computations. No claim of 1,910 separate Lean replays is made.

Exactly two of those parents lose their only retained child. Their masks are 4507998215013451 and 4507999829820491. TwinBlock000 proves both exclusions directly from all eligible extensions independently of that inventory. Twin22.remaining uses [Refined.Ready](../pine13/Refined.lean) on both sides. Both obligations remain open. No further parents are removed based on the child count.

## Seven further children

paircheck.py also considers the degree budget of each of the last two vertices and of their visible neighbors. It checks pairs of independent neighborhoods, allowing a final edge only for disjoint neighborhoods when both vertices have spare degree. A shared visible neighbor must have room for both incident edges. The local test can accept pairs that a full canonical walk would exclude.

The scan rejects seven more children, giving 1,917 total at depth twelve in this comparison. SevenChildren.exclusions proves the seven directly with no permutation suggestions and checks that their decoded prefixes are distinct. The seven lie outside intersect12.txt. Each parent still has another child that passes this local test. They contribute zero further depth-eleven exclusions.
