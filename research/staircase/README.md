# Exact intervals for consecutive cube sums

[Six-page proof](Cube-intervals.pdf) · [Text version](PROOF.md) · [Offline explorer](Atlas.html) · [Lean source](CubeIntervals.lean) · [Cube generator](cubes.py)

How few cells of an integer cube can be nonzero if all its axis-parallel line sums must be consecutive and the first sum is prescribed? For side **12**, exactly **232** cells are needed for sums **312 through 743**. Moving both endpoints up by one leaves the minimum unchanged until the first sum reaches **325**, where it rises to **233**.

This result gives adjacent intervals for **every side n ≥ 6**. It extends the [uniform result and small sides](../uniform-starts/README.md) and the [earlier odd savings](../many-cycles/README.md). The proof allows competing cubes with entries of either sign.

## The formula

Let *a* be the first sum and write

- **N = 3n²**, the number of lines, and **M = ⌈5n²/3⌉**, the least number of nonzero cells sufficient for every start.
- **t = max(a, 1 − N − a)**. Negating the entries swaps these starts and preserves the number of nonzero cells.
- **b = 0** when three divides *n*, and **b = 3** otherwise.
- **k = max(0, ⌊(2(N − t) + 1 + 3b)/27⌋)**.

If **t > 0** and **k ≤ K(n)**, the exact minimum is **M − k**. Write *n* = 6*m* + *r* and read the limit *K(n)* from the corresponding column.

| Side | r = 0 | r = 1 | r = 2 | r = 3 | r = 4 | r = 5 |
|---|---:|---:|---:|---:|---:|---:|
| 6–11 | 2 | 2 | 3 | 3 | 5 | 6 |
| 12–17 | 8 | 8 | 7 | 2 | 2 | 3 |
| 18 and up | 2m² | 2m² | 2m² + 1 | 2m² + 1 | 2m² + 3 | 2m² + 4 |

At every side **6m** this includes **t ≥ 81m² − 12**. For side six the minimum is 58 at 69–81, 59 at 82–95 and 60 from 96 onward. At side 60 it is 5,800 at 8,088 and 6,000 at 10,788. The table gives sufficient ranges. Intermediate starts in general remain open here. The [earlier zero-start proof](../certified-cubes/README.md) covers a different part of the problem.

## What was verified

- [Staircase.lean](Staircase.lean) proves the lower bound for every side at least three with *t* positive. Its exactness theorem explicitly assumes a matching witness.
- [CycleLabels.lean](CycleLabels.lean) proves coverage of the labels and adjacent sums for four infinite families. [SixTail.lean](SixTail.lean) proves the full minimum for side six at *t* ≥ 69.
- General attainment uses the [block and partition proof](PROOF.md) and [finite placements](tiles.json). These steps are outside the Lean formalization. The independent polynomial identities in [verify.py](verify.py) check the four families symbolically. The program also tests the geometry, example cubes and deliberately incorrect starts.

**Correction of 28 December 2026.** Page four of the [previous proof](../uniform-starts/Uniform-starts.pdf) printed the seventh position of the nine-cycle as `220`. The correct position is `100`, between `120` and `200`. This release corrects the text and PDF and checks the printed lists against the generator. The earlier generator, Lean sources and results are unchanged.

## Generate and check a cube

Keep all five sibling folders together. Use Python 3.10 or newer with assertions enabled. From this directory run

    python3 -B verify.py --full
    python3 -B cubes.py 12 312 --summary
    python3 -B cubes.py 12 312 > trial.json
    python3 -B ../certified-cubes/shifted.py 12 312 --check trial.json

The last command checks all 432 sums. Changing 312 to 313 in that check must fail. Entries have the form `[[x,y,z],value]` with zero-based coordinates. Unlisted cells are zero. The generator rejects starts outside this theorem. Use [examples.py](../uniform-starts/examples.py) for a construction at any start.

Download and open [Atlas.html](Atlas.html) locally for sides 2–32 and integer starts between −10⁹ and 10⁹. Select a row to change intervals, locate any line by its sum or export the cube as JSON for independent checking. The page labels examples that leave a gap between the lower and upper bounds.

## Repeat the Lean verification

Use Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474`. In a shell with the built dependencies on LEAN_PATH and the matching leanchecker on PATH, run these commands from this directory.

    python3 -B bundle.py > rebuilt.lean
    cmp rebuilt.lean CubeIntervals.lean
    cp ../uniform-starts/UniformStarts.lean .
    export LEAN_PATH=".:$LEAN_PATH"
    lean -DautoImplicit=false UniformStarts.lean -o UniformStarts.olean
    leanchecker -v UniformStarts
    lean -DautoImplicit=false CubeIntervals.lean -o CubeIntervals.olean
    leanchecker -v CubeIntervals

The combined extension imports the earlier UniformStarts module. The three Math Harness receipts (132, 133 and 136) concern the separate modules with their original imports. The Python verification compares source hashes and statements with those records. A fresh kernel replay requires the Lean commands above.

Independent research extending [MathOverflow 162476](https://mathoverflow.net/questions/162476/). No priority or catalog acceptance is claimed.

Digital-ZEL · 28 December 2026 UTC
