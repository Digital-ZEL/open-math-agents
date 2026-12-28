# Minimum support on sides 24 and 25

**The prescribed-interval problem** · 28 December 2026

A signed integer array of side n has N = 3n² lines parallel to the coordinate axes. We require the sums on these lines to be the consecutive integers from a through a + N − 1, each exactly once. The support is the number of nonzero entries. The first sum a is prescribed and can be any integer. This is the interval variant of [MathOverflow 162476](https://mathoverflow.net/questions/162476/).

**At side 24 and a = 1100 the minimum is 914.** It stays at 914 exactly on the two intervals −2834 through −2822 and 1095 through 1107. At the positive neighbors 1094 and 1108 the minima are 913 and 915.

## Formula for all starts

Negating the array replaces a by 1 − N − a and preserves support. Set t = max(a, 1 − N − a). In the last column, clip(x) means max(0, ⌊x⌋).

| Side | Reflected start t | Minimum support |
|---|---|---|
| 24 | −863 through 432 | 864 |
| 24 | 433 and above | 960 − clip((3457 − 2t)/27) |
| 25 | −937 through 0 | 937 |
| 25 | 1 through 475 | 938 |
| 25 | 476 | 939 |
| 25 | 477 and above | 1042 − clip((3760 − 2t)/27) |

The side-25 value at 476 needs a separate argument. The ordinary counting bound gives only 938 there. The minimum stays at 939 through 489 and rises to 940 at 490.

## Lower bound

Call a nonzero cell visible when it is the only nonzero entry on at least one of its three lines. A cell cannot be alone on two lines because the sums would be equal. Thus the number v of visible cells equals the number of singleton lines. Write s for the support.

At most one line can be empty. Counting incidences between nonzero cells and lines gives 3s ≥ 2(N − 1) − v. Since v ≤ s, we obtain s ≥ ⌊N/2⌋. For positive t, every line is occupied, so v ≥ 2N − 3s and s ≥ ⌈N/2⌉.

For t > 0, discard all singleton lines and all lines through any of the s − v hidden cells. The number r of surviving lines satisfies

    r ≥ N − v − 3(s − v) ≥ 5N − 9s.

Each remaining line contains at least two visible cells. Their values are distinct positive singleton sums. Select two per remaining line. Each visible cell can be selected at most twice. The total of the selected values is at least twice the sum of the r smallest targets and at most the sum of the r largest targets. The upper estimate holds even for signed arrays because every cell on a remaining line is visible, hence positive. When r > 0, this yields

    2(rt + r(r−1)/2) ≤ r(t+N−1) − r(r−1)/2,
    2t + 3r ≤ 2N + 1.

In particular, r ≤ max(0, ⌊(2N+1−2t)/3⌋). Substitute this into the first inequality and round the support up to an integer. Together with the half-support bound this gives the displayed table, with one exception treated below. For side 24 and t = 1100, r ≤ 419. A support of 913 or less would require at least 423 surviving lines.

### Why 938 cells fail at side 25 and t = 476

Here N = 1875. If s = 938, then v ≥ 936 and r ≥ 933. The size bound gives r ≤ 933, forcing equality in every step. There are precisely 936 visible cells, two hidden cells on six distinct lines, and exactly two occupied cells on every nonsingleton line. The 933 smallest singleton values must each be selected twice.

The other three visible cells are never selected. Their two nonsingleton lines must therefore both meet hidden cells. Two distinct cells share at most one line, so each of those three visible cells must neighbor both hidden cells. The hidden cells do not share a line. If they have a common neighbor they differ in exactly two coordinates. Only the two other corners of that coordinate rectangle can neighbor both. Three common neighbors are impossible. Thus s ≥ 939.

## Attainment and scope of proof

Each finite row in `side24.json` or `side25.json` has the form `[t, [[position, value], ...]]`. Position is n²x + ny + z with zero-based coordinates. Every omitted cell is zero. The standalone verifier checks every coordinate, fills a dense cube, sums all lines in each of the three directions, sorts the sums and compares them with the entire required interval. It also verifies that support equals the lower bound. All finite upper bounds are given by these explicit arrays.

| Side | Stored t | Rows | Signed checks | Line sums checked |
|---|---|---:|---:|---:|
| 24 | −863 to 1715 | 2,579 | 5,158 | 8,913,024 |
| 25 | −937 to 1866 | 2,804 | 5,608 | 10,515,000 |

Both signs of the centered side-25 row have the same start, −937. The counts above include both checks. There are 10,765 distinct finite (side, start) pairs. Changed starts and single-entry changes are rejected for every signed check.

**Infinite tails.** Take b = 1716 or 1867, respectively. Each triple in `tails.json` gives a position, a positive intercept v and a slope d equal to zero or one. At t ≥ b, use v + (t − b)d. The verifier checks that the intercepts give the required interval at b and that each line has total slope exactly one. The positions remain nonzero and every sum increases by t − b. This proves the upper bound for every t ≥ b. Negation supplies the other end.

**Construction search.** For side 24 we placed six-wide blocks in four groups per axis, assigning the third group by a Latin square. For the harder cases we used four twelve-wide blocks and joined short cycles by exchanging selected cells between parallel slices. On side 25 each axis has four groups of six and one shared coordinate. The four diagonal blocks use that coordinate, with the central pairs reserved to one block. A two-by-two Latin subsquare can accommodate a long cycle when its four blocks are filled first. Consecutive labels on singleton lines and adjacent sums on cycles or paths then determine the search constraints. The proof uses only the final arrays and the checks above.

**Lean scope.** The recorded Lean 4.33.1 replays prove the exact values for 1094 ≤ t ≤ 1108 on side 24 and 475 ≤ t ≤ 490 on side 25. They include reflected starts. The named results are `NumberCube.window24` and `NumberCube.window25`. Specific corollaries are `NumberCube.start1100` and `NumberCube.start476`. The other finite cases use direct verification and the general lower bound. No all-start Lean theorem for these two sides is claimed.

## A consequence for 99 infinite families

For each row of this table choose an integer j in the indicated range. For **every positive odd m** put W = m² and h = (W−1)/2. Side nm at start Wt − h has minimum Ws. Negation gives the reflected family as well.

| n | j | t | s |
|---|---|---|---|
| 24 | 0 through 47 | 446 + 27j | 865 + 2j |
| 25 | 0 through 50 | 503 + 27j | 940 + 2j |

These are applications of the [odd-factor construction](https://github.com/Digital-ZEL/open-math-agents/blob/792a32a21dd82bfd402f4211a201cdf55ccad443/research/twelve/PROOF.md) to the new seeds. Each selected seed has 2N + 1 − 2t = 3(5N − 9s). After scaling, 2WN + 1 − 2(Wt − h) = 3(5WN − 9Ws). The same lower bound therefore requires at least Ws cells.

For the upper bound, check that every seed line has one or two occupied cells and at least one visible cell. Join visible cells sharing a line. Each has degree at most two, so the graph admits a greedy three-coloring. For 0 ≤ i < W write i = mu + v and put

    A = i − h,    B = i if i ≤ h and i − W otherwise,    C = −A − B.

A and B each run once through −h to h. For i ≤ h, C = h − 2i. For i > h, C = h + W − 2i. These two runs cover the two parities in the same interval. At position (mx+u, my+v, mz+((u+v) mod m)) place W times the original entry plus A, B or C according to its color. Hidden cells receive offset zero. All occupied cells remain nonzero. Any two of the three residues determine the third, so the W copies of a line receive the same index i across its occupied cells. The total offset is a permutation of −h through h, since the sum of any two different colors is the negative of the remaining one. The resulting consecutive intervals meet end to end. This proves attainment.

For example, j = 0 in the first row and m = 3 give 7,785 cells on side 72 at 4010. Other seeds can match the bound as well. Side 72 at 3884 needs 7,776 cells and side 75 at 4397 needs 8,451. At side 75 and 4280 this method only proves bounds of 8,442 through 8,451.

## Reproduction

Run in this folder with Python 3.9 or later. The Python checks use the standard library.

```sh
python3 -B verify.py
python3 -B verify.py 24 1100 --check Cube-24-1100.json
python3 -B verify.py 25 476 --summary
python3 -B verify.py 24 -2827 > reflected.json
python3 -B check_lean.py
python3 -B families.py
python3 -B lift.py
python3 -B lift.py 25 489 3
```

The first command verifies both tables, tail certificates, inverse ranges and sample arrays. The export format is `[[[x,y,z],value], ...]`. The script `check_lean.py` matches the 31 packed arrays, line orders, manifests, source hashes and recorded statements. It does not invoke the kernel. The script `families.py` checks all 99 seed conditions and builds every factor-three example. The final two commands list eligible seed ranges and check one larger cube.

For a fresh Lean check, use a scratch copy of `lean/` with Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. The five shared sources are included from the [preceding research tree](https://github.com/Digital-ZEL/open-math-agents/tree/792a32a21dd82bfd402f4211a201cdf55ccad443/research). The receipts report replay relative to the installed imports. In Bash run

```bash
set -e
cd lean
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor Band24Part{1..5} Window24 Band25Part{1..4} Window25
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
printf 'import Window24\nimport Window25\n#print axioms NumberCube.window24\n#print axioms NumberCube.window25\n' | lean --stdin
```
