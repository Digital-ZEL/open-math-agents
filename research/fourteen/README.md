# Exact minimum support for every interval on side 14

[Three-page proof](Cube-fourteen.pdf) · [Text proof](PROOF.md) · [Offline explorer](Atlas.html) · [Cube generator](cubes14.py) · [Lean theorem](Fourteen.lean)

A cube with side 14 can realize line sums **431 through 1018** with **315 nonzero cells**. No smaller support works, even with signed integer entries. The minimum rises to 316 when the first target is 432.

Let *a* denote the first target and *t* = max(*a*, −587 − *a*). The minimum is

> **max(294, 327 − max(0, ⌊(1186 − 2t)/27⌋)).**

The first increase occurs at 148 and the final one at 580. This extends the [previous release](../thirteen/README.md) through side fourteen. Many larger intervals remain open.

## Build an example

Save Atlas.html and open it locally. Pick an interval, inspect the cells on a line and export a cube. The explorer gives all starts on sides 2 through 14 and shows bounds on larger sides through 32. Use the Python generator for additional [odd-factor constructions](../twelve/PROOF.md).

Keep all eleven research directories together. In this directory use Python 3.10 or later with assertions enabled.

    python3 -B cubes14.py 14 431 > example.json
    python3 -B ../certified-cubes/shifted.py 14 431 --check example.json
    python3 -B cubes14.py 14 147 --summary
    python3 -B cubes14.py 14 431 --factor 3 --summary
    python3 -B geometry.py
    python3 -B verify.py

Coordinates start at zero. The first file must fail at start 432. With a factor, the inputs describe the smaller cube. Factor three here gives side 42 at 3875 with 2835 cells. A rejected lift says nothing about the true minimum. The general placement proof is written separately.

## Check the construction and theorem

[geometry.py](geometry.py) uses [switches.json](switches.json) to reconstruct two layouts from smaller blocks, checks occupation along all three axes after each exchange and compares the final positions with 454 arrays. The zero-start example has a separate layout.

[certs14.py](certs14.py) regenerates 32 Lean modules from [side14.json](side14.json) with the [earlier encoder](../boundary/pack_rows.py). [verify.py](verify.py) checks the recorded statements, compares the formula with a separate threshold list, sums the dense cubes, and tests altered entries and wrong starts.

The theorem uses the [uniform construction](../uniform-starts/UniformStarts.lean) and [counting inequality](../staircase/CubeIntervals.lean). Each Math Harness receipt covers its named module relative to its imports. Run Lean separately for kernel replay.

In a scratch copy of this directory use Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` with dependencies on LEAN_PATH.

    set -e
    sha256sum -c SHA256SUMS
    python3 -B verify.py
    cp ../uniform-starts/UniformStarts.lean ../staircase/CubeIntervals.lean ../dense/DenseNine.lean .
    export LEAN_PATH=".:$LEAN_PATH"
    for mod in UniformStarts CubeIntervals DenseNine Fourteen1 Fourteen2 Fourteen3 Fourteen4 Fourteen5 Fourteen6 Fourteen7 Fourteen8 Fourteen9 Fourteen10 Fourteen11 Fourteen12 Fourteen13 Fourteen14 Fourteen15 Fourteen16 Fourteen17 Fourteen18 Fourteen19 Fourteen20 Fourteen21 Fourteen22 Fourteen23 Fourteen24 Fourteen25 Fourteen26 Fourteen27 Fourteen28 Fourteen29 Fourteen30 Fourteen31 Fourteen32 Fourteen
    do
        lean -DautoImplicit=false "$mod.lean" -o "$mod.olean"
        leanchecker -v "$mod"
    done
    printf 'import Fourteen\n#print axioms NumberCube.fourteen_all\n' | lean --stdin

This is independent research extending [MathOverflow 162476](https://mathoverflow.net/questions/162476/). No priority or catalog acceptance is claimed.

Digital-ZEL · 28 December 2026 UTC
