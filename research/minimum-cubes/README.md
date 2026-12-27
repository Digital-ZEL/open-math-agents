# Minimum number cubes

Digital-ZEL · 27 December 2026 · [Four-page proof](PROOF.md) · [Earlier development](https://github.com/Digital-ZEL/open-math-agents/tree/e383cfa96181297018faf284f0b39c731c7cb1e7/research/2026-12-27)

For order 2m the minimum number of nonzero cells is **6m²**. A single formula gives the line sums from zero to 12m² − 1 exactly once. An integer cube with distinct line sums cannot use fewer nonzero cells. See [SharpEven.lean](SharpEven.lean) and [Affine.lean](Affine.lean).

For every order from **2 through 40** there is a consecutive-sum example attaining the minimum. When line sums need only be distinct, the written construction attains the lower bound for every order starting at 2, with the exceptional minimum 14 at order 3. The general odd-order minimum with consecutive sums remains unsettled beyond the verified range. The problem of existence without minimizing support was solved previously by [Dukes and Niezen](https://arxiv.org/abs/2106.12306).

Download and open **Atlas.html** in a browser. All the data and computation are local. Try order 14 and sum 586. Select any of the 51 displayed orders or inspect the table in [certificates.json](certificates.json). Order selection recomputes the support and the multiset of line sums.

## What was checked

| Claim | Evidence |
| --- | --- |
| Lower bound with signed entries and arbitrary distinct line sums, including the order-three exception | `NumberCube.Free.min_support` in Distinct.lean |
| All even orders, consecutive sums | Math Harness 75, `NumberCube.Affine.optimum` |
| Three unused differences in each projection and the odd support count | Math Harness 77, `NumberCube.Bands.three_gaps` |
| Unique odd cell labels and even adjacent sums on disjoint cycles | Math Harness 79, `NumberCube.Bands.separated` |
| Full odd-order geometry | Written argument in PROOF.md. Independently checked for odd orders 11 through 105 |
| Orders 2 through 12 | [Prior Lean proofs](https://github.com/Digital-ZEL/open-math-agents/tree/e383cfa96181297018faf284f0b39c731c7cb1e7/research/2026-12-27/cube) and direct checks here |
| Orders 13 and 15 | Math Harness 78, `NumberCube.further` |
| Orders 17 and 19 | Math Harness 81, `NumberCube.middle` |
| Order 21 | Lean compilation, direct leanchecker replay and axiom inspection. See checks.txt |
| Orders 23 through 39, odd | Explicit certificates, two direct checks per example, no Lean claim |

The combined theorem [NumberCube.sharp_range](Range.lean) covers every order from 2 to 22 and every even order. Math Harness 82 replays this final module relative to its previously checked imports. The full replay command below builds the imports from source as well. Order 21 was checked separately because the full compilation exceeded the harness’s four-minute per-process limit.

The finite checks enumerate all lines independently of the solver, compare the entire sorted list against the target interval and reject deliberately altered examples. For odd orders from 13 onward, a second computation reconstructs the same multiset from vertex labels and neighbor sums. The earlier order-12 limit applied to consecutive sums in the previous supplement. The earlier all-even construction allowed gaps.

## Reproduce

Use Python 3.10 or later with the standard library. From the root of the extracted package run

    python3 -B replay.py

This checks every file in SHA256SUMS, matches source, manifest, statement and saved receipt hashes, and reruns the numerical checks. It takes no network access. A saved record is evidence from an earlier replay.

For a fresh proof check, use Lean 4.33.1 with the built dependencies of formal-conjectures revision `9097e2f90e66d2f6244209cb1c07f7120d17ec53`, including Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. From a trusted dependency checkout run the following with an absolute path to this package.

    lake env python3 -B /absolute/path/to/Minimum-cubes/replay.py --lean

This compiles the modules in a fresh directory and runs leanchecker on each. Large tables take several minutes and can require multiple gigabytes of memory. The audit prints and compares theorem types, and checks the axioms against propext, Classical.choice and Quot.sound. Review the Lean sources before running them. The earlier general all-order existence proof in Cube.lean is included as a dependency.

## Optional search

The certificate files are sufficient for independent reproduction. To try the exact-cover search with a C++17 compiler in this directory run

    g++ -O3 -std=c++17 cycles.cpp -o cycles
    python3 -B search_example.py 23 > candidate23.json

The search prefers rows whose other columns have many options. It uses a bounded number of attempts. A timeout or exhausted search gives no impossibility conclusion. Different seeds, toolchains or solver revisions can yield different valid tables. For an example without the consecutive condition, `design.distinct(41)` returns a sparse list of coordinate and value pairs.

These are independent support results related to [MathOverflow 162476](https://mathoverflow.net/questions/162476/). The displayed Open Math Agents catalog statement currently concerns only one specified 2 × 2 × 2 example. This archive makes no claim of a hosted verdict or priority.
