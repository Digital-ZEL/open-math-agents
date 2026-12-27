# Reproducing the results

Start in this directory after extracting a clean copy. Use Python 3.10 or newer, Bash, and GNU sha256sum on Linux. The example tests use the standard library and need no network. Keep Python assertions enabled.

```sh
bash replay.sh --examples
python3 square/h2checks.py --recount
python3 square/recompute.py --jobs 2
```

The first command checks the SHA-256 inventory, matches the reviewed source and statement digests, and tests all five topics. It verifies both full-scan tables row by row, replays every block's two recorded witnesses with arbitrary-precision integers, checks the H2 witnesses, and rejects deliberately broken tables. It also checks the area calculation by integrating with the opposite variable on the outside. The second command independently regenerates the interval and residue counts. The third requires a C++17 compiler supporting 128-bit unsigned integers and the GNU builtins. It recompiles the six scanner sources in a temporary directory, compares them to Python on boundary cases, checks the original safety stops and regenerates selected ledger rows including both ends, the arithmetic transition and the record blocks.

**Full recalculation.** The example checks verify the saved evidence. Only the following command reruns every block of all four scans. Budget several CPU hours and choose a suitable worker count. One worker is the default. Each process writes its result to standard output and the driver compares it to the corresponding saved row.

```sh
python3 square/recompute.py --full --jobs 4
```

## Kernel replay

The development used Lean **4.33.1** (commit `819816b2e0a3bf405af45ae5c7af2491d8f5bee6`), Mathlib `0df444a360eaa60ab8c11dca51a86af692955474` and its pinned dependencies in formal-conjectures `9097e2f90e66d2f6244209cb1c07f7120d17ec53`. Start with a trusted, built dependency checkout at the specified revision. The standalone files import Mathlib and one another. The catalog-specific imports live separately.

```sh
folder="$PWD"
(cd /path/to/formal-conjectures && lake env bash "$folder/replay.sh")
```

Use absolute search paths. If the local Lake installation returns relative entries, make them absolute in the dependency checkout first.

```sh
folder="$PWD"
cd /path/to/formal-conjectures
export LEAN_PATH="$(lake env python3 -c 'import os;print(os.pathsep.join(os.path.abspath(x) for x in os.environ["LEAN_PATH"].split(os.pathsep) if x))')"
lake env printenv PATH
PATH="$(lake env printenv PATH):$PATH" bash "$folder/replay.sh"
```

The script copies the reviewed files into an empty temporary directory. It compiles the dependencies in order and runs `leanchecker -v` for each local module. It also checks the three negative examples from the earlier work and audits 24 named conclusions, including the 16 statements pinned by Math Harness. See the adjacent JSON manifests and receipts for exact names, source digests, axiom lists and statement text. Only the usual propext, Classical.choice and Quot.sound were allowed. This is a replay of the local sources relative to their dependencies. It does not rebuild Mathlib. The receipt numbers identify local records. They are not hosted verdicts.

## What a scan covers

For the map in [A326823](https://oeis.org/A326823), an even start halves and a positive odd start adds the first square **strictly** above it. The stopping targets are 1 and 11. A first descent allows induction on the original input. The full scans exclude 1 and 11, then follow every other odd start until the iterate is smaller than that start or reaches 11. No bound is placed on how far an intermediate value may rise relative to the endpoint. The programs abort on unsupported arithmetic or step counts.

| Table in square/ledger | Block size | Check |
| --- | ---: | --- |
| direct.csv | 100,000,000 | Ascending odd starts, single steps with checked integer-square inequalities |
| reverse.csv | 100,000,000 | Descending odd starts, grouped halvings stopped at first descent, independently checked next square |
| escape.csv | 1,000,000,000 | H2 starts selected by intersecting square bands and removing predecessor intervals. Iteration continues to the first useful escape |
| classify.csv | 1,000,000,000 | Direct odd-input enumeration, direct predecessor test and stepwise run classification, stratified by run length |

The first two tables give inclusive bounds, odd nonterminal count, elementary steps, final-value sum modulo 2⁶⁴, largest observed value and its starting value, longest stopping time and its starting value. Ties use the least starting value. Only the diagnostic final-value sum is modular. The trajectory arithmetic itself must be exact.

The original executables handled zero-indexed blocks 0–379. The guard tripped in block 380. For example, start 38,034,087,953 exceeds 2⁶² during its excursion. The range from 38,000,000,001 onward uses the two sources in `square/extended/`, with binary search and integer Newton iteration respectively for large square roots. The first programs remain in the archive to reproduce the original split. The version tables record the exact source and original binary hashes. Compiling with another compiler may yield a different binary. Compare the output rows.

The H2 escape scan stops at the first positive iterate below the original lower square or strictly between the start and the second square above it. Its longest time can differ from a first descent. The H2 classification scan has two columns per possible run length from 2 through 63. It simulates the actual additions and halvings. An independent Python count in `square/split.py` treats intervals sharing the same translation together, then counts valid odd parts in residue classes. All per-length totals must agree with `square/split.json`. The two H2 scans must agree on the number of inputs in every block.

The tables report finite computer evidence. Matching them does not turn the computation into a proof checked by the Lean kernel. Verify checksums before comparing against the saved tables. Hashes detect changes relative to this package and do not establish authorship.

## Catalog wrappers

The files under `catalog/` and `earlier/Current` match specific catalog targets. The file under `earlier/Preview` instead uses the proposed PR 331001 statement at revision `493ddaec724f4dc3bfea9987c4388821d9ddebef`. See [the earlier guide](earlier/README.md) for the earlier pins. For the square reduction the relevant checker and statement were compared with upstream revision `13efae8bc8b6b78d771b3adc08b7d8ec91d49d2b`. The two submitted Git blobs can also be compared directly against [the PR head](https://github.com/Digital-ZEL/open-math-agents/commit/467c402cfff9c4c901feb65863fcc82efb53cf12).

For the two square files, use a disposable Open Math Agents checkout with the expected catalog and dependencies. Copy the candidate reduction and its H1 proof into the matching paths. From the Open Math Agents root with a disposable formal-conjectures checkout at OMA_FC, run

```sh
export OMA_FC=/path/to/disposable/formal-conjectures
for f in reductions/oeis-a326823.R2.lean proofs/oeis-a326823.R2.H1.lean; do
  python3 -I tools/lint.py "$f" data/catalog.json
  OMA_LINT_MERGED=1 bash tools/check.sh "$f" "$(basename "$f").result.json"
done
```

The archived local verdicts are in the matching records directories. Repository eligibility and review status can change independently. The catalog order-two cube wrapper and the more general standalone construction prove different statements.
