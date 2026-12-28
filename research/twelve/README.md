# Minimum support on side 12 and an odd-factor construction

[Three-page proof](Cube-twelve.pdf) · [Text version](PROOF.md) · [Offline explorer](Atlas.html) · [Generator](cubes12.py) · [Side 12 in Lean](Twelve.lean) · [Scaling lemmas](Lift.lean)

The minimum number of nonzero integer cells for line sums **297 through 728** on side 12 is **230**. At start 298 it is 231. Together with the [preceding results](../sides-10-11/README.md), this gives an answer at every integer start for each side from 2 through 12.

For first sum *a* let *t* = max(*a*, −431 − *a*). The side-12 minimum is **max(216, 240 − max(0, ⌊(865 − 2t)/27⌋))**.

## Build and check a cube

Open the saved Atlas.html locally to explore starts through side 12. It also displays the previous bounds for larger sides through 32. Use Python for the additional odd-factor results. Keep the nine research folders together and use Python 3.10 or newer here with assertions enabled.

    python3 -B cubes12.py 12 297 > example.json
    python3 -B ../certified-cubes/shifted.py 12 297 --check example.json
    python3 -B cubes12.py 12 122 --factor 3 --summary
    python3 -B cubes12.py 12 297 --factor 5 --summary
    python3 -B verify.py

Coordinates start at zero. The example must fail at start 298. With a factor, the two input numbers refer to the smaller cube. The examples give side 36 at 1094 with 1953 cells and side 60 at 7413 with 5750. The generator rejects unsupported lifts. A rejection gives no impossibility result.

For each odd factor m the construction turns the side-12 seed at 122 into an optimal cube of side 12m with 217m² cells and first sum 122m² − (m² − 1)/2. The proof covers other seeds as well. General placement has a written proof. Lean checks the centered permutations and the scaled lower bound. Full coverage of arbitrary larger sides remains open.

## Reproduce the proof

The twelve numbered modules check 635 arrays by kernel reduction. [certificates.py](certificates.py) regenerates them from [side12.json](side12.json) with the [earlier encoder](../boundary/pack_rows.py). The final theorem uses the [general lower bound](../staircase/CubeIntervals.lean) and [tail](../uniform-starts/UniformStarts.lean). Each Math Harness receipt covers the named module relative to its imports. The Python [verifier](verify.py) checks those records, independently sums dense cubes and tests modified examples. Kernel replay requires Lean.

In a scratch copy of this directory use Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` with dependencies on LEAN_PATH.

    set -e
    sha256sum -c SHA256SUMS
    python3 -B verify.py
    cp ../uniform-starts/UniformStarts.lean ../staircase/CubeIntervals.lean ../dense/DenseNine.lean .
    export LEAN_PATH=".:$LEAN_PATH"
    for mod in UniformStarts CubeIntervals DenseNine Twelve1 Twelve2 Twelve3 Twelve4 Twelve5 Twelve6 Twelve7 Twelve8 Twelve9 Twelve10 Twelve11 Twelve12 Twelve Lift
    do
        lean -DautoImplicit=false "$mod.lean" -o "$mod.olean"
        leanchecker -v "$mod"
    done
    printf 'import Twelve\nimport Lift\n#print axioms NumberCube.twelve_all\n#print axioms NumberCube.Lift.centered\n#print axioms NumberCube.Lift.scaled\n' | lean --stdin

This is independent research extending [MathOverflow 162476](https://mathoverflow.net/questions/162476/). No priority or catalog acceptance is claimed.

Digital-ZEL · 28 December 2026 UTC
