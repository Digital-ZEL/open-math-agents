# Exact minimum support for sides 19, 20, 21 and 22

[Three-page proof](Cube-nineteen.pdf) · [Text proof](PROOF.md) · [Offline explorer](Atlas.html) · [Generator](cubes19.py) · [General lower bound](SharpFloor.lean)

A signed integer cube on side 19 can realize each sum from 791 through 1873 exactly once with **580 nonzero cells**. No smaller support works. Raising the first sum to 792 requires 581.

For side *n* take *N* = 3*n*² and *t* = max(*a*, 1 − *N* − *a*) for first sum *a*. For *t* ≤ 0 the minimum is ⌊*N*/2⌋. Otherwise take *k* = max(0, ⌊(*B* − 2*t*)/27⌋).

| Side | B | Minimum for positive t | Exception | Finite cases |
|---|---:|---|---|---:|
| 19 | 2176 | max(542, 602 − k) | 543 at 278 | [1616](side19.json) |
| 20 | 2410 | max(600, 667 − k) | None | [1791](side20.json) |
| 21 | 2647 | max(662, 735 − k) | 663 at 338 | [1972](side21.json) |
| 22 | 2914 | max(726, 807 − k) | None | [2169](side22.json) |

The [earlier results](../eighteen/README.md) and this package cover every integer start on sides 2 through 22. The question for arbitrary larger sides remains open. This is independent work on prescribed intervals extending [MathOverflow 162476](https://mathoverflow.net/questions/162476/). No priority or catalog acceptance is claimed.

## Try the examples

Download the research folders together. Use Python 3.11 or later with assertions enabled from this directory. The explorer works as a standalone file in a browser. It checks each line when displaying a cube.

    python3 -B cubes19.py 19 791 --summary
    python3 -B cubes19.py 19 791 > example.json
    python3 -B ../certified-cubes/shifted.py 19 791 --check example.json
    python3 -B cubes19.py 20 300 --factor 3 --summary
    python3 -B cubes19.py 19 278 --factor 3 --upper --summary

The second example expands side 20 to side 60, with start 2696 and minimum 5400. The last example gives only an upper bound of 4887 at side 57, start 2498. The [odd-factor proof](../twelve/PROOF.md) is separate from the Lean results. The optional `--upper` flag permits a lift without a matching lower bound. Coordinates start at zero.

## Check the evidence

    sha256sum -c SHA256SUMS
    python3 -B geometry.py
    python3 -B lift_index.py
    python3 -B verify.py

- [Geometry replay](geometry.py) checks the exchanges in [switches.json](switches.json) and compares two resulting layouts with 818 arrays on side 19.
- [Lift eligibility](lift_index.py) checks the placement hypotheses for finite seeds improving the uniform bound. Reflection preserves these hypotheses.
- [Verification](verify.py) checks all table ranges and regenerated certificates, reconstructs dense cubes for both signs and tests incorrect starts and altered entries.
- [Nineteen](Nineteen.lean) and [Twenty](Twenty.lean) combine 298 finite modules with the reflected lower bound and the uniform construction. The two encoders are [certs19.py](certs19.py) and [certs20.py](certs20.py).
- For sides 21 and 22, [changes.py](changes.py) regenerates 52 modules proving sharpness at the 310 reflected starts immediately before and after increases. See [the first change at side 21](Change21Part1.lean). The finite tables and arithmetic verifier cover the intervening starts. There is no all-start Lean theorem here for these two sides.

A receipt checks its named module relative to local imports. Verification of the recorded hashes and statements does not rerun the kernel. For a fresh replay use a scratch copy, Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` with dependencies on LEAN_PATH. In Bash run

    set -e
    cp ../uniform-starts/UniformStarts.lean ../staircase/CubeIntervals.lean ../dense/DenseNine.lean ../boundary/Odd.lean .
    export LEAN_PATH=".:$LEAN_PATH"
    for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor Nineteen{1..135} Nineteen Twenty{1..163} Twenty Change21Part{1..25} Change22Part{1..27}
    do
        lean -DautoImplicit=false "$m.lean" -o "$m.olean"
        leanchecker -v "$m"
    done
    printf 'import Nineteen\nimport Twenty\n#print axioms NumberCube.nineteen_all\n#print axioms NumberCube.twenty_all\n' | lean --stdin

Digital-ZEL · 28 December 2026 UTC
