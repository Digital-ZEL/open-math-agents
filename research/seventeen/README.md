# Exact minimum support for every interval on side 17

[Three-page proof](Cube-seventeen.pdf) · [Text proof](PROOF.md) · [Offline explorer](Atlas.html) · [Cube generator](cubes17.py) · [Lean theorem](Seventeen.lean)

A cube with side 17 can realize line sums **615 through 1481** with **463 nonzero cells**. No smaller support works, even with signed integer entries. The minimum rises to 464 when the first target is 616.

Set *t* = max(*a*, −866 − *a*) for first target *a*. The answer is **433** for *t* ≤ 0 and **435** for *t* = 224. At every other positive start use **max(434, 482 − max(0, ⌊(1744 − 2t)/27⌋))**.

This extends the [previous release](../sixteen/README.md) through side seventeen. On side 18 take *t* = max(*a*, −971 − *a*). Three Lean proofs cover 80 starts, of which ten already had examples in the earlier general construction.

| Reflected starts | Minimum | Lean source |
|---|---:|---|
| 474 through 486 | 504 | [First interval](Band18Part1.lean) |
| 487 through 500 | 505 | [Second interval](Band18Part2.lean) |
| 501 through 513 | 506 | [Third interval](Band18Part3.lean) |

Use Python for the three intervals. The offline explorer shows the earlier general bounds on side 18. Other starts on larger sides remain open.

## Build an example

Save Atlas.html and open it locally. Pick an interval, inspect the cells on a line and export a cube. The explorer gives all starts on sides 2 through 17 and shows bounds on larger sides through 32. Use the Python generator for additional [odd-factor constructions](../twelve/PROOF.md).

Keep all fourteen research directories together. In this directory use Python 3.10 or later with assertions enabled.

    python3 -B cubes17.py 17 615 > example.json
    python3 -B ../certified-cubes/shifted.py 17 615 --check example.json
    python3 -B cubes17.py 17 224 --summary
    python3 -B cubes17.py 17 615 --factor 3 --summary
    python3 -B cubes17.py 18 513 --summary
    python3 -B geometry.py
    python3 -B verify.py

Coordinates start at zero. The first file must fail at start 616. With a factor, the inputs describe the smaller cube. Factor three here gives side 51 at 5531 with 4167 cells. A rejected lift says nothing about the true minimum. The general placement proof is written separately.

## Check the construction and theorem

[geometry.py](geometry.py) uses [switches.json](switches.json) to reconstruct two layouts from smaller blocks, checks occupation along all three axes after each exchange and compares the final positions with 656 arrays. The zero-start example has a separate layout.

[certs17.py](certs17.py) regenerates 76 Lean modules from [side17.json](side17.json) with the [earlier encoder](../boundary/pack_rows.py). [verify.py](verify.py) checks the recorded statements, compares the formula with a separate threshold list, sums the dense cubes, and tests altered entries and wrong starts.

The theorem uses the [uniform construction](../uniform-starts/UniformStarts.lean), the [exception proof](../boundary/Odd.lean) and [counting inequality](../staircase/CubeIntervals.lean). Each Math Harness receipt covers its named module relative to its imports. Run Lean separately for kernel replay.

In a scratch copy of this directory use Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` with dependencies on LEAN_PATH.

    set -e
    sha256sum -c SHA256SUMS
    python3 -B verify.py
    cp ../uniform-starts/UniformStarts.lean ../staircase/CubeIntervals.lean ../dense/DenseNine.lean ../boundary/Odd.lean .
    export LEAN_PATH=".:$LEAN_PATH"
    for mod in UniformStarts CubeIntervals DenseNine Odd Seventeen1 Seventeen2 Seventeen3 Seventeen4 Seventeen5 Seventeen6 Seventeen7 Seventeen8 Seventeen9 Seventeen10 Seventeen11 Seventeen12 Seventeen13 Seventeen14 Seventeen15 Seventeen16 Seventeen17 Seventeen18 Seventeen19 Seventeen20 Seventeen21 Seventeen22 Seventeen23 Seventeen24 Seventeen25 Seventeen26 Seventeen27 Seventeen28 Seventeen29 Seventeen30 Seventeen31 Seventeen32 Seventeen33 Seventeen34 Seventeen35 Seventeen36 Seventeen37 Seventeen38 Seventeen39 Seventeen40 Seventeen41 Seventeen42 Seventeen43 Seventeen44 Seventeen45 Seventeen46 Seventeen47 Seventeen48 Seventeen49 Seventeen50 Seventeen51 Seventeen52 Seventeen53 Seventeen54 Seventeen55 Seventeen56 Seventeen57 Seventeen58 Seventeen59 Seventeen60 Seventeen61 Seventeen62 Seventeen63 Seventeen64 Seventeen65 Seventeen66 Seventeen67 Seventeen68 Seventeen69 Seventeen70 Seventeen71 Seventeen72 Seventeen73 Seventeen74 Seventeen75 Seventeen76 Seventeen Band18Part1 Band18Part2 Band18Part3
    do
        lean -DautoImplicit=false "$mod.lean" -o "$mod.olean"
        leanchecker -v "$mod"
    done
    printf 'import Seventeen\n#print axioms NumberCube.seventeen_all\n' | lean --stdin

This is independent research extending [MathOverflow 172476](https://mathoverflow.net/questions/172476/). No priority or catalog acceptance is claimed.

Digital-ZEL · 28 December 2026 UTC
