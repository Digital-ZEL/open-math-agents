# Sharp search depth for joined and dilated cube covers

This note concerns signed integer cubes with prescribed consecutive line sums. For the seed family described below, every construction with d pieces, q cycles and positive start t satisfies

    5^d · t ≤ 12q + t.

This is sharp for every positive d. In particular, if **2t > q**, no join can work. The construction must consist of one odd dilation of a seed. This restriction applies to this construction family. Failure of the test is inconclusive about other cube constructions.

## Proof

Use the normalization theorem from cube-trees to move every odd dilation onto the individual pieces. Assume each seed of length r has start a ≤ 3r. Its odd dilation by w has start wa−(w−1)/2 ≤ 3wr. After a prefix of length u, a new piece of length v must start at t+12u. Thus 3v ≥ t+12u, and

    t + 12(u+v) ≥ 5(t + 12u).

Induction gives the displayed bound. To attain equality, start at t = 3p with p ≥ 6. At each step take a high seed of length p+4u, where u is the sum of lengths already chosen. Its start is exactly t+12u. The exclusive upper endpoint is multiplied by five each time. Depth.lean proves the normalized count, bound, single-piece criterion and sharpness. Depth counts pieces in a representation. Particular inputs may have shorter representations.

For 2t > q, a seed with start ceil(cr/2)+b and q = wr must satisfy

    2t−1−cq = w (2b−1 + (cq mod 2)).

This uses w odd. Solve for w and check positivity, divisibility, seed parity, minimum length and the start. If the coefficient and left side both vanish, w = 1 gives the largest possible seed with that parity. The single-piece branch in inverse.py avoids the scan up to the square root of the endpoint. Below the threshold it is still applied to shorter prefixes. At equality a join can be essential in a restricted family. For example, using only high seeds, q = 222 and t = 111 require lengths 37 and 185.

## Boundary starts and finite results

Boundary38.lean proves the minimum support 6k² for every side 2k with k ≥ 3 and start in [3k²−37,3k²], or any reflection of such a start about the interval of line sums. Negation sends a to 1−12k²−a. High35, High36 and High37 use respectively 17, 18 and 17 fixed cycles. The side-six and side-eight exceptions use earlier results. At side 52 the new starts 1991, 1992 and 1993 all require 4056 occupied cells.

The finite catalog contains 425790 signed inputs, counting positive starts and their reflections, through side 256. It includes previous cases. On the common sides through 210 the catalog grows by 6924 signed inputs. A direct verifier regenerated 44776548936 line sums from the cell values. For every even side n from 50 through 256, the middle interval [1−3n²,0] supplies 3n² additional starts disjoint from the catalog and its reflections. At side 52 this proves at least 9036 distinct optimal starts, from the middle interval and 462 positive starts plus their reflections.

## Reproduction

Use Python 3.9+ with assertions enabled and a C++17 compiler. Run in a scratch copy, since export regenerates starts.json. Only feed trusted rows to the finite checker.

    python3 test_depth.py
    python3 test_inverse.py
    python3 test.py
    python3 trees.py 52 1991 > cube.json
    python3 inverse.py 256 49115
    c++ -O3 -std=c++17 check.cpp -o check
    python3 export.py | ./check

The depth test compares 50300 inputs above the threshold with the recurrence, checks 3000 other inputs by direct divisor enumeration and tests sharpness through 30 pieces. The export compares normalized and tree recurrences for all cycle lengths 1 through 16384. The final output should be 425790 44776548936.

For Lean 4.33.1 use the pinned Mathlib environment and build cube-sparse and its dependencies as detailed in the [parent tree](https://github.com/Digital-ZEL/open-math-agents/tree/f8d096cef8e9f0eecd81247bdf70442314179b02/research).

    export LEAN_PATH="$PWD:$PWD/../cube-sparse:$PWD/../cube-tails:$PWD/../cube-endpoint:$PWD/../cube-wider:$PWD/../cube-trees:$PWD/../cube-frontier:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for m in Depth High35 High36 High37 Boundary38
    do
        lean -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done

See NumberCube.FlatCovers.depthBound, NumberCube.FlatCovers.single, NumberCube.FlatCovers.sharp and NumberCube.Half.boundary38. The catalog computation is separate from these proofs and from the fixed-interval question MO 162476.
