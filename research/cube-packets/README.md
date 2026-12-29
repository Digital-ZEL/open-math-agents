# Five independent multipliers for every start and quantitative coverage

On side n = 2k prescribe the 3n² consecutive axis-parallel sums starting at a in a signed integer cube. Write q = k² and t = max(a,1−3n²−a). The following are sufficient conditions for minimum support 6q. They concern prescribed intervals, separate from MO 162476.

## New window

Let P be any product of nonnegative powers of **5, 13, 35, 2925 and 3625**. For t ≥ 54 it suffices that

    (5t+11)P ≤ 12q+t+14,     12q+t < (5t+148)P+8.

The exponents are unique by the primes 29, 3, 7, 13 and 5 in that order. There is no residue restriction on t. In particular for 6P ≤ k all 27 starts ending at floor((12q−11P)/(5P−1)) work by the division inequalities of cube-rectangles. Different products give disjoint blocks in that range. The prime 7 now enters via 35, compared with 175 in cube-catalog. The old 18125 factor becomes 3625 times 5 and all 27 positions work. The new factor 2925 is 45 times 65. The former nine-position blocks with factor 45 remain useful outside the new products.

## Dense intervals of lengths

A packet for f extends any six-cycle cover of length x ≥ 18 and start t to all lengths fx+c through fx+c+f−1, with c satisfying

    ft+8 ≤ 12c+t+8f,    12(c+f)+t+2 ≤ ft+14f.

For the window with product fP and length n, divide n−c by f to get x and the digit. The bounds ensure x satisfies the window with product P, and such x are at least 18. With product one the initial seed has start from 3x−38 through 3x. PacketWindow.lean proves this descent and transfer to the support minimum under the packet hypotheses.

Here is the finite proof of those hypotheses. Write t = 12v+s with 0 ≤ s < 12. For a base cover of length x the computation stores each reachable length in the form

    p(x+v) − v + z.

Start at p = 1 and z = 0. For a step from (a,b) to (p,z), add a piece of length r = (p−a)(x+v)+z−b with start 12a(x+v)+12b+s. Use a template with doubled slope C and offset

    s+12b−ceil(C(z−b)/2).

The checks require p>a, p−a even, and C(p−a)=24a. Thus the parity of r is fixed and the offset identity holds for every x and v. Checking the lower length bound at x=18 and v=ceil((54−s)/12) suffices. C is respectively 6,4,3,2,1,5 for ratios 5,7,9,13,25,29/5. The last ratio is used only when the resulting p is an integer. Table indices are zero-based. seeds.py checks the underlying affine labels by symbolic cancellation of multiplicities, as in cube-catalog.

For each s and f the array FIRST in packets.py gives L. Take c = (f−1)v+L. Both packet inequalities reduce to constants because the v terms cancel. For every digit 0 ≤ d < f, test_packets.py verifies a complete chain reaching (f,L+d) and every length and offset condition above. The 79,236 digits are checked individually. This is a finite computer-assisted argument combined with the written affine identities. Lean proves the general descent independently of these numerical tables.

## Finite multiplicative nets

Take B = 5^j and sort the permitted products in [B,5B]. For consecutive p < u require

    (5T+11)u ≤ (5T+148)p.

For any 54 ≤ t ≤ T this comparison holds with t in place of T. Multiplying every product by successive powers of five repeats the coverage indefinitely. When (5T+11)B ≤ 12q+T we have x = (12q+t)/(5t+11) ≥ B. Pick consecutive scaled products with p ≤ x < u. Then p supplies the window. PacketMesh.lean proves this implication assuming the finite mesh and packet hypotheses. For t ≤ 53 use the earlier cube-catalog cutoff through 100 on even sides at least 62.

Some sufficient cutoffs for **every** positive start through T follow. All include the corresponding reflected starts. These are large theoretical guarantees. The finite sparse tests on smaller ranges are much stronger.

| j | Products including endpoints | T |
|---:|---:|---:|
| 60 | 9,915 | 31,218 |
| 80 | 27,908 | 103,060 |
| 100 | 63,437 | 228,067 |
| 180 | 584,103 | 1,711,932 |
| 240 | 1,770,001 | 5,147,060 |
| 300 | 4,212,522 | 12,979,564 |

For each row the sufficient even side is twice the ceiling of the square root of (((5T+11)5^j−T)/12). nets.json contains exact integers and the pair with the widest ratio. In particular the last row needs a sufficient side of about 3.26 × 10^108. The listed T is maximal for the displayed adjacent-ratio test. This does not imply an optimal side cutoff or exclude other covers. check_mesh.py constructs the products independently by filling in the power of 13 last, checks every gap with integers and verifies failure of the test at T+1.

## A uniform elementary bound for arbitrary T

For T ≥ 54 put A = 5T+11. Choose the least n ≥ 1 with 137((n+1)^4−1) ≥ 4A. Set U = (13·35·2925·3625)^n. Normalize the (n+1)^4 products using the four exponents from 0 through n by multiplying by the least nonnegative power of 5 that takes them to [U,5U). They remain distinct. Two consecutive products a < b have difference at most 4U/((n+1)^4−1), so Ab ≤ (A+137)a.

Set l = 4a. By Bernoulli's inequality (b/a)^l ≥ 1+l/a = 5. The products a^(l−i)b^i for i = 0 through l therefore cover one multiplicative interval from B = a^l to at least 5B with the required adjacent-ratio bound. A final upper endpoint beyond 5B is harmless in the Mesh definition. Since B ≤ (5U)^(20U), it suffices that

    12k² + T ≥ (5T+11)(5U)^(20U).

This gives a simultaneous threshold exp(exp(O(T^(1/4)))) using only elementary estimates. In particular for all sufficiently large k every positive start through c(log log k)^4 works for some c > 0.

A further qualitative consequence uses the classical lower bound for nonzero linear forms in logarithms of fixed algebraic numbers (Baker–Wüstholz). The nonzero log(b/a) is an integer combination of the logarithms of 5,13,35,2925,3625 with coefficients O(n), including the normalizing powers. Hence log(b/a) ≥ (n+1)^(−C) for a fixed C after increasing C if necessary. We may instead take l = ceil(log(5)/log(b/a)), polynomial in n. Then log B = O(n l), so some fixed δ > 0 gives simultaneous coverage through (log k)^δ for all sufficiently large k. This last argument uses the cited theorem and gives no practical value of δ. Both growth deductions are written proofs.

## Reproduction

Use Python 3 with assertions enabled. The largest integer sort and certificate reconstruction can take several minutes.

    python3 test_packets.py
    python3 check_mesh.py
    python3 test_mesh.py
    python3 mesh.py 60 80 100
    python3 packets.py 20 238059019 1424

The last command takes exponent j, half-side and positive start. Each piece is length, band index, within-band index and width. The recovered list is verified against the actual affine labels before return.

Build the [parent tree](https://github.com/Digital-ZEL/open-math-agents/tree/db80b4c52f638a28a038729e9f92650bb4b41b63/research) through cube-rise using Lean and Mathlib 4.33.1. Then run

    export LEAN_PATH="$PWD:$PWD/../cube-rise:$PWD/../cube-crest:$PWD/../cube-runs46:$PWD/../cube-period:$PWD/../cube-catalog:$PWD/../cube-powers:$PWD/../cube-rectangles:$PWD/../cube-blocks:$PWD/../cube-sparse:$PWD/../cube-tails:$PWD/../cube-endpoint:$PWD/../cube-wider:$PWD/../cube-trees:$PWD/../cube-frontier:$PWD/../cube-growth:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$PWD/../cube-chains:$LEAN_PATH"
    for m in PacketWindow PacketMesh
    do
        lean -DautoImplicit=false -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done
