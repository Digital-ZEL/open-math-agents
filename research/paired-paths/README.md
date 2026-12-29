# How large can one hidden cell be?

**Sharp signed bounds and exact minimum support on sides 67 and 69**

29 December 2026

Fill an n by n by n cube with integers. The sums of the N = 3n² lines parallel to the axes must be a, a+1, …, a+N−1 in some order. Write μ(n,a) for the least possible number of nonzero cells. The support is the set of those cells.

Negation exchanges starts a and 1−N−a. We work at t = max(a,1−N−a), negating the entries first when necessary. In particular the signs in the next theorem refer to this orientation.

A nonzero cell is **visible** if some line contains it and no other nonzero cell. Otherwise it is **hidden**. For odd n ≥ 3 put

    W = (N+1)/2,     q = (N−9)/2,     L = (N+29)/4.

At t = L−e for 1 ≤ e ≤ 4, a cube with W nonzero cells has exactly two hidden cells. The [preceding result](https://github.com/Digital-ZEL/open-math-agents/pull/34) bounds the sum of their absolute weights by Z = 9+eq/3. How much can one cell carry?

> **Theorem 1.** In this range each hidden weight y satisfies
>
> **−⌊Z/2⌋ ≤ y ≤ Z−3.**
>
> At the upper endpoint the other hidden weight is 3. At the lower endpoint the hidden cells have exactly two common visible neighbors.

### Both endpoints occur at every offset on side five

Each pair below comes from a different optimal array of 38 nonzero cells. Its first entry is the indicated endpoint. All 75 line sums are positive, even in the four examples with negative entries.

| Start t | Offset e | Z | Lower example (y, x) | Upper example (y, x) |
|---:|---:|---:|---:|---:|
| 25 | 1 | 20 | (−10, −1) | (17, 3) |
| 24 | 2 | 31 | (−15, −1) | (28, 3) |
| 23 | 3 | 42 | (−21, −1) | (39, 3) |
| 22 | 4 | 53 | (−26, −2) | (50, 3) |

One support works for the four lower examples and another for the four upper examples. At e = 4 different supports are necessary, on any odd side where both endpoints occur.

**Theorem 2.** On sides 67 and 69 the minimum is now determined for every integer start. One support per side suffices for all 1 ≤ t < L. The formula and certificates appear on page four.

<!-- page -->
## Counting visible weights

Assume t is positive. Every line contains a nonzero cell. Every visible cell accounts for exactly one singleton line, since two would have the same sum. With w occupied cells there are at most w singletons, so counting incidences gives 3w ≥ 2N−w. Hence w ≥ W.

Suppose w = W = q+5, and let h count the hidden cells. There are W−h singleton lines. The excess above two occupied cells per nonsingleton line is

    3W − (W−h) − 2(N−W+h) = 2−h.

Thus h ≤ 2. Write M for the sum of all cell weights and P(j) for the sum of the j smallest targets. Counting each cell on three lines gives

    M = N(2t+N−1)/6,           P(j) = j(2t+j−1)/2.

### Why the two hidden cells have separate lines

A two-cell line containing all hidden cells would give, together with the singletons outside it, q+4 distinct targets adding to M. For 1 ≤ e ≤ 4, substitution of 2t = q+19−2e gives

    6(P(q+4)−M) = 9q+21−2e(q+3) ≥ q−3 > 0.

This excludes such a line. If h = 0 some pair line exists by the excess count. If h = 1 at least two lines through the hidden cell are pairs. Both cases are impossible. Thus h = 2, every nonsingleton line is a pair and no line contains both hidden cells.

Each hidden cell has three distinct visible neighbors, one on each of its lines. Two hidden cells can have at most two neighbors in common. A common neighbor agrees in two coordinates with each hidden cell. The hidden cells must then differ in exactly two coordinates and only the other two corners of that rectangle can be common neighbors.

### How much of the total is left?

Write x and y for the two hidden weights. Let A be the set of k = q+3 visible weights. These are distinct singleton sums. Put D = sum(A)−P(k) ≥ 0. Then

    D + x + y = M − P(k) = 9 + eq/3 = Z.

The two vertices can have either sign. The key is that a neighbor with weight b supplies both b and the corresponding pair sum as distinct prescribed targets.

<!-- page -->
## Two exchanges and a forced rectangle

### Upper bound

For the cell of weight x, let B be its three neighbor weights. Adjoin the three pair sums b+x to A, and separately remove B from A. The new sets have k+3 and k−3 distinct targets. Their sums together are 2 sum(A)+3x. Since P is quadratic,

    2 sum(A) + 3x ≥ P(k+3) + P(k−3) = 2P(k) + 9.
    2D + 3x ≥ 9,       3(D+x) ≥ 9 + D.

Hence y = Z−(D+x) ≤ Z−3. Equality forces D = 0 and x = 3. Now A consists of the k smallest targets, so the three neighbors of x must carry its three largest members. Only these can leave A on adding 3.

### Lower bound

Replace all three neighbors of y in A by their pair sums with y. Call the resulting k-element set A′. Its excess over P(k) is D′ = D+3y. At least one neighbor of x did not meet y. Its weight is still in A′. Replacing it by its pair sum with x gives another k distinct targets, because all new pair lines are different from the earlier lines. Consequently

    0 ≤ D′ + x = Z + 2y.

This gives the signed lower bound. It also explains the division by two. We counted y three times in the substitutions and once in the original total.

### Equality forces two shared neighbors

Suppose y = −⌊Z/2⌋. Then D′+x is either 0 or 1. If two neighbors of x were untouched, adjoin both of their pair sums to A′ and separately remove their two weights. The same comparison as above gives

    2 sum(A′) + 2x ≥ P(k+2) + P(k−2) = 2P(k) + 4.

This would give D′+x ≥ 2. Hence exactly two neighbors are shared.

In contrast, at e = 4 and y = Z−3 the smallest neighbor of x = 3 weighs t+q. If shared, its pair sum with y would be at least t+q+6+4q/3, greater than the last target t+2q+8 since q ≥ 9. Thus the upper endpoint allows no shared neighbor there. The incidence pattern depends only on the support, proving the incompatibility.

<!-- page -->
## Every signed start on two more sides

For n = 67 or 69 put K = ⌈5n²/3⌉. Reflect the start as on page one. The exact minimum μ(n,a) is

| Reflected start | Minimum number of nonzero cells |
|---|---:|
| t ≤ 0 | W−1 |
| 1 ≤ t < L | W |
| t ≥ L | min(K, W+1+max(0, ⌊(2(t−L)−1)/27⌋)) |

The [zero-interval construction](https://github.com/Digital-ZEL/open-math-agents/pull/18) gives the first row. The incidence count proves the lower bound for the second row. The new finite tables attain it throughout. The [odd upper-range result](https://github.com/Digital-ZEL/open-math-agents/pull/26) gives the last row, including the exclusion of W at L and the unbounded constant tail. The first two jumps after reaching W are at L and L+14.

| Side | W | Last t using W | First t using W+1 | First t using K | K |
|---:|---:|---:|---:|---:|---:|
| 67 | 6,734 | 3,373 | 3,374 | 13,459 | 7,482 |
| 69 | 7,142 | 3,577 | 3,578 | 14,271 | 7,935 |

### One placement per side

On each side the support has two hidden cells with two common neighbors. Connect visible cells whenever they share a line. The graph consists of the two isolated common neighbors and a path on q+1 vertices. Its q edges supply pair sums. The six pairs through hidden cells and the q+3 singleton sums account for all N targets.

The geometry was assembled from smaller blocks and joined by switches between parallel slices. To find labels we kept the endpoints fixed and used segment reversals and exchanges of interior labels to remove repeated or missing pair sums. The proof uses only the resulting arrays. Both large supports attain the total absolute weight bound Z at e = 1, 2, 3 and 4.

The [previous frame construction](https://github.com/Digital-ZEL/open-math-agents/pull/32) already covered t through (n²+3)/4. The new starts on side 67 are 1,124–3,373 and on side 69 are 1,192–3,577. Together these give 4,636 positive starts plus 4,636 reflections in this one optimization problem.

### Reading a certificate

Decompress `paths67.xz` or `paths69.xz`. The first 3W bytes give W coordinate triples starting at zero. Next come L−1 rows of W unsigned little-endian 16-bit weights, in order from t = 1. Unlisted cells are zero. Negate the weights for the reflected start.

<!-- page -->
## Checking the results

Use Python 3.10 or later. NumPy is optional and speeds up the dense check. From the directory containing this note run

```sh
sha256sum -c SHA256SUMS
python3 -B staircase.py 67 3373 --check Cube-67-3373.json
python3 -B staircase.py 69 -17859 > reflected.json
python3 -B staircase.py 69 -17859 --check reflected.json
python3 -B extremes.py
python3 -B structure.py
python3 -B audit.py --jobs 4
python3 -B check_lean.py
```

Each large array is checked by sparse projections and by filling the cube and summing dense slices. Both signs are checked for every t from the midpoint through one beyond the last jump, and for t = 10⁴⁰. The midpoint is counted twice. The infinite tails follow from the earlier affine construction.

| Side | Signed arrays checked | Sums per method |
|---:|---:|---:|
| 67 | 40,390 | 543,932,130 |
| 69 | 42,830 | 611,740,890 |
| Total | 83,220 | 1,155,673,020 |

**Formal scope.** `SingleWeight.bounds` proves both inequalities and the forced partner weight at the upper endpoint. `Extremes.sharp` proves the eight side-five examples and their optimality. Four `Band` modules prove the individual minima at L−1 and L. The common-neighbor conclusions use the written proof on page three. The full tables are numerical certificates.

The Python receipt checker compares statements, source hashes and encoded examples. For a fresh kernel replay use Lean 4.33.1 with Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` on LEAN_PATH. From `lean` run in Bash

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor IntervalSamples \
         LastFour SingleWeight Extremes Band{67At3373,67At3374,69At3577,69At3578}
do
    lean -DautoImplicit=false -o "$m.olean" "$m.lean"
    leanchecker -v "$m"
done
```

The [source question](https://mathoverflow.net/questions/162476/) lets the interval vary. Here it is prescribed. The [catalog declaration](https://lefttosolve.com/p/mo-162476/agent.txt) fixes twelve sums and remains on hold.
