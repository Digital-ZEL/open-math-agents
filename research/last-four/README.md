# The last four starts on an odd cube

**Sharp structural bounds and four complete minimum-support tables**

29 December 2026

Fill an n by n by n cube with integers. The sums of its N = 3n² axis-parallel lines must be a, a+1, …, a+N−1 in some order. Let μ(n,a) be the least number of nonzero cells. Negation exchanges a and 1−N−a, so put t = max(a,1−N−a). We work after this reflection.

A nonzero cell is **visible** if it is the only nonzero cell on at least one line. Its weight is then a prescribed sum. All other nonzero cells are **hidden**. This distinction allows arbitrary signs.

For odd n ≥ 3 write

    q = (N−9)/2,     W = (N+1)/2 = q+5,     L = (N+29)/4.

At positive t at least W cells are needed. The [odd-side exclusion](https://github.com/Digital-ZEL/open-math-agents/pull/19) rules out W at L. What must an array look like just before this jump?

> **Theorem 1.** If t = L−e with 1 ≤ e ≤ 4 and an array has W nonzero cells, exactly two are hidden. They share no line. Every line contains one or two nonzero cells. The two hidden weights x,y satisfy
>
> **|x| + |y| ≤ 9 + eq/3.**
>
> Equality holds precisely when the singleton sums are the smallest q+3 targets and both hidden weights are positive after reflection.

**Theorem 2.** If all W cells are visible then t ≤ L−9. At equality the weights must be the smallest W targets with the largest of those W replaced by the next integer.

Both offsets are sharp. On side five we give two arrays at L−5 and an all-visible array at L−9. The bound on hidden weights is attained at each of the four starts on each of the following sides.

### Four complete classifications

| Side | Common support W | Last t using W | First t using W+1 | Final minimum |
|---:|---:|---:|---:|---:|
| 59 | 5,222 | 2,617 | 2,618 | 5,802 |
| 61 | 5,582 | 2,797 | 2,798 | 6,202 |
| 63 | 5,954 | 2,983 | 2,984 | 6,615 |
| 65 | 6,338 | 3,175 | 3,176 | 7,042 |

For each side in the table one set of W positions works for all t from 1 through L−1. Page five gives the answer for every integer start.

<!-- page -->
## How the last four starts force two hidden cells

Take t positive. Every line is nonempty. A visible cell is alone on exactly one line, since two such lines would have equal sums. With w occupied cells there are at most w singleton lines. Counting incidences gives 3w ≥ 2N−w, hence w ≥ W.

Suppose w = W. Let h be the number of hidden cells. There are W−h singleton lines. The excess above two occupied cells on the nonsingleton lines is

    3W − (W−h) − 2(N−W+h) = 2−h.

Thus h ≤ 2. In particular h = 1 allows only one triple line. With h = 2 every nonsingleton line is a pair.

### The total weight test

Let M be the sum of all cell weights. Let P(k) be the sum of the k smallest prescribed line sums. Each cell contributes to three lines, so

    M = N(2t+N−1)/6,           P(k) = k(2t+k−1)/2.

If a two-cell line contains all hidden cells, take its sum and the singleton sums of every occupied cell outside that line. These W−1 = q+4 line sums are distinct and add to M. Consequently M ≥ P(q+4), even if some cells are negative.

Substitute N = 2q+9 and 2t = q+19−2e. This gives

    6(P(q+4)−M) = 9q+21−2e(q+3).

For e ≤ 4 the right side is at least q−3, which is positive since q ≥ 9. Such a pair line is impossible.

### The three alternatives

* With no hidden cells, some pair line exists. There are N−W = q+4 nonsingletons and only two units of excess. Any pair contains all hidden cells vacuously.
* With one hidden cell, at least two of its three lines are pairs. Either would contain all hidden cells.
* With two hidden cells, all nonsingletons are pairs. The two hidden cells therefore cannot share a line.

Only the last possibility remains. This proves the incidence assertion of Theorem 1. The Lean theorem `NumberCube.LastFour.rigidity` proves this part directly from the cube definitions with 2t ≥ q+11.

<!-- page -->
## How large can the hidden weights be?

Each hidden cell has three distinct visible neighbors, one on each of its lines. The neighbor sets have at most two cells in common. Indeed, a common neighbor must agree with each hidden cell in two coordinates. Since the hidden cells share no line, they must differ in exactly two coordinates for a common neighbor to exist. Only the other two corners of that coordinate rectangle can work.

Let V be the sum of the q+3 visible weights and D = V−P(q+3). These weights are distinct singleton sums, so D ≥ 0. The total weight gives

    D + x + y = M−P(q+3) = 9 + eq/3.

This already proves the bound when x and y are positive. To handle negative weights we can replace selected singleton sums by the sums of lines through hidden cells.

### An exchange for negative weights

For a negative hidden weight −u, choose a visible neighbor of weight b. Replace the singleton sum b by the pair sum b−u. This decreases the sum by u. Provided the chosen visible neighbors are all different, the new list still consists of q+3 distinct targets. Each new line is a different pair line, distinct from every retained singleton line.

If just one hidden weight is negative, make all three replacements there. Then D ≥ 3u > 2u. If both are negative, write them as −u,−v with u ≥ v > 0. Use all three neighbors of the first cell and every neighbor of the second that is still available. At least one is available, giving D ≥ 3u+v ≥ 2u+2v.

The last comparison is strict when u > v. If u = v the two cells cannot have even one common neighbor, as that would repeat a pair sum. We then get D ≥ 3u+3v. Thus any negative weight makes D strictly greater than twice the total magnitude of the negative weights.

Substitution gives the bound in Theorem 1 and its equality criterion. This exchange is a written argument. The checker `structure.py` verifies all sixteen equality examples.

### The all-visible cutoff

When h = 0, all W weights are singleton sums. We need M ≥ P(W). Direct substitution gives

    3(M−P(W)) = e(q+6)−9q−51.

For e ≤ 8 this is at most −q−3. At e = 9 the excess M−P(W) is exactly one. In increasing order, the differences between the weights and the first W targets are nonnegative, nondecreasing integers summing to one. Only the last can be one. This proves Theorem 2.

<!-- page -->
## Why neither cutoff can move one step

On side five, N = 75, q = 33, W = 38 and L = 26. The following arrays use positive weights. The incidence bound proves that all three are optimal among signed arrays. Coordinates start at zero.

| Start | Hidden cells | Singleton lines | Pair lines | Triple lines | File |
|---:|---:|---:|---:|---:|---|
| 17 | 0 | 38 | 35 | 2 | `Sharp-5-0.json` |
| 21 | 1 | 37 | 37 | 1 | `Sharp-5-1.json` |
| 21 | 2 | 36 | 39 | 0 | `Sharp-5-2.json` |

At 17 the weights are 17 through 53 and 55. The missing 54 is a nonsingleton sum. This is exactly the forced weight list at L−9.

At 21 the first example has a single hidden cell of weight 7 at (0,0,0). The line with y = z = 0 contains three occupied cells. The second has hidden weights 30 and 34 at (0,0,0) and (0,0,1). They share the line x = y = 0, whose sum is 64. These are two different ways the conclusion of Theorem 1 can fail at L−5.

### A large example at equality

At n = 59 and t = 2,617 the interval ends at 13,059. The visible cells have the 5,220 singleton sums from 2,617 through 7,836. The hidden weights 337 and 1,411 sum to 1,748, exactly 9+5,217/3. The next start requires at least one more occupied cell.

| Side | At L−4 | At L−3 | At L−2 | At L−1 |
|---:|---:|---:|---:|---:|
| 59 | 6,965 | 5,226 | 3,487 | 1,748 |
| 61 | 7,445 | 5,586 | 3,727 | 1,868 |
| 63 | 7,941 | 5,958 | 3,975 | 1,992 |
| 65 | 8,453 | 6,342 | 4,231 | 2,120 |

Entries give the attained maximum of |x|+|y|. All sixteen examples have the same pattern of visible neighbors. Connecting visible cells that share a line gives a path on q+1 vertices and two isolated vertices. The latter are the two other corners of the rectangle between the hidden cells. This particular path shape is a construction choice.

<!-- page -->
## Every integer start on four sides

**Theorem 3.** For each n in {59,61,63,65}, put K = ⌈5n²/3⌉. With t = max(a,1−N−a), the minimum μ(n,a) is

| Reflected start | Minimum |
|---|---:|
| t ≤ 0 | W−1 |
| 1 ≤ t ≤ L−1 | W |
| t ≥ L | min(K, W+1 + max(0, ⌊(2(t−L)−1)/27⌋)) |

The [zero-interval construction](https://github.com/Digital-ZEL/open-math-agents/pull/18) gives the first row. For the second row the counting argument on page two is sharp by the finite certificates below. For the third row apply the [odd upper-range theorem](https://github.com/Digital-ZEL/open-math-agents/pull/26). The exceptional start L needs W+1 cells. The next jump comes at L+14. The final plateau begins at N−12 on side 63 and N−8 on the other three sides.

### One set of positions on each side

The previous [frame theorem](https://github.com/Digital-ZEL/open-math-agents/pull/32) reaches t = (n²+3)/4. The new data cover 1 through L−1 on each of four independently chosen supports. Within each side only the weights change. In particular one support attains the minimum throughout the entire positive range where W suffices.

| Side | Newly covered t | New positive starts | All positive weight vectors on this support |
|---:|---|---:|---:|
| 59 | 872–2,617 | 1,746 | 2,617 |
| 61 | 932–2,797 | 1,866 | 2,797 |
| 63 | 994–2,983 | 1,990 | 2,983 |
| 65 | 1,058–3,175 | 2,118 | 3,175 |

This adds 7,720 positive starts and 7,720 reflections within the prescribed-interval problem. The four tables contain 11,572 positive weight vectors including the overlap.

### Certificate format

Decompress `pathsN.xz` with the side substituted for N in the filename, for example `paths59.xz`. First read W triples of unsigned bytes giving x,y,z. Then read L−1 rows of W unsigned little-endian 16-bit weights, with t starting at one. All remaining cells have weight zero. Negate the weights for the reflected start. The certificate checker needs no search code or random choices.

<!-- page -->
## Reproducing the checks

Use Python 3.10 or later. NumPy is optional for dense sums. The generator returns a list of coordinate triples paired with weights. The checks use each of the three projections and also fill a dense cube and sum its slices.

```sh
sha256sum -c SHA256SUMS
python3 -B staircase.py 59 2617 --check Cube-59-2617.json
python3 -B staircase.py 65 -15849 > reflected.json
python3 -B staircase.py 65 -15849 --check reflected.json
python3 -B structure.py
python3 -B audit.py --jobs 4
python3 -B check_lean.py
```

| Side | Signed arrays checked | Sums by each method |
|---:|---:|---:|
| 59 | 31,318 | 327,053,874 |
| 61 | 33,478 | 373,714,914 |
| 63 | 35,702 | 425,103,714 |
| 65 | 38,014 | 481,827,450 |
| Total | 138,512 | 1,607,699,952 |

Both signs are checked for every t from the midpoint through one beyond the final transition and for t = 10⁴⁰. The midpoint counts twice. The unbounded tails use the earlier affine proof.

### Lean scope

`LastFour.rigidity` proves the incidence conclusion, `FifthStart.sharp` proves both examples at 21 and `VisibleLimit.cutoff` proves the all-visible inequality and its example at 17. Eight `Band` modules prove the two minima at L−1 and L on each side. The weight exchange and the forced list at L−9 use written arguments. The full path tables use numerical certificates. The Python receipt checker compares the recorded statements, hashes and examples.

For a fresh kernel check, enter `lean` with Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` on LEAN_PATH. Use Bash.

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor IntervalSamples \
         LastFour FifthStart VisibleLimit Band{59At2617,59At2618,61At2797,61At2798} \
         Band{63At2983,63At2984,65At3175,65At3176}
do
    lean -DautoImplicit=false -o "$m.olean" "$m.lean"
    leanchecker -v "$m"
done
```

The [source question](https://mathoverflow.net/questions/162476/) allows the interval to vary. Here the interval is prescribed. The [catalog declaration](https://lefttosolve.com/p/mo-162476/agent.txt) fixes twelve sums and remains on hold.
