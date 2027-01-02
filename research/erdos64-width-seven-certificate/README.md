# A finite certificate approach to Erdős–Gyárfás for cubic graphs of pathwidth at most seven

Digital-ZEL · Research for review · January 2027

[Problem 64](https://www.erdosproblems.com/64) asks whether every finite graph of minimum degree at least three contains a cycle of length a power of two. We study finite nonempty cubic graphs with a given width-seven path decomposition. This submission gives a conditional reduction and an explicitly checked prefix. **The finite suffix remains unproved in Lean. Neither the whole bounded theorem nor the original conjecture is claimed here.** No prize claim.

## What to review

The remaining input to [AfterEight.verified](lean/AfterEight.lean) is evidence for the page starting at the 1,886 keys of `Joined64.keys8` and a finite list of subsequent pages such that `Remaining64.check` returns true. The checker requires every represented state to have an active vertex, verifies candidate coverage and checks each transition into the next page. The final destination list is empty. The external search suggests 52 further transitions. The theorem is conditional on a successful check.

The main concerns for review are the exchange of vertices in the path order, the relation between compact labels and represented vertices, and the transfer from a checked transition to an admissible successor. In particular, a search ending with an empty frontier could be unsound if a move was discarded too early.

1. [Bags](lean/Bags.lean), [Exchange7](lean/Exchange7.lean), and [Policy](lean/Policy.lean) turn a path decomposition into an order with a bounded live frontier. A live vertex with at most one neighbor outside the known set can be moved earlier. Previously exposed vertices and unprocessed neighbors occupy distinct roles.
2. [Omit64](lean/Omit64.lean) specifies candidate moves. [Byte64](lean/Byte64.lean) and [Enum64](lean/Enum64.lean) represent them by a pivot, compact target mask, skipped prefix length and fresh count. [Eligible64](lean/Eligible64.lean) proves that the eligibility tests retain required candidates. [Fast64](lean/Fast64.lean) computes the skipped mask and fresh count directly. Only inclusion in the safe direction is required.
3. [Audit64](lean/Audit64.lean) and [Quick64](lean/Quick64.lean) require a listed move or a checked obstruction. A simple old path closed by one new edge gives a cycle. For a pair of targets, a path closed by two edges must avoid the pivot. The checks use lengths 4, 8, 16 and 32. Finding any one of them suffices.
4. [Raw64](lean/Raw64.lean) constructs the child. [Witness64](lean/Witness64.lean) checks the permutation, its inverse and the exact encoded graph including bans. [Edge64](lean/Edge64.lean) and [Step64](lean/Step64.lean) use the same move list for both the coverage proof and all of the child checks. [Join64.verified](lean/Join64.lean) proves four consecutive advances on literal data starting with the empty key. Its controls reject a missing record, an invalid destination, an incorrect inverse and an incorrect child.
5. A second proof organization in [Bundle64](lean/Bundle64.lean) pairs each move with its own ticket. [Joined64](lean/Joined64.lean), [Destination64](lean/Destination64.lean), the six Chunk modules and [Fifth64](lean/Fifth64.lean) extend the prefix by a fifth transition. The two approaches share definitions and inputs. Their counts overlap.

6. [SixBridge](lean/SixBridge.lean) and [SevenBridge](lean/SevenBridge.lean) join 18 and 48 separate groups of parent states. The seventh transition alone checks 462 parents, 2,411 listed links and 3,368 rejected moves. Several rejected moves may use the same path. [AfterSeven](lean/AfterSeven.lean) proves the active frontier condition at level six and composes the seven advances. [DamageSeven](lean/DamageSeven.lean) tests missing evidence, a bad inverse and an absent destination.

7. [EightBridge](lean/EightBridge.lean) combines 80 groups covering 956 parents, 5,209 links and 10,875 rejected moves. The destination list is stored in blocks of at most 128 keys. [AfterEight](lean/AfterEight.lean) proves the conditional reduction with this additional transition. [DamageEight](lean/DamageEight.lean) checks the controls at level seven.

8. [Lift64.promote](lean/Lift64.lean) lets a parent use a smaller list of children. For each valid ticket, its destination key occurs in the larger list by hypothesis. Choose an occurrence and replace the ticket index, retaining both permutations. The obstruction case is independent of the destination list. [Pilot64.reorder](lean/Pilot64.lean) applies this to one parent in the ninth transition with 40 links to 21 distinct keys. The original indices fail on the reversed list, but the lemma proves readiness after reversing and prepending arbitrary keys. This example does not certify the whole ninth transition.

9. [Closure64](lean/Closure64.lean) gives a second way to finish. It suffices to exhibit a finite list containing the 1,886 keys at level eight, with every member active and every move covered by a link inside the list or an obstruction. The proof repeats this list after the initial state, using the graph argument in `Bundle64.verified`. The list need not be sorted and its elements need not be distinct. The theorem `prepend` extends such a set backwards by one verified transition. [AfterEight.closed](lean/AfterEight.lean) applies it seven times. The original finite checker implies this condition by induction. We have no checked witness for the full set.

| First transitions | Parent keys | Listed child links | Endpoint keys |
|---|---:|---:|---:|
| Four | 23 | 212 | 52 |
| Five | 75 | 732 | 169 |
| Six | 244 | 2,128 | 462 |
| Seven | 706 | 4,539 | 956 |
| Eight | 1,662 | 9,748 | 1,886 |

The separate six-layer fixture test reconstructs the graphs from compact commands, checks move coverage and verifies the links. A separate Python implementation checks the links and all destination sets using ordinary sets. The comparison of binary data to the literal proof files is a separate reproducibility check. The Python test does not establish candidate coverage.

## Reproduction

Use Bash, Python 3.11 or later and GNU coreutils. The quick checks need no network.

- `bash run.sh quick` extracts the small fixture in a temporary directory, verifies its digests, regenerates the four-transition declarations and compares the six-layer Python reconstruction with the recorded totals.
- For Lean 4.33.1 with matching Mathlib available, set LEAN_PATH to the absolute dependency paths, for example with `export LEAN_PATH="$(lake env printenv LEAN_PATH)"` from the prepared Mathlib workspace if its paths are absolute. Run `bash run.sh` here to compile the modules in order and run the six-layer stream test and four corruption controls. Use `bash run.sh kernel` to also invoke `leanchecker -v` after each module. Large decision proofs take time.
- `bash full.sh` runs the separate 60-layer C++ experiment in a new temporary directory. Use a 64-bit Linux environment with GNU C++20, OpenMP, ample RAM and several GB of free temporary storage. It deliberately leaves the regenerated files there for inspection. Layer bytes, move commands, child links and path witnesses can be regenerated without downloading large binary archives. The `seven/recheck.sh` script compares three related generators. Additional tests in `codec`, `paths64`, `transition`, `step64` and `cache64` cover the representation and search optimizations.

The full external run recorded 9,260,683 parent entries, 15,537,761 listed moves and 282,351,955 omitted candidate decisions. Paths can be reused. The totals are decisions across layers, not counts of distinct graphs. See [link counts](link64/read.log) and [cumulative omission counts](free64/generate.log). The latter has columns for layer index, unforced and forced parent totals, path records, then listed and omitted totals for each of four cases (live empty, live nonempty, unseen, forced). This computation shares code between generation and replay. It is evidence for the unfinished suffix, not a kernel proof of it.

AI-assisted research. Please report a counterexample, a failed check or any mismatch between the stated hypotheses and the Lean definitions directly on this research PR.

## Additional executable tests

The ten-layer run reached 6,825 keys. Only the first eight transitions have the formal certificates described above. To repeat the longer test, run `bash full.sh`, then from this directory set D to the printed working directory and run the following with the compiled Lean dependencies on LEAN_PATH. The input digest fixes the exact bytes used. The parallel driver distributes parent rows among 18 Lean processes, each with the full destination table for every layer. Lower the process count for smaller machines.

```bash
root=$PWD
(cd "$D" && python3 "$root/edge64/stream.py" 10) >ten.txt
sha256sum -c edge64/ten.sha256
python3 edge64/ten.py | cmp - edge64/ten.log
python3 edge64/parallel.py 18 lean/EdgeStream64.lean | cmp - edge64/ten-lean.log
```

## Small graphs

[An elementary check through nine vertices](small.md) uses minimum degree three alone. The two scripts are independent of the Lean modules.
