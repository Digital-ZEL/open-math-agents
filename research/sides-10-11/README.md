# Every integer start on sides 10 and 11

[Three-page proof](Cube-sides.pdf) · [Text and thresholds](PROOF.md) · [Offline explorer](Atlas.html) · [Cube generator](solve.py) · [Side 10 in Lean](Ten.lean) · [Side 11 in Lean](Eleven.lean)

The line sums of a side-ten cube can be exactly **224 through 523** with **161 nonzero cells**. No smaller support works, even with negative entries. On side eleven the interval **98 through 460** requires **183** cells. The previous counting bound would allow 182. The geometry rules this out.

## The formula

For a side *n* with prescribed first sum *a*, write *N* = 3*n*² and *t* = max(*a*, 1 − *N* − *a*). Let *k* = max(0, ⌊(2(*N* − *t*) + 10)/27⌋).

- **Side 10** has minimum max(150, 167 − *k*).
- **Side 11** has minimum 181 for *t* ≤ 0, 182 for 1 through 97, 183 for 98, and 202 − *k* for *t* ≥ 99.

This extends the [previous results](../boundary/README.md) through side 11. Larger sides still have [partial results](../dense/PROOF.md). The older releases document the coverage available when each was written.

## Inspect an example

Save [Atlas.html](Atlas.html) and open it locally. Select an interval, locate a particular sum and download its cube. The page gives exact answers through side 11 and shows bounds where needed on sides 12 through 32.

For the command line, keep the eight research directories together. In this directory use Python 3.10 or later with assertions enabled.

    python3 -B solve.py 10 224 --summary
    python3 -B solve.py 10 224 > example.json
    python3 -B ../certified-cubes/shifted.py 10 224 --check example.json
    python3 -B solve.py 11 98 --summary
    python3 -B verify.py

The first example contains 161 coordinate and value pairs. All coordinates are zero-based. Checking the same file at start 225 must fail. The sparse checker additionally tests nonnegativity for nonnegative starts. The lower bounds allow all integer entries.

## Proof coverage

[Ten.lean](Ten.lean) and [Eleven.lean](Eleven.lean) give unconditional minimum theorems. They use the earlier general lower bound, [odd-side exclusion](../boundary/Odd.lean) and constant maximum. The five Ten and eight Eleven numbered modules check 977 explicit arrays by kernel reduction. [tencerts.py](tencerts.py) and [eleven.py](eleven.py) generate them from [side10.json](side10.json) and [side11.json](side11.json) using the [certificate encoder](../boundary/pack_rows.py). The placement search is unnecessary for verification.

The Python verifier compares each source with its recorded proof and regenerates the finite certificates. It sums dense cubes in all directions and checks against independent threshold lists. Each Math Harness receipt covers its reviewed source relative to its imports. The final theorems depend only on propext, Classical.choice and Quot.sound.

## Replay in Lean

In a scratch copy of this directory use Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` with dependencies on LEAN_PATH.

    set -e
    sha256sum -c SHA256SUMS
    python3 -B verify.py
    cp ../uniform-starts/UniformStarts.lean ../staircase/CubeIntervals.lean ../dense/DenseNine.lean ../boundary/Odd.lean .
    export LEAN_PATH=".:$LEAN_PATH"
    for mod in UniformStarts CubeIntervals DenseNine Odd Ten1 Ten2 Ten3 Ten4 Ten5 Ten Eleven1 Eleven2 Eleven3 Eleven4 Eleven5 Eleven6 Eleven7 Eleven8 Eleven
    do
        lean -DautoImplicit=false "$mod.lean" -o "$mod.olean"
        leanchecker -v "$mod"
    done
    printf 'import Ten\nimport Eleven\n#print axioms NumberCube.ten_all\n#print axioms NumberCube.eleven_all\n' | lean --stdin

This is independent research extending [MathOverflow 162476](https://mathoverflow.net/questions/162476/). No priority or catalog acceptance is claimed.

Digital-ZEL · 28 December 2026 UTC
