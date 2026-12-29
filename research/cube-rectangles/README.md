# Many optimal starting intervals on each large even side

Let n = 2k. Prescribe the 3n² consecutive sums of the axis-parallel lines of a signed integer cube, with first sum a. The following families attain the minimum of 6k² nonzero cells. Reflection means negating every entry, taking a to 1−12k²−a.

* For every k ≥ 3, all 41 starts from 3k²−40 through 3k² and their reflections work. This extends the earlier 38-start boundary. On side 52 the additions are 1988, 1989 and 1990. High38, High39 and High40 supply the three affine seed families. Boundary41 handles the small sides separately.
* For every p = 13ⁱ5ʲ with i,j ≥ 0 and 6p ≤ k, put H = floor((12k²−11p)/(5p−1)). Every start from H−26 through H and its reflection works. The positive blocks are pairwise disjoint and lie above 53. Count these blocks separately from the first bullet because they can overlap it.

In particular, if 6·13ᴵ·5ᴶ ≤ k, there are at least 54(I+1)(J+1) distinct signed starts just from the rectangle 0 ≤ i ≤ I, 0 ≤ j ≤ J. Taking I = J = floor(log base 65 of k/6) for k ≥ 6 gives a lower bound growing quadratically in log k outside the central interval. The lower bound is not asserted to be optimal. The disjoint middle interval [1−12k²,0] can be counted separately wherever the even-middle theorem applies.

## Proof of the product blocks

Write q for the cycle count and t for the positive first sum. A cover labels q six-cycles with their vertices and incident pair sums partitioning the required interval. The earlier assembly and counting theorems give the exact support when q = k². Windows.lean proves the following sufficient condition, with p as above and t ≥ 54.

    (5t+11)p ≤ 12q+t+14      and      12q+t < (5t+148)p+8.

For p = 1 the inequalities force 0 ≤ 3q−t ≤ 38 and q ≥ 18. The first fifteen labels follow from HalfFifteen. Seed15 through Seed38 expose the unscaled cover lemmas for the remaining offsets, including nonsquare lengths.

Put m = ceil(t/3). To remove a factor of 5, replace q by floor((q−m)/5). For 13 use floor((q+8−t)/13). In both cases the new pair satisfies the displayed inequalities with p divided by the factor. The remainder gives a legal digit for the corresponding joining lemma from Growth65 or Direct13. Running these steps backwards constructs the cover.

For q = k² the definition of H gives (5p−1)H+11p ≤ 12q < (5p−1)(H+1)+11p. Substitution verifies the two inequalities for H−26 through H. Also H ≥ 80p when k ≥ 6p. If p < s and k ≥ 6s, the lower bound at s gives H(s)+27 ≤ H(p) by multiplication by 5p−1. Distinct exponent pairs have distinct products by coprimality. Reflection doubles the count because all these starts are positive and their reflected values are negative.

## Reproduction

Run in this directory with ordinary Python 3 and assertions enabled.

    python3 test_windows.py
    python3 windows.py 780
    python3 windows.py 780 5605
    python3 trees.py 52 1990 > example.json

The first test checks 15930 positive decompositions, repeats 7641 mixed cases in the opposite order, and checks 21 invalid inputs. For side 780 the unrestricted product list contains five blocks or 270 signed starts. The command for start 5605 returns a list of pieces. Each piece records its cycle count, zero-based band index and within-band index in templates.json, then dilation width. The checker in inverse.py uses differences of label multiplicities so it can work with very large lengths. The included template file stops at offset 38 for the product proof. The two later offsets are separate Lean results.

Use Lean 4.33.1 in the same Mathlib environment as the [parent research tree](https://github.com/Digital-ZEL/open-math-agents/tree/7b33e7f1e800bfe5fa7df6865af503343dccbe4f/research). Build the parent dependencies through cube-blocks first.

    export LEAN_PATH="$PWD:$PWD/../cube-blocks:$PWD/../cube-sparse:$PWD/../cube-tails:$PWD/../cube-endpoint:$PWD/../cube-wider:$PWD/../cube-trees:$PWD/../cube-frontier:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for m in $(seq -f 'Seed%g' 15 38) Windows High38 High39 High40 Boundary41
    do
        lean -DautoImplicit=false -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done

The principal results are NumberCube.Half.Growth.Direct.signedRectangles and NumberCube.Half.boundary41. These variable-side results are separate from the fixed-interval question MO 162476.
