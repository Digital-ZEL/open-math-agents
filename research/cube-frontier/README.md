# A 28th boundary start for signed cubes

For every k ≥ 3 and side n = 2k, fix a start a between 3k²−27 and 3k² inclusive. An integer array can have its 3n² line sums run exactly once through a to a+3n²−1 with just 6k² nonzero cells. Negating every cell gives the reflected start 1−3n²−a. This is a prescribed-interval extension of cube-growth, separate from the MO 162476 catalog question.

The incidence lower bound holds because at most one line is empty and each occupied cell can be a singleton on at most one line. Thus 3s ≥ 2(3n²−1)−s for support s, giving s ≥ 6k² after rounding.

High27.lean constructs a cover of q ≥ 13 six-cycles for start 3q−27. Write m = q−13. Thirteen fixed rows and m moving rows produce the labels. Each row gives six cell values and six sums of cyclically consecutive values. The moving row has increments (1,1,−2,1,1,−2). The proof checks interval coverage and allows odd dilation. Boundary28.lean takes q = k² when k ≥ 4 and applies the earlier middle interval result at k = 3, where the new start is zero. The previous 27 starts use Boundary27.

## Reproduce

For side 52, q = 676 and m = 663. The 4056 occupied cells realize each sum from 2001 to 10112 once. Use Python 3.9+ with assertions and C++17 in a scratch copy.

    python3 trees.py 52 2001 > cube.json
    python3 trees.py 52 -10112 > reflected.json
    python3 test.py
    python3 export.py > rows.txt
    c++ -std=c++17 -O3 check.cpp -o check
    ./check < rows.txt

The sparse format pairs zero-based coordinates with integer cell values. The regenerated starts.json records positive starts only. The export compares joined and flattened recurrences through 11025 cycles. Feed only trusted exports to the checker. Expect 235488 signed inputs and 16673867088 line sums over even sides 6 through 210, including earlier cases. Missing starts such as 2000 on side 52 are inconclusive.

For Lean 4.33.1 use the pinned Mathlib environment and build the dependencies in the [parent research tree](https://github.com/Digital-ZEL/open-math-agents/tree/8b6b7ddb95cbd6b3707b1087fc081127dcdbf31f/research) following cube-growth/README.md. Then run

    export LEAN_PATH="$PWD:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for m in High27 Boundary28
    do
        lean -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done

The combined theorem is NumberCube.Half.boundary28.
