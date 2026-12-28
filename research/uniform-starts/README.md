# The worst case for consecutive line sums

[Six-page proof](Uniform-starts.pdf) · [Text version](PROOF.md) · [Offline cube explorer](Atlas.html) · [Single Lean source](UniformStarts.lean) · [Earlier order-two proof](../fixed-start/PROOF.md)

**Update, 28 December 2026.** The [new intervals and explorer](../staircase/README.md) extend the last two levels below. On page four of the proof, the seventh position of the nine-cycle has been corrected from `220` to `100` in the PDF and text. The generator, Lean sources and results are unchanged.

For an integer cube of side **n ≥ 2**, prescribe the **3n²** consecutive sums of all its axis-parallel lines. The least number of nonzero cells sufficient for **every** starting integer is **⌈5n²/3⌉**. At nonnegative starts the construction can use entirely nonnegative entries. The lower bound allows arbitrary signed entries.

Let **N = 3n²**, **M = ⌈5n²/3⌉**, and let **t = max(a, 1 − N − a)** for starting integer **a**. Reflecting the cube by negation preserves its support. Here are the two final levels proved in this package.

| Side | Minimum M − 1 | Minimum M |
|---|---|---|
| n ≥ 6 divisible by three | N − 26 ≤ t ≤ N − 13 | t ≥ N − 12 |
| n ≥ 5 otherwise | N − 21 ≤ t ≤ N − 9 | t ≥ N − 8 |

For example, a cube of side 14 requires 326 cells at start 579, and 327 at 580. The minimum at start zero was determined in the [free-start result](../certified-cubes/README.md). A general classification of the intermediate starts remains open here.

## Full small-order classification

Each list gives the minimum on successive intervals of **t**. The cut points are the last values of the intervals, except that the final interval is unbounded.

| n | Cut points | Minima |
|---:|---|---|
| 2 | 2 | 6, 7 |
| 3 | 0 | 14, 15 |
| 4 | 12, 25, 38 | 24, 25, 26, 27 |
| 5 | 0, 25, 39, 52, 66 | 37, 38, 39, 40, 41, 42 |

## Evidence and scope

- [AllStarts.lean](AllStarts.lean) proves the uniform construction, the last level and the least uniform budget, with no external finite exclusions. [WeightedBound.lean](WeightedBound.lean) proves the obstruction and [FrameAll.lean](FrameAll.lean) supplies the construction. [LastThird.lean](LastThird.lean) proves the exact preceding endpoint for every side 3m ≥ 6.
- The preceding bands in the first table use the general construction on pages 4–5 of the proof, the [cycle placements](frontier.py) and [offset partitions](sharp/offsets.json). Each finite template is checked directly. These bands combine mathematical arguments and executable checks. The general Lean minimax proof does not depend on them.
- [ThreeFixed.lean](ThreeFixed.lean) proves all starts at order three. See also the [layer argument](endpoints/order-three.md).
- [SmallBands.lean](SmallBands.lean) proves the order-four and order-five minima away from four reflected starts, and bounds the possible improvement by one everywhere. [BoundaryCases.lean](BoundaryCases.lean) makes the four remaining hypotheses explicit. They are discharged separately by the [order-four arguments](endpoints/order-four.md), the [order-five common-neighbor argument](endpoints/obstruction26.md) and the [order-five projection check](endpoints/obstruction53.md). The latter also has an [alternative geometric proof](endpoints/obstruction53-hand.md). These exclusions are outside the Lean proof.
- The scripts test integer witnesses. The occupancy and projection checks exclude all signed competitors in the indicated cases, including ones with entries outside the witness ranges. No numerical search cutoff is used to prove an impossibility.

## Reproduce

Keep the sibling directories **certified-cubes**, **fixed-start** and **uniform-starts** together. In this directory, run Python 3.10 or newer with assertions enabled. The quick checks use only the standard library.

    python3 -B verify.py
    python3 -B examples.py 14 579 --summary
    python3 -B examples.py 5 53 > trial.json
    python3 -B examples.py 5 53 --check trial.json

Checking that same file with start 52 must fail. Coordinates are zero-based. A sparse entry is a pair of the form [[x,y,z],value], and omitted cells are zero. The CLI takes any integer start. Open Atlas.html locally for sides 2–32 and starts from −10⁹ through 10⁹. It checks every line on each change and distinguishes attained bounds from possible gaps.

For the standalone Lean check use Lean 4.33.1 and Mathlib revision 0df444a360eaa60ab8c11dca51a86af692955474. From a shell with these imports and leanchecker on the path, run

    python3 -B combine.py > rebuilt.lean
    cmp rebuilt.lean UniformStarts.lean
    lean -DautoImplicit=false UniformStarts.lean -o UniformStarts.olean
    LEAN_PATH=".:$LEAN_PATH" leanchecker -v UniformStarts

To repeat the modular build from the formal-conjectures checkout at 9097e2f90e66d2f6244209cb1c07f7120d17ec53 with dependencies built, run

    lake env python3 -B /absolute/path/to/uniform-starts/verify.py --lean

This rebuilds and replays 93 modules in temporary storage, compares the 37 recorded theorem statements and checks the axiom sets for 94 conclusions. Lean and the imported Mathlib build are trusted inputs. Historical Math Harness replay records are relative to their imports. Run reviewed sources only.

For the independent order-four enumeration, compile the C++17 checker. It keeps all row and column permutations, orders the four layers, and restores their permutation counts. The two support sizes yield 3,386,880 and 74,148,480 labeled masks.

    g++ -std=c++17 -O3 endpoints/planes.cpp -o planes
    ./planes
    python3 -B endpoints/exclude39.py
    python3 -B endpoints/path_check.py

The order-five witnesses may also be regenerated with the optional C++17 search and the separate triple packing script.

    python3 -B positive3/find5.py
    python3 -B positive3/outer/generate.py
    python3 -B positive3/fivegen.py --check

This is an independent optimization extension of [MathOverflow 162476](https://mathoverflow.net/questions/162476/). The research package makes no claim of acceptance by a problem catalog or priority.

Digital-ZEL · 27 December 2026
