# Exact minimum support for every interval on side 16

[Three-page proof](Cube-sixteen.pdf) · [Text proof](PROOF.md) · [Offline explorer](Atlas.html) · [Cube generator](cubes16.py) · [Lean theorem](Sixteen.lean)

A cube with side 16 can realize line sums **543 through 1310** with **410 nonzero cells**. No smaller support works, even with signed integer entries. The minimum rises to 411 when the first target is 544.

Set *t* = max(*a*, −767 − *a*) for first target *a*. The exact minimum is

> **max(384, 427 − max(0, ⌊(1546 − 2t)/27⌋)).**

This extends the [previous release](../fifteen/README.md) through side sixteen. On side 17, starts **616 through 629** and **−1495 through −1482** need **464 cells**. The [additional theorem](Extra17.lean) verifies all 28 cases. Use Python for those cases. The explorer displays earlier general bounds on side 17. Other starts on larger sides remain open.

## Build an example

Save Atlas.html and open it locally. Pick an interval, inspect the cells on a line and export a cube. The explorer gives all starts on sides 2 through 16 and shows bounds on larger sides through 32. Use the Python generator for additional [odd-factor constructions](../twelve/PROOF.md).

Keep all thirteen research directories together. In this directory use Python 3.10 or later with assertions enabled.

    python3 -B cubes16.py 16 543 > example.json
    python3 -B ../certified-cubes/shifted.py 16 543 --check example.json
    python3 -B cubes16.py 16 193 --summary
    python3 -B cubes16.py 16 543 --factor 3 --summary
    python3 -B cubes16.py 17 629 --summary
    python3 -B geometry.py
    python3 -B verify.py

Coordinates start at zero. The first file must fail at start 544. With a factor, the inputs describe the smaller cube. Factor three here gives side 48 at 4883 with 3690 cells. A rejected lift says nothing about the true minimum. The general placement proof is written separately.

## Check the construction and theorem

[geometry.py](geometry.py) uses [switches.json](switches.json) to reconstruct two layouts from smaller blocks, checks occupation along all three axes after each exchange and compares the final positions with 589 arrays. The zero-start example has a separate layout.

[certs16.py](certs16.py) regenerates 64 Lean modules from [side16.json](side16.json) with the [earlier encoder](../boundary/pack_rows.py). [verify.py](verify.py) checks the recorded statements, compares the formula with a separate threshold list, sums the dense cubes, and tests altered entries and wrong starts.

The theorem uses the [uniform construction](../uniform-starts/UniformStarts.lean) and [counting inequality](../staircase/CubeIntervals.lean). Each Math Harness receipt covers its named module relative to its imports. Run Lean separately for kernel replay.

In a scratch copy of this directory use Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` with dependencies on LEAN_PATH.

    set -e
    sha256sum -c SHA256SUMS
    python3 -B verify.py
    cp ../uniform-starts/UniformStarts.lean ../staircase/CubeIntervals.lean ../dense/DenseNine.lean .
    export LEAN_PATH=".:$LEAN_PATH"
    for mod in UniformStarts CubeIntervals DenseNine Sixteen1 Sixteen2 Sixteen3 Sixteen4 Sixteen5 Sixteen6 Sixteen7 Sixteen8 Sixteen9 Sixteen10 Sixteen11 Sixteen12 Sixteen13 Sixteen14 Sixteen15 Sixteen16 Sixteen17 Sixteen18 Sixteen19 Sixteen20 Sixteen21 Sixteen22 Sixteen23 Sixteen24 Sixteen25 Sixteen26 Sixteen27 Sixteen28 Sixteen29 Sixteen30 Sixteen31 Sixteen32 Sixteen33 Sixteen34 Sixteen35 Sixteen36 Sixteen37 Sixteen38 Sixteen39 Sixteen40 Sixteen41 Sixteen42 Sixteen43 Sixteen44 Sixteen45 Sixteen46 Sixteen47 Sixteen48 Sixteen49 Sixteen50 Sixteen51 Sixteen52 Sixteen53 Sixteen54 Sixteen55 Sixteen56 Sixteen57 Sixteen58 Sixteen59 Sixteen60 Sixteen61 Sixteen62 Sixteen63 Sixteen64 Sixteen Extra17
    do
        lean -DautoImplicit=false "$mod.lean" -o "$mod.olean"
        leanchecker -v "$mod"
    done
    printf 'import Sixteen\n#print axioms NumberCube.sixteen_all\n' | lean --stdin

This is independent research extending [MathOverflow 162476](https://mathoverflow.net/questions/162476/). No priority or catalog acceptance is claimed.

Digital-ZEL · 28 December 2026 UTC
