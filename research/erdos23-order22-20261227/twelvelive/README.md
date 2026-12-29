# Erdős #23 at order 22 · Twelve selected branches

Four additional order-13 prefixes bring the total to twelve. TwelveRoots.sound proves that each maximal completion under any of these prefixes in the specified band has a verified cut row. TwelveRoots.size checks the length and distinctness of the combined mask list. The underlying terminal certificates already appeared in [ancestors](../ancestors/).

| New prefix mask | Parents | Eligible final rows | Outside edge range | Improving permutations at final step | Terminals |
|---|---:|---:|---:|---:|---:|
| 23944350916871243 | 16 | 441 | 8 | 191 | 242 |
| 12973141517173835 | 22 | 502 | 16 | 192 | 294 |
| 5922525872063563 | 20 | 523 | 0 | 205 | 318 |
| 10433817232213067 | 24 | 995 | 5 | 598 | 392 |

## Counting the combined tables

KeyCensus.verified checks 181 distinct parent masks and 2,404 distinct terminal masks directly from the Lean row tables across [fourlive](../fourlive/), [bandlive](../bandlive/) and this release. Each parent projects to one of the twelve roots, and each root has a parent. Every parent has a nonempty list of distinct 78-bit terminal masks with that parent in the low 66 bits.

The key observation is that any duplicated terminal in two groups would force equality of their parent masks. KeyGroups.distinct uses this to prove global uniqueness after checking the smaller lists separately. GroupControls includes a valid group and rejects a repeated terminal, a mismatched parent, an empty group, an out-of-range high bit and a duplicate parent.

## Scope of the cut bound

RangeTree.Peak requires a triangle-free graph with maximum degree at most seven, 18 to 27 edges, and a lexicographically maximal lower triangle under all vertex permutations. BandStep.step handles each eligible extension by exact edge equality with a listed graph, a strictly improving permutation, or a failed degree-sum bound. Each new parent verifies certificate validity in groups of up to eight. Its linked theorem equates the explicit child masks to the projection of the decoded rows.

TwelveCut.bound supplies a cut of cost at most 17 for any covered completion and eight independent subsets, allowing repetitions. Cost counts monochromatic edges and adds for each subset the smaller of its size inside the cut and one plus its size outside. This implication requires no claim that each prefix has a maximal completion.

Twelve22.remaining skips these twelve roots and the earlier empty lists. **Both general walks and the unrestricted problem remain open.** Of the 64 selected roots, 52 remain outside this proof. Comparing with the external lists leaves 84,395 order-13 and 94,187 order-14 prefixes. That comparison does not establish equality between an external list and the Lean enumeration for arbitrary hints.

## Reproduction

Build bandlive and its dependencies with Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. Include the built modules on LEAN_PATH and keep ancestors, parents, eleven, descent, fourlive and bandlive as sibling directories. Run `bash replay.sh` with Python 3.10 or newer, assertions enabled and GNU coreutils. JOBS defaults to two.

- prepare.py reconstructs moves.json and selected.out. census.py compares the proposals and regenerates the improvements. census.out lists each root followed by counts of candidates, improvements, retained rows and range rejections for each depth.
- brute.py scans 344,064 subsets independently. Of 2,617 eligible extensions, 1,260 improve under relabeling and 29 fail the edge range. The others yield 82 parents and 1,246 terminals. brute.out gives root, depth, subsets tried, eligible, retained, improved and outside counts.
- audit.py checks 11,254 weighted cut entries across 348,074 independent attachments. The least integer margin is one. audit.out gives mask, cut count, attachment count, minimum margin and a minimizing attachment.
- compare.py checks the external sets. generate.py and groups.py regenerate the Lean inputs and proofs pinned in generated.txt. The Math Harness receipts cover the named results relative to their imports. The separate arithmetic receipt checks the supplied identities.

### Two ways to check the census

KeyCensus.verified projects the terminal keys directly from each packed row table. This single module can exceed the Math Harness per-command time limit. KeyCount.verified uses a separate KeyBundle module with one projection equality and one validity check per group. It verifies strict increasing order of the parent list, then deduces global uniqueness. The reviewed census receipt covers KeyCount.verified relative to KeyBundle. Both methods retain the same group checks and totals. The replay script also runs the direct proof independently.
