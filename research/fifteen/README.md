# Exact minimum support for every interval on side 15

[Three-page proof](Cube-fifteen.pdf) · [Text proof](PROOF.md) · [Offline explorer](Atlas.html) · [Cube generator](cubes15.py) · [Lean theorem](Fifteen.lean)

A cube with side 15 can realize line sums **459 through 1133** with **359 nonzero cells**. No smaller support works, even with signed integer entries. The minimum rises to 360 when the first target is 460.

Set *t* = max(*a*, −674 − *a*) for first target *a*. Use 337 cells when *t* ≤ 0 and 339 when *t* = 176. Otherwise the answer is **max(338, 375 − max(0, ⌊(1351 − 2t)/27⌋))**.

This extends the [previous release](../fourteen/README.md) through side fifteen. On side 16, starts **544 through 557** and **−1324 through −1311** need exactly **411 cells**. The counting bound gives 427 − 16 throughout this interval. Four side-eight blocks supply the positions. The [additional theorem](Extra16.lean) verifies the labels and the lower bound. Use Python to access those cases. The offline explorer covers the earlier general bounds on side 16. Many larger intervals remain open.

## Build an example

Save Atlas.html and open it locally. Pick an interval, inspect the cells on a line and export a cube. The explorer gives all starts on sides 2 through 15 and shows bounds on larger sides through 32. Use the Python generator for additional [odd-factor constructions](../twelve/PROOF.md).

Keep all twelve research directories together. In this directory use Python 3.10 or later with assertions enabled.

    python3 -B cubes15.py 15 459 > example.json
    python3 -B ../certified-cubes/shifted.py 15 459 --check example.json
    python3 -B cubes15.py 15 176 --summary
    python3 -B cubes15.py 15 446 --factor 3 --summary
    python3 -B cubes15.py 16 557 --summary
    python3 -B geometry.py
    python3 -B verify.py

Coordinates start at zero. The first file must fail at start 460. With a factor, the inputs describe the smaller cube. Factor three here gives side 45 at 4010 with 3222 cells. A rejected lift says nothing about the true minimum. The general placement proof is written separately.

## Check the construction and theorem

[geometry.py](geometry.py) uses [switches.json](switches.json) to reconstruct two layouts from smaller blocks, checks occupation along all three axes after each exchange and compares the final positions with 512 arrays. The zero-start example has a separate layout.

[certs15.py](certs15.py) regenerates 40 Lean modules from [side15.json](side15.json) with the [earlier encoder](../boundary/pack_rows.py). [verify.py](verify.py) checks the recorded statements, compares the formula with a separate threshold list, sums the dense cubes, and tests altered entries and wrong starts.

The theorem uses the [uniform construction](../uniform-starts/UniformStarts.lean), [odd exception](../boundary/Odd.lean) and [counting inequality](../staircase/CubeIntervals.lean). Each Math Harness receipt covers its named module relative to its imports. Run Lean separately for kernel replay.

In a scratch copy of this directory use Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` with dependencies on LEAN_PATH.

    set -e
    sha256sum -c SHA256SUMS
    python3 -B verify.py
    cp ../uniform-starts/UniformStarts.lean ../staircase/CubeIntervals.lean ../dense/DenseNine.lean ../boundary/Odd.lean .
    export LEAN_PATH=".:$LEAN_PATH"
    for mod in UniformStarts CubeIntervals DenseNine Odd Fifteen1 Fifteen2 Fifteen3 Fifteen4 Fifteen5 Fifteen6 Fifteen7 Fifteen8 Fifteen9 Fifteen10 Fifteen11 Fifteen12 Fifteen13 Fifteen14 Fifteen15 Fifteen16 Fifteen17 Fifteen18 Fifteen19 Fifteen20 Fifteen21 Fifteen22 Fifteen23 Fifteen24 Fifteen25 Fifteen26 Fifteen27 Fifteen28 Fifteen29 Fifteen30 Fifteen31 Fifteen32 Fifteen33 Fifteen34 Fifteen35 Fifteen36 Fifteen37 Fifteen38 Fifteen39 Fifteen40 Fifteen Extra16
    do
        lean -DautoImplicit=false "$mod.lean" -o "$mod.olean"
        leanchecker -v "$mod"
    done
    printf 'import Fifteen\n#print axioms NumberCube.fifteen_all\n' | lean --stdin

This is independent research extending [MathOverflow 162476](https://mathoverflow.net/questions/162476/). No priority or catalog acceptance is claimed.

Digital-ZEL · 28 December 2026 UTC
