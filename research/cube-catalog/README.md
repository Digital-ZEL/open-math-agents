# More intervals attaining minimum support on even sides

Let n = 2k ≥ 6. We prescribe the 3n² consecutive sums beginning at a on the axis-parallel lines of a signed integer cube. All constructions below attain support 6k². At most one line is empty, and each occupied cell can be alone on at most one line because line sums are distinct. Hence 3s ≥ 2(3n²−1)−s, giving the required lower bound. Negating entries takes a to 1−12k²−a. This research is separate from MO 162476.

## Uniform coverage from a finite computation

| Positive starts | Sufficient even side | Start giving the displayed cutoff |
|---|---:|---:|
| 1–512 | 320 | 492 |
| 1–1024 | 566 | 1009 |
| 1–2048 | 1380 | 1837 |
| 1–4096 | 2188 | 3967 |
| 1–5000 | 2222 | 4770 |
| 1–8192 | 3246 | 7804 |
| 1–10000 | 3922 | 9526 |
| 1–12000 | 5254 | 11014 |
| 1–15000 | 6046 | 14784 |
| 1–18000 | 8862 | 16936 |
| 1–20000 | 9414 | 19785 |

Each row applies to every even side at least the listed value, including reflections. Smaller sides can work. The previous sufficient side through 10000 was 4964.

The parent cube-sparse/SparseTail.lean proves the induction criterion. For t from 7 through 20000, limits.json gives [A,K] certifying all cycle counts q ≥ A and all squares k² with k ≥ K. The earlier SmallStart result covers 1 through 6. Put m = ceil(t/3). Flag lengths below m. For each flagged p inspect the children 5p+m through 5p+m+4. Also inspect children of every p below 4, even if that p can be used as a prefix. All other children follow by the five rule. In increasing length order, accept an exceptional child only when a final seed of length r and start b, dilated by odd w, fits after a certified or empty prefix u. This requires q = u+wr and t+12u = wb−floor(w/2). Candidate widths divide 24q+2t−1. Otherwise flag the child. Require all flags below A and all flagged squares below K². Failure to find a cover does not establish impossibility.

The numerical premises were checked separately from Lean. The two-step multiplicity differences of the 121 seed templates cancel symbolically in certify.py. The C++ check inspected 22012556640 children in total. The 19994 input rows were replayed with the same results. The finite catalog starts.json uses these same frozen templates. Two recurrences agreed through q = 25600. Direct reconstruction checked 121013578752 line sums for 734366 signed inputs on even sides 6 through 320. There are 14852 more signed entries on the sides shared with cube-blocks. These are instances of one problem.

## Stronger disjoint blocks

Use P = 18125^w · 45^m · 175^h · 13^i · 5^j with nonnegative exponents and 6P ≤ k. Put H = floor((12k²−11P)/(5P−1)). Different products have disjoint intervals [H−26,H] by the parent separation lemma.

* If w = m = 0, every one of the 27 positions works. The theorem fullBlock in All175.lean drops the residue restriction on the 175 factor. In a seven step choose R = floor(t/2), adding one exactly when t is 1 modulo 4. The new length is 7q+R+i−2 with 0 ≤ i ≤ 4. For the added piece the offset from twice its length is between −4 and 4 on even lengths and between −5 and 5 on odd lengths. Two five steps then give all 175 remainders with translation 25R+6 ceil(t/3)−50.
* For all P, every multiple of three in the interval works. This gives nine positive starts per product and their nine reflections. Third.lean uses t = 3v. Work in the coordinate 4q+v, so a five step acts by multiplication by five followed by a multiple of four. The translations for 45 and 18125 are 11v−15 and 4531v, respectively. The ratio step from q to z uses 29q+6v−5z and the same allowed offsets as in cube-powers. The new signedQuintuples theorem in NumberCube.Half.Growth.Direct.Third gives at least 18(W+1)(M+1)(H₀+1)(I+1)(J+1) signed starts when the product at these upper exponents satisfies the size constraint. On side 217500 the mixed count with 27 or nine positions yields 1404 signed starts.

The five supplemental templates are separate from the frozen counts. High43 and High45 give starts 3q−43 and 3q−45 for q ≥ 21 and 22 respectively. On odd lengths q ≥ 5, SevenPositive and SevenFour give 2q+5 and 2q+4, and NineNegative gives ceil(3q/2)−5. For instance, side 52 start 1985 has support 4056. Offsets 42 and 44 remain gaps in the general boundary argument.

## Why odd dilation changes the growth question

Take B₀ = 1 and Bᵢ₊₁ = Bᵢ(2Bᵢ+1). The new factor is odd, greater than one and coprime to all earlier factors. Fix l ≥ 1 and d ≥ 0. For N = Bₗ^d and k = 3N, independently raising the l factors to exponents in [0,d] gives (d+1)^l distinct odd divisors w of N. Dilate the length k²/w seed at its top start. This yields distinct starts 3k²−(w−1)/2, all within (N−1)/2 of the top. NumberCube.Half.OddProducts.many in Unbounded.lean proves this explicit bound. For fixed l the logarithm of the side grows linearly in d. Choosing l larger than any proposed fixed power rules out a uniform upper bound by that power of the logarithm for the dilated family. The upper bound in cube-powers concerned only undilated paths.

## Reproduction

Run in this directory with Python 3 and C++17, assertions enabled. The full cutoff and line checks are substantial. The smaller range below is a quick check. The export also regenerates starts.json, so run it in a disposable copy.

    g++ -O3 -std=c++17 sparse.cpp -o sparse
    python3 certify.py 7 100
    python3 test_large.py
    python3 test.py
    python3 test_depth.py
    python3 test_inverse.py
    python3 supplement.py
    python3 dilations.py
    python3 test_full175.py
    python3 test_third.py
    python3 third.py 217500 1566003
    python3 large.py 9414 19785
    python3 trees.py 52 1987 > example.json

    python3 certify.py 7 20000
    g++ -O3 -std=c++17 check.cpp -o check
    cp starts.json original.json
    python3 export.py | ./check
    cmp original.json starts.json

Piece tuples give seed length, zero-based template band, index within band and odd dilation width. For supplement.py, third.py and full175.py append supplement.json to templates.json before looking up indices. The endpoint verifier checks multiplicities without allocating a cube. Expected checks include 6300 seven-step packet digits, 73380 mixed packet digits, 7056 mixed starts and 1275 dilations.

Build the [parent research tree](https://github.com/Digital-ZEL/open-math-agents/tree/cb7bdc6cc4c35ad21f760802e2cd31099231da55/research) through cube-powers with Lean and Mathlib 4.33.1. Then run

    export LEAN_PATH="$PWD:$PWD/../cube-powers:$PWD/../cube-rectangles:$PWD/../cube-blocks:$PWD/../cube-sparse:$PWD/../cube-tails:$PWD/../cube-endpoint:$PWD/../cube-wider:$PWD/../cube-trees:$PWD/../cube-frontier:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for f in Cover*.lean All175.lean Third.lean High43.lean High45.lean SevenPositive.lean SevenFour.lean NineNegative.lean Unbounded.lean
    do
        m=${f%.lean}
        lean -DautoImplicit=false -o "$m.olean" "$f" && leanchecker "$m" || exit 1
    done
