# Every integer start on side 13

[Three-page proof](Cube-thirteen.pdf) · [Text proof](PROOF.md) · [Offline explorer](Atlas.html) · [Generator](cubes13.py) · [Lean theorem](Thirteen.lean)

A 13 × 13 × 13 cube needs at least **272 nonzero cells** to give its 507 axis-parallel lines the sums 377 through 883 in any order. A cube with exactly that many cells exists. Shift the interval up by one and the minimum rises to 273. Negative entries are allowed.

For first sum *a*, take *t* = max(*a*, −506 − *a*) and *k* = max(0, ⌊(1024 − 2*t*)/27⌋). The minimum is 253 for *t* ≤ 0, 255 for *t* = 134, and max(254, 282 − *k*) otherwise. At 134 the positions of two hidden cells rule out the apparent solution with 254 cells. This extends the [previous results](../twelve/README.md) to every start on sides 2 through 13.

## Additional result on side 14

[Next.lean](Next.lean) proves a minimum of 319 for every start 472 through 485 and their reflections −1072 through −1059. Four side-seven blocks contribute one 51-cycle and three 6-cycles. For 318 cells the counting argument would leave at least 78 lines, but 2 × 472 + 3 × 78 = 1178 exceeds 1177. The [14 arrays](band14.json) attain 319. Use `python3 -B cubes13.py 14 485 --summary` to check the endpoint. [band.py](band.py) generates the Lean source.

## Check an example

Save Atlas.html and open it locally. Select a start, inspect the cells on a particular line and download the example. The page also shows earlier bounds for sides 14 to 32. For the additional [odd-factor constructions](../twelve/PROOF.md) use the Python generator. Keep all ten research directories together. In this directory run Python 3.10 or later with assertions enabled.

    python3 -B cubes13.py 13 377 > example.json
    python3 -B ../certified-cubes/shifted.py 13 377 --check example.json
    python3 -B cubes13.py 13 134 --summary
    python3 -B cubes13.py 13 377 --factor 3 --summary
    python3 -B geometry.py
    python3 -B verify.py

Coordinates are zero-based. The first file must fail at start 378. With a factor, the side and start specify the smaller cube. The example gives 2,448 cells on side 39 at 3,389. Unsupported lifts are rejected. The written proof covers the placement argument for larger sides. Many larger cases remain open.

## Reproduce the result

[geometry.py](geometry.py) uses [switches.json](switches.json) to build the two layouts from small tiles. It checks each exchange and compares the resulting occupied positions with 253 negative and 133 positive examples. [certs.py](certs.py) regenerates the 16 numbered Lean modules from [side13.json](side13.json) with the [certificate encoder](../boundary/pack_rows.py).

[verify.py](verify.py) checks the records and thresholds, sums the arrays in three directions and tests corrupted examples. For a kernel replay use the following commands. Each Math Harness receipt covers its named module relative to its imports. The theorem uses the [uniform tail](../uniform-starts/UniformStarts.lean), [lower bound](../staircase/CubeIntervals.lean) and [odd-side exclusion](../boundary/Odd.lean).

In a scratch copy of this directory use Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` with dependencies on LEAN_PATH.

    set -e
    sha256sum -c SHA256SUMS
    python3 -B verify.py
    cp ../uniform-starts/UniformStarts.lean ../staircase/CubeIntervals.lean ../dense/DenseNine.lean ../boundary/Odd.lean .
    export LEAN_PATH=".:$LEAN_PATH"
    for mod in UniformStarts CubeIntervals DenseNine Odd Thirteen1 Thirteen2 Thirteen3 Thirteen4 Thirteen5 Thirteen6 Thirteen7 Thirteen8 Thirteen9 Thirteen10 Thirteen11 Thirteen12 Thirteen13 Thirteen14 Thirteen15 Thirteen16 Thirteen Next
    do
        lean -DautoImplicit=false "$mod.lean" -o "$mod.olean"
        leanchecker -v "$mod"
    done
    printf 'import Thirteen\nimport Next\n#print axioms NumberCube.Span14.sharp\n#print axioms NumberCube.thirteen_all\n' | lean --stdin

This is independent research extending [MathOverflow 162476](https://mathoverflow.net/questions/162476/). No priority or catalog acceptance is claimed.

Digital-ZEL · 28 December 2026 UTC
