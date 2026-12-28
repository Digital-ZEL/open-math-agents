# Exact minimum support for every interval on side 18

[Three-page proof](Cube-eighteen.pdf) · [Text proof](PROOF.md) · [Offline explorer](Atlas.html) · [Cube generator](cubes18.py) · [Lean theorem](Eighteen.lean)

A cube with side 18 can realize line sums **473 through 1444** with **503 nonzero cells**. No smaller support works, even with signed integer entries. The minimum rises to 504 when the first target is 474.

Set *t* = max(*a*, −971 − *a*) for first target *a*. The minimum is **max(486, 540 − max(0, ⌊(1945 − 2t)/27⌋))**.

This extends the [previous release](../seventeen/README.md) through side eighteen. On side 19 take *t* = max(*a*, −1082 − *a*). Three Lean proofs cover 80 starts including reflections.

| Reflected starts | Minimum | Lean source |
|---|---:|---|
| 792 through 804 | 581 | [First interval](Band19Part1.lean) |
| 805 through 818 | 582 | [Second interval](Band19Part2.lean) |
| 819 through 831 | 583 | [Third interval](Band19Part3.lean) |

Use Python for the three intervals. The offline explorer shows the earlier general bounds on side 19. Some starts on larger sides remain open.

## Build an example

Save Atlas.html and open it locally. Pick an interval, inspect the cells on a line and export a cube. The explorer gives all starts on sides 2 through 18 and shows bounds on larger sides through 32. Use the Python generator for additional [odd-factor constructions](../twelve/PROOF.md).

Keep all fourteen research directories together. In this directory use Python 3.10 or later with assertions enabled.

    python3 -B cubes18.py 18 473 > example.json
    python3 -B ../certified-cubes/shifted.py 18 473 --check example.json
    python3 -B cubes18.py 18 244 --summary
    python3 -B cubes18.py 18 473 --factor 3 --summary
    python3 -B cubes18.py 19 831 --summary
    python3 -B geometry.py
    python3 -B verify.py

Coordinates start at zero. The first file must fail at start 474. With a factor, the inputs describe the smaller cube. Factor three here gives side 54 at 4253 with 4527 cells. A rejected lift says nothing about the true minimum. The general placement proof is written separately.

## Check the construction and theorem

[geometry.py](geometry.py) uses [switches.json](switches.json) to reconstruct two layouts from smaller blocks, checks occupation along all three axes after each exchange and compares the final positions with 742 arrays. The zero-start example has a separate layout.

[certs18.py](certs18.py) regenerates 100 Lean modules from [side18.json](side18.json) with the [earlier encoder](../boundary/pack_rows.py). [verify.py](verify.py) checks the recorded statements, compares the formula with a separate threshold list, sums the dense cubes, and tests altered entries and wrong starts.

The theorem uses the [uniform construction](../uniform-starts/UniformStarts.lean) and [counting inequality](../staircase/CubeIntervals.lean). Each Math Harness receipt covers its named module relative to its imports. Run Lean separately for kernel replay.

In Bash in a scratch copy of this directory use Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` with dependencies on LEAN_PATH.

    set -e
    sha256sum -c SHA256SUMS
    python3 -B verify.py
    cp ../uniform-starts/UniformStarts.lean ../staircase/CubeIntervals.lean ../dense/DenseNine.lean .
    export LEAN_PATH=".:$LEAN_PATH"
    for mod in UniformStarts CubeIntervals DenseNine Eighteen{1..100} Eighteen Band19Part1 Band19Part2 Band19Part3
    do
        lean -DautoImplicit=false "$mod.lean" -o "$mod.olean"
        leanchecker -v "$mod"
    done
    printf 'import Eighteen\n#print axioms NumberCube.eighteen_all\n' | lean --stdin

This is independent research extending [MathOverflow 162476](https://mathoverflow.net/questions/162476/). No priority or catalog acceptance is claimed.

Digital-ZEL · 28 December 2026 UTC
