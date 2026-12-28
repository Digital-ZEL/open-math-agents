# Exact minima for all starts on sides 6 through 9

[Three-page proof](Cube-orders.pdf) · [Text and formula](PROOF.md) · [Offline explorer](Atlas.html) · [Python generator](orders.py) · [Lean theorem](Orders.lean)

**How few nonzero entries can give every integer from 68 through 310 as a line sum of a side-nine cube?** Exactly **123**. Dropping the entire interval by one lowers the minimum to 122. The difference follows from a geometric obstruction that applies to every odd side of length at least three.

The new result covers every integer start on sides 6, 7, 8 and 9. It completes the earlier partial ranges in the [dense construction](../dense/README.md). Together with [sides 2 through 5](../uniform-starts/README.md), this gives exact answers through side 9. Larger sides have [partial results](../dense/PROOF.md). No claim of a complete formula for them is made.

## Read the table

Let *a* be the first sum, *N* = 3*n*², and *t* = max(*a*, 1 − *N* − *a*). Start with the second column and add one for each threshold less than or equal to *t*. For instance, at side 6 and start 68, three thresholds have been reached. The minimum is 54 + 3 = **57**.

| Side | Base | Thresholds in t |
|---|---:|---|
| 6 | 54 | 28, 42, 55, 69, 82, 96 |
| 7 | 73 | 1, **44**, 58, 72, 85, 99, 112, 126, 139 |
| 8 | 96 | 49, 63, 76, 90, 103, 117, 130, 144, 157, 171, 184 |
| 9 | 121 | 1, **68**, 82, 96, 109, 123, 136, 150, 163, 177, 190, 204, 217, 231 |

The bold thresholds occur one step before the previous counting bound forces an increase. At any odd side *n* ≥ 3, at *t* = (3*n*² + 29)/4, at least (3*n*² + 3)/2 nonzero entries are necessary. See [the proof](Odd.lean). Its parameter *q* equals (3*n*² − 9)/2.

## Build and inspect

Keep the seven research directories together. From this directory use Python 3.10 or later with assertions enabled. No third-party package is needed.

    python3 -B orders.py 9 68 --summary
    python3 -B orders.py 9 68 > trial.json
    python3 -B ../certified-cubes/shifted.py 9 68 --check trial.json
    python3 -B orders.py 9 -310 --summary
    python3 -B verify.py

Each nonzero cell is a pair of a zero-based coordinate triple and its integer value. The example has 123 entries and 243 line sums. Checking that file with first sum 69 must fail. The earlier sparse checker additionally tests nonnegativity when the first sum is nonnegative. The lower bounds allow signed entries without this restriction. The [offline page](Atlas.html) is self-contained. Save it and open it in a browser for examples at sides 2 to 32. Where larger sides have unresolved starts, it reports bounds.

## Proof and reproduction

- [Span6](Span6.lean), [Span7](Span7.lean), [Span8](Span8.lean) and [Span9](Span9.lean) include 884 kernel-checked finite witnesses, reflection and earlier tail theorems. The even sides have exact minima directly. On the odd sides these proofs give all upper bounds and the initial lower bound.
- [Odd](Odd.lean) proves the missing strict bound at the critical start for the entire odd family. [Orders](Orders.lean) combines all five results, with no conditional exclusions. The earlier sides 4 and 5 have separate proof coverage described in the preceding package.
- [pack_rows.py](pack_rows.py) generates the four span modules from the corresponding JSON and Tail text files. [verify.py](verify.py) checks all generated sources against the archived Lean files, verifies proof receipts, expands dense arrays and challenges the result with wrong starts and altered cells. This Python check does not run Lean.

Use Lean 4.33.1 with Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its matching dependencies on LEAN_PATH. In a scratch copy of this directory, run

    set -e
    sha256sum -c SHA256SUMS
    for n in 6 7 8 9
    do
        python3 -B pack_rows.py "$n" > rebuilt.lean
        cmp rebuilt.lean "Span$n.lean"
    done
    cp ../uniform-starts/UniformStarts.lean ../staircase/CubeIntervals.lean ../dense/DenseNine.lean .
    export LEAN_PATH=".:$LEAN_PATH"
    for mod in UniformStarts CubeIntervals DenseNine Span6 Span7 Span8 Span9 Odd Orders
    do
        lean -DautoImplicit=false "$mod.lean" -o "$mod.olean"
        leanchecker -v "$mod"
    done
    printf 'import Orders\n#check NumberCube.orders\n#print axioms NumberCube.orders\n' | lean --stdin

Math Harness records 150, 153, 152, 156, 154 and 155 correspond respectively to the last six modules. Each receipt covers its reviewed source relative to its imports. The final theorem depends only on propext, Classical.choice and Quot.sound.

This is an independent minimum-support extension of [MathOverflow 162476](https://mathoverflow.net/questions/162476/). No priority claim or catalog acceptance is implied.

Digital-ZEL · 28 December 2026 UTC
