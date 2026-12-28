# Minimum support for signed integer cubes of sides 24 through 31

For each side length from 24 through 31 and **every integer first sum**, the following formula gives the smallest possible number of nonzero cells. This extends the [side 23 result](../twentythree/). The question here prescribes the interval of sums and minimizes the support. [MathOverflow 162476](https://mathoverflow.net/questions/162476/) asks for existence with a freely chosen interval.

## One formula for all eight sides

Let N = 3n². The N axis-parallel lines of the n × n × n array must sum to the consecutive integers a through a + N − 1 in some order. Entries are signed integers. Negating all entries reflects the start about (1 − N)/2 without changing the support. Put t = max(a, 1 − N − a).

* For t ≤ 0 the minimum is ⌊N/2⌋.
* For t > 0 put R = max(0, ⌊(2N + 1 − 2t)/3⌋). Let e = 1 when n is odd and 4t = N + 29, and e = 0 otherwise. The minimum is

      max(⌈N/2⌉ + e, ⌈(5N − R)/9⌉).

For example, the side-30 interval starting at 1100 requires exactly 1382 nonzero cells. The side-31 interval starting at 728 requires exactly 1443. The second value uses the exceptional correction. At 727 the answer is 1442.

## Evidence

Select a side to read the argument, obtain the arrays and run its checks. Each folder is self-contained for the Python verification. The last column gives the reflected starts where the package includes a Lean proof of the exact value using the packed arrays.

| Side | Finite rows | First affine start | Tail support | Lean window |
|---|---:|---:|---:|---|
| [24](../sides-24-25/) | 2,579 | 1,716 | 960 | 1094–1108 |
| [25](../sides-24-25/) | 2,804 | 1,867 | 1,042 | 475–490 |
| [26](../sides-26-27/) | 3,033 | 2,020 | 1,127 | 1088–1102 |
| [27](../sides-26-27/) | 3,268 | 2,175 | 1,215 | 553–568 |
| [28](../sides-28-29/) | 3,519 | 2,344 | 1,307 | 1088–1102 |
| [29](../sides-28-29/) | 3,776 | 2,515 | 1,402 | 637–652 |
| [30](../sides-30-31/) | 4,037 | 2,688 | 1,500 | 1094–1108 |
| [31](../sides-30-31/) | 4,316 | 2,875 | 1,602 | 727–742 |

**Lower bound.** The [counting argument and exceptional case](../sides-30-31/#proof-of-the-lower-bound) apply to all eight sides. For the exception, substituting s = (N + 1)/2 forces exactly (N − 3)/2 visible cells and (N − 9)/2 remaining lines. Equality selects all but three visible cells twice. Each of the three others must neighbor both hidden cells, while two noncollinear cells have at most two common neighbors. The [general Lean lower bound](../nineteen/SharpFloor.lean) is also included with each pair.

**Attainment.** The tables contain 27,332 explicit arrays. Each begins at the least possible reflected start and the rows cover every integer through the last finite start. The positive affine witnesses have slope one on every line and constant support. The lower bound has reached its permanent value there. Negating covers every other start. This is a computer-assisted proof for these eight sides. The minimum for arbitrary sides and prescribed intervals remains open.

## Reproduction

From this folder, use Python 3.9 or later with its standard library.

```sh
python3 -B audit.py
python3 -B ../sides-30-31/verify.py 31 728 --summary
python3 -B ../sides-30-31/verify.py 30 1100 > example.json
```

The [independent checker](audit.py) uses the formula above and sums each occupied cell into its three lines. It reads the data directly, without importing the individual verifiers or executing the search. It checks 64,158,516 finite line sums and all eight affine tails. The package verifiers take a different approach. They fill dense cubes and sum along each axis. Across both signs these check 54,664 arrays and 128,317,032 finite line sums. They also reject a changed entry and a wrong start for each signed check.

For the full package checks, run

```sh
set -e
for pair in 24-25 26-27 28-29 30-31
do
    (cd "../sides-$pair" && sha256sum -c SHA256SUMS && python3 -B verify.py && python3 -B check_lean.py)
done
```

The Lean audit scripts match the saved replay records to the source files, exact statements and packed arrays. Each pair's README includes separate instructions for running Lean and the kernel checker afresh. Additional results include the [placement theorem](../sides-28-29/#a-support-theorem-for-all-side-lengths) and [optimal families at odd multiples](../sides-30-31/#odd-expansions). The placement theorem by itself permits gaps between sums.
