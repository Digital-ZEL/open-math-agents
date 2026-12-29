# Odd dilations inside signed cube constructions

The result concerns signed integer cubes with consecutive line sums. Write n = 2k and Q = k². A construction on q six-cycles with start t realizes the interval t through t+12q−1. Two operations preserve such covers.

* Join adjacent intervals. For a prefix of u cycles at t, the next piece must start at t+12u.
* Dilate by a positive odd integer w, replacing (q,t) by (wq, wt−(w−1)/2).

## Normalization theorem

For **any** seed predicate, arbitrary trees of joins and odd dilations give exactly the same pairs as a sequence of independently dilated seeds. The order of the seeds is retained by the construction. The key equality is that dilating t+12u gives the dilated start of t plus 12wu. Successive factors combine by multiplication, and adjacent joins associate. Pushing each dilation down to its leaves removes the need to enumerate the shape of the tree.

FlatCovers.lean proves the equivalence of attainable pairs. It assumes no completeness of the seed list and makes no claim about cubes outside this family. The earlier cube-chains development supplies the geometric joining rule. The template data here are identical to its positive-slope templates. The enumeration totals are independent finite checks.

## A worked example

Side 52 has Q = 676. Start 74 uses 70 cycles with start 74 and 202 cycles with start 305 dilated by 3. The second piece starts at 914 and has 606 cycles. The two intervals are 74–913 and 914–8185. The sparse array has 4056 occupied cells. The general incidence bound implies minimality. At most one line can be empty and each occupied cell can be a singleton on at most one line, so 3s ≥ 2(3n²−1)−s. Rounding for even n gives s ≥ 3n²/2.

## Reproduction

Use Python 3.9+ and a C++17 compiler. From this directory run the following commands with assertions enabled.

    python3 trees.py 52 74 > cube.json
    python3 test.py
    python3 export.py > rows.txt
    c++ -std=c++17 -O3 check.cpp -o check
    ./check < rows.txt

The two recurrences compare bit sets for all q from 1 through 11025. Every positive seed start is at most 3q. This persists under both operations, so a prefix length u can be restricted to 5u < q. The normalized recurrence uses a final single dilated leaf. The other recurrence considers arbitrary splits and dilation of entire subtrees. Both use the same seed data. The export regenerates starts.json for even sides 6 through 210, with positive starts only. Negating a cube reflects a start a to 1−3n²−a.

Use the trusted bundled export as checker input. The checker reconstructs the cells and checks each target sum occurs exactly once. Its expected output is 229376 signed inputs and 16218762936 line sums. This includes earlier results, and missing entries imply no impossibility. The Python generator checks its own output on a dense array. JSON coordinates are zero-based.

For Lean 4.33.1, use the pinned Mathlib environment and the compiled HalfFifteen dependency from the adjacent cube-affine/lean directory. After running cube-affine/replay.sh in that environment, run

    export LEAN_PATH="$PWD:$PWD/../cube-affine/lean:$LEAN_PATH"
    lean -o FlatCovers.olean FlatCovers.lean
    leanchecker FlatCovers

The theorem is NumberCube.FlatCovers.normalization. This work concerns prescribed intervals, separate from the fixed MO 162476 catalog question.
