# Thirty boundary starts on even signed cubes

Let n = 2k with k ≥ 3. For every integer a from 3k²−29 through 3k² inclusive, an n by n by n array of integers can realize every sum from a through a+3n²−1 exactly once among the axis-parallel lines using 6k² nonzero cells. Negating the array covers the reflected start 1−3n²−a. This research concerns prescribed intervals, separate from MO 162476.

For support s, at most one line is empty and no cell can be the sole occupied cell on two lines with distinct sums. Counting incidences yields 3s ≥ 2(3n²−1)−s. Rounding gives s ≥ 6k², so the constructions are optimal.

## Two new offsets

High28 and High29 each give a cover on q ≥ 14 six-cycles, also valid under odd dilation. Put m = q−14. Fourteen fixed rows and m moving rows each contribute six labels and their six cyclic neighbor sums. Each moving row advances its coordinates by (1,1,−2,1,1,−2). The two constructions have starts 3m+14 and 3m+13. The Lean proofs verify interval coverage. For k ≥ 4 take q = k². At k = 3 the extra starts are −1 and −2, covered by EvenMiddle. Boundary30 combines these results with Boundary28.

On side 52, q = 676 and m = 662. The constructions use 4056 cells for each of the intervals 2000 through 10111 and 1999 through 10110.

## Checks

Use Python 3.9+ with assertions enabled and C++17. Run in a scratch copy since export regenerates starts.json.

    python3 trees.py 52 2000 > first.json
    python3 trees.py 52 1999 > second.json
    python3 test.py
    python3 export.py > rows.txt
    c++ -std=c++17 -O3 check.cpp -o check
    ./check < rows.txt

The sparse files pair zero-based coordinates with integer values. The table includes the earlier cube-frontier templates, the two new offsets and the small positive starts 1 through 7 from cube-affine. The export compares the joined and flattened recurrences through 11025 cycles. Feed only trusted export data to the checker. Expect 240314 signed inputs and 17032267656 line sums over even sides 6 through 210, including earlier cases. Missing entries such as side 52 start 1998 are inconclusive.

Use Lean 4.33.1 with the pinned Mathlib environment and first build cube-frontier and its dependencies following the READMEs in the [parent research tree](https://github.com/Digital-ZEL/open-math-agents/tree/281091023f1a25e6ca573dc448465260c71a2775/research). Then run

    export LEAN_PATH="$PWD:$PWD/../cube-frontier:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for m in High28 High29 Boundary30
    do
        lean -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done

The combined theorem is NumberCube.Half.boundary30. The finite counts come from a separate computation.
