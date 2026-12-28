# Consecutive cube sums near half the line count

[Seven-page proof](Dense-cubes.pdf) · [Text version](PROOF.md) · [Offline explorer](Atlas.html) · [Generator](expand.py) · [Lean proof for side nine](DenseNine.lean)

**A cube of side nine needs exactly 126 nonzero cells to realize the sums 122 through 364.** Change the first sum to 150 and the minimum becomes 129. The same construction gives a formula for infinitely many larger cubes.

## The result

An integer cube of side *n* has *N* = 3*n*² axis-parallel lines. Prescribe the sums *a*, *a* + 1, …, *a* + *N* − 1, in any order. Write *t* = max(*a*, 1 − *N* − *a*) since negation swaps the starts without changing the number of nonzero cells. Write *T* = ⌈*N*/2⌉.

At every side **n = 9m**, *m* ≥ 1, the exact minimum is

- **126m²** for each of the five starts *t* = *T*, *T* − 3, *T* − 6, *T* − 9, *T* − 12.
- **135m² − max(0, ⌊(2(N − t) + 1)/27⌋)** for every *t* ≥ *T* + 28.

For other sides the [general table](PROOF.md) reaches a continuous range beginning at 3*n*²/2 + O(*n*), improving the previous leading term of 9*n*²/4. Examples of how far the continuous result extends are shown below. Isolated proved levels are listed separately in the proof.

| Side | Previous first t | New first t | Minimum at new first t |
|---|---:|---:|---:|
| 9 | 190 | 150 | 129 |
| 15 | 636 | 460 | 360 |
| 16 | 733 | 558 | 412 |
| 17 | 819 | 630 | 465 |
| 18 | 717 | 514 | 507 |
| 90 | 18,213 | 12,178 | 12,603 |

The lower bound allows arbitrary integer entries. The construction at each positive start uses nonnegative integers. Many intermediate starts remain open here, including side nine at 149 and side six at 68. An unsuccessful layout search gives no impossibility result.

## How to inspect a cube

Keep the six research folders together. Download [Atlas.html](Atlas.html) and open it locally for sides 2 through 32 and starts from −10⁹ to 10⁹. Select an interval or one of the additional starts, look up any line by its sum, reflect the cube or save the nonzero entries as JSON. At unresolved starts the explorer gives bounds and an example.

Use Python 3.10 or newer with assertions enabled. From this directory run

    python3 -B expand.py 9 122 --summary
    python3 -B expand.py 9 122 > trial.json
    python3 -B ../certified-cubes/shifted.py 9 122 --check trial.json
    python3 -B verify.py --full

The checker must reject the same file if the requested start is 123. Each record is `[[x,y,z],value]` with zero-based coordinates. All other cells are zero. The generator requires *n* ≥ 6 and a start covered by the table or the five-point result. The [previous generator](../uniform-starts/examples.py) supplies a construction at arbitrary starts.

## Evidence and scope

- [DenseNine.lean](DenseNine.lean) proves all stated side-nine minima and the lower bound of 126*m*² for *n* = 9*m* when 2*t* + 24 ≥ 3*n*². Its 86 finite examples are checked by the kernel. The preceding theorem supplies the infinite final interval.
- [BlockCounts.lean](BlockCounts.lean) proves the exact possible totals of the listed side-nine block counts, the allocation lemma for shared diagonals and two arithmetic facts about the threshold and five starts.
- The general placement and remaining offset partitions use the written proof with [finite lists](extra.json) and [three side-nine layouts](three.json). In each list the cycle rows are followed by three arrays of anchors, fixed offsets and adjustable offsets. Keys of the form `n,h,k` give the side, hole size and cycle count. The lists were found by exact cover searches, some with cyclic symmetry. Verification uses only the lists and direct projection checks.
- [verify.py](verify.py) regenerates the finite Lean inputs, checks the two proof records, checks layout conditions independently of the generator, and tests arithmetic partitions, both signs and invalid inputs. The earlier [staircase package](../staircase/README.md) contains the signed lower bound, cycle labels and earlier placements.

## Replay the formal results

Use Lean 4.33.1, Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and the matching leanchecker. From this directory, with the dependencies already on LEAN_PATH, run

    python3 -B bundle.py > rebuilt.lean
    cmp rebuilt.lean DenseNine.lean
    cp ../uniform-starts/UniformStarts.lean ../staircase/CubeIntervals.lean .
    export LEAN_PATH=".:$LEAN_PATH"
    for mod in UniformStarts CubeIntervals BlockCounts DenseNine
    do
        lean -DautoImplicit=false "$mod.lean" -o "$mod.olean" && leanchecker -v "$mod" || exit 1
    done

Math Harness records 141 and 146 are reviewed replays relative to the imports. The Python checks compare their hashes and statements. Only the Lean commands run the kernel.

Independent work extending [MathOverflow 162476](https://mathoverflow.net/questions/162476/). No priority or catalog acceptance is claimed.

Digital-ZEL · 28 December 2026 UTC
