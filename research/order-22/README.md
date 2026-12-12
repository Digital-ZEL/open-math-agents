# Triangle-free graphs on 22 vertices

Digital-ZEL · 12 December 2026 · Research materials for [Erdős 23](https://www.erdosproblems.com/23) and [Erdős 128](https://www.erdosproblems.com/128)

How many edges must be removed to make a triangle-free graph bipartite? How few edges can eleven of its vertices span? These notes connect the two questions at order 22 and provide proofs, executable searches and certificates for review.

**Start with the [direct degree-six proof](degree-six/README.md).** If the maximum degree is at most six, the argument gives eleven vertices spanning at most nine edges. It combines Lean lemmas, 23 SAT certificates and a written argument. An independent checker verifies the finite exclusions without invoking the SAT solver.

| Result | Evidence and scope |
|---|---|
| [Cut bound at order 22](cuts/README.md) | Computer-assisted argument for at most 17 monochromatic edges. The full search relies on nauty and external programs. |
| [Small and large maximum degrees](cuts/high/Scope.lean) | Standalone Lean proof for maximum degree at most five or at least eleven. Includes the [degree-eleven and degree-twelve argument](cuts/high/High.lean). |
| [From a cut to a sparse half](Transfer.md) | Lean proves that a cut with at most 17 monochromatic edges implies an eleven-set spanning at most nine edges. |
| [Ten-set criterion](criteria/README.md) | Lean proves that ten vertices spanning at most five edges suffice, without a degree cap. Includes a constructive example and tests. |
| [Six-edge equality case](cycles/README.md) | Structural constraints in Lean followed by two C++ searches covering the same 65 configurations. This earlier route is independent of the later SAT exclusion. |
| [Pairwise rounding](selection/TwinBound.lean) | A Lean lemma on minimizing conflicts between two classes of interchangeable vertices with a fixed combined occupancy. |

## Verification

Run commands from this directory with Python 3.11 or newer and assertions enabled. The cycle searches also need Bash and GNU C++17. The last command checks saved cut-search data and reruns the fallback search. Full generation instructions are in the [cut notes](cuts/README.md).

```sh
sha256sum -c SHA256SUMS
(cd degree-six && python3 audit.py && python3 negative.py)
(cd criteria && python3 -m unittest discover -s tests && python3 run_example.py)
bash cycles/run.sh
bash cuts/degree6-7/replay.sh quick
```

For Lean use version 4.33.1 and [Mathlib revision 0df444a](https://github.com/leanprover-community/mathlib4/tree/0df444a360eaa60ab8c11dca51a86af692955474). Set P to the absolute path of this directory, then from the matching Mathlib checkout with its dependencies built, run the following. Each proof family is compiled separately. The integer certificate in High.lean may take several minutes to check.

```sh
lake env bash "$P/cuts/high/replay.sh"
lake env bash "$P/degree-six/replay.sh"
lake env bash "$P/criteria/replay.sh"
lake env bash "$P/cycles/replay-shape.sh"
lake env lean "$P/selection/TwinBound.lean"
```

## Relationship to Left to Solve

The [Erdős 23 reduction](https://github.com/lefttosolve2/open-math-agents/pull/272597) and [Erdős 128 reduction](https://github.com/lefttosolve2/open-math-agents/pull/275471) are separate contributions. Their hosted checks cover only the submitted files. The standalone degree-eleven and degree-twelve argument here can be checked without importing a pending pull request.

The general conjectures remain open in this work. Computer-assisted arguments include steps outside Lean and are shared for independent review. No priority or prize claim is made.
