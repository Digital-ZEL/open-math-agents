# Three Lean proofs | 27 December 2026

These are local proofs. No submission, hosted verdict, merge or priority claim is implied. The targets were selected independently of the active Erdős 23 project. The study covers three mathematical problems and four formal theorem records. One record checks a second formulation of the Fibonacci problem.

## Read the results

- **Weighted binomial sums.** Bruce Levin, [MathOverflow 490637](https://mathoverflow.net/questions/490637/a-combinatorial-inequality). His July 2026 answer points to [arXiv 2607.07837](https://arxiv.org/abs/2607.07837). See lean/Levin.lean for a direct finite-sum proof. It covers every n ≥ 7 with equality exactly at 7. The catalog stops at 150.
- **Fibonacci windows.** David Nacin, [OEIS A327035](https://oeis.org/A327035). See lean/FourTerms.lean and lean/Permutation.lean for the block characterization, unboundedness and a four-position permutation proof. The merged statement requires only nonnegativity. The revised target is [PR 331001](https://github.com/lefttosolve2/open-math-agents/pull/331001), still proposed at the time of checking.
- **Odd-step chains.** Tankut Beygu, [Mathematics Stack Exchange 5011086](https://math.stackexchange.com/questions/5011086/). See lean/OddChain.lean for an exact test for a specified list of halving counts, including the condition for the first arrival at 1. The catalog covers one step. The theorem says nothing about convergence for all starting numbers.

## Verification

The three Lean developments use Lean 4.33.1, Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474 and its pinned dependencies. Run the commands below in the extracted directory. The first needs Bash, sha256sum and Python 3.10 or newer. The second uses the project's pinned Lake environment. Replace the path to the trusted formal-conjectures checkout. The third compares the entire published [b-file](https://oeis.org/A327035/b327035.txt) if available locally.

    bash replay.sh --examples
    folder="$PWD"
    (cd /path/to/formal-conjectures && lake env bash "$folder/replay.sh")
    python3 verify_examples.py /path/to/b327035.txt

The full replay compiles the local sources in an empty temporary directory, replays their proof objects with leanchecker and prints the theorem statements and axioms. All dependencies must already be built. The axioms reported for these theorems were propext, Classical.choice and Quot.sound. The local Math Harness manifests and proof receipts are in lean/. The saved proof receipts refer to the compact modules only. Neither a manifest hash nor a numerical experiment replaces proof checking. Source digests can detect accidental changes and cannot establish authorship.

## Matching the project checker

The [Open Math Agents checkout](https://github.com/lefttosolve2/open-math-agents/tree/b8c6b65aba2aa72204085a6bb87c0125859b18a8) was pinned at b8c6b65aba2aa72204085a6bb87c0125859b18a8. The formal-conjectures checkout was 9097e2f90e66d2f6244209cb1c07f7120d17ec53. Current/proofs contains candidates for mo-490637 and mse-5011086. Preview/proofs contains a candidate only for the proposed statement at revision 493ddaec724f4dc3bfea9987c4388821d9ddebef of PR 331001. It must be checked with that version of statements/oeis-a327035.lean. All three wrappers are self-contained relative to the required statement import. The parent declarations are used solely to select the theorem types. Lean's axiom audits establish that the results do not depend on the catalog placeholders.

To repeat a checker run, use an isolated disposable copy of each pinned project. Keep the installed packages for formal-conjectures. In the Open Math Agents copy, place one candidate at its corresponding proofs path. For the preview only, use the proposed statement from the linked revision. Run from the project root, substituting the required id.

    f=proofs/mo-490637.lean
    python3 -I tools/lint.py "$f" data/catalog.json
    OMA_FC=/path/to/disposable/formal-conjectures bash tools/check.sh "$f" result.json

See the respective records directories for the lint, local verdict, timing, independent replay and portable preflight records. The local checks used a sparse selection of relevant statements and scripts. They did not check live eligibility. At review time [315372](https://github.com/lefttosolve2/open-math-agents/pull/315372) and [358836](https://github.com/lefttosolve2/open-math-agents/pull/358836) were already open for the two current paths. Recheck upstream before considering publication. Do not file duplicate proof requests.

## Proof guide

For Levin's sum let W(n,k) = C(2k,k) C(n−2k,k), with impossible choices zero. D is its sum over k starting at zero. K is the sum weighted by k. The two summation identities in Levin.first and Levin.second are

    3K(n) − 2K(n−1) = n[D(n) − D(n−1)]
    K(n) − K(n−1) = 4K(n−3) + 2D(n−3).

Eliminating K gives the recurrence in Levin.recur. Write g(n) = 2D(n−1) − D(n). If the three preceding indices satisfy Good, the negative term in n g(n) has magnitude at most (9/4)D(n−3), and its positive correction is at most (9/2)D(n−4). Growth by at least 7/4 bounds these by (36/49)D(n−1) and (288/343)D(n−1). Thus n g(n) exceeds D(n−1)/4 and is at most 2D(n−1). The linear lower bound on D now gives g(n)>1, and the upper bound on g maintains growth. The proof checks the base cases in the kernel. Levin.convertSum handles the moving upper limit and the common positive denominator. The strict version fails at 7.

For Fibonacci, the three window shapes in blocks [y,y,x], [z,z,y] all have smallest two entries x,y and largest z when x ≤ y ≤ z. Pair sums or permutations handle ties without dropping repeated values. The example [2,2,1,4] fails. Every Fibonacci number occurs at position 3k+2.

For an odd chain use exponents e₁ through eᵣ in forward order and total S. The offset is the sum, over i from 1 to r, of 3^(r−i) times 2^(e₁+…+eᵢ₋₁). For a valid chain 3^r x + offset = 2^S. Coprimality allows the reverse implication without testing every intermediate numerator. The exponents must be positive and the last must differ from 2. The empty list gives 1. The list [2,3,4] starts at 17 and yields 17 → 13 → 5 → 1. Appending a final 2 would repeat 1. Boundaries.lean certifies each negative control independently.
