# When do extra original labels lower the excess?

Take k distinct original integers at least a. Apply each of m fixed nonzero signed shifts to a different original, requiring all k+m labels to be distinct. The objective is the sum of the originals. There is no upper endpoint.

**For at most eight shifts, one template on m pairs gives the minimum for every k ≥ m and every integer a.** If the best sum at k = m and a = 0 is V, the answer is

    k(2a+k−1)/2 + V − m(m−1)/2.

This is a computer-assisted result. It combines the [window theorem and two reductions](https://github.com/Digital-ZEL/open-math-agents/pull/57) with a finite comparison. The comparison uses a C++17 search. It has no Lean receipt. The theorem for unrestricted numbers of shifts remains open here.

## An example with both signs

For shifts −8, −8, −8, 4, 4, 4 take the pairs below, written in the original direction.

| Shift | Original and extra label |
|---|---|
| −8 | (13,5), (11,3), (9,1) |
| +4 | (8,12), (2,6), (0,4) |

The originals sum to 43. The first six nonnegative integers sum to 15. The excess is 28, the minimum confirmed at counts 6 and 26. Add a+k−6 to both coordinates in every pair and use all labels from a through a+k−7 as singles. The minimum is k(2a+k−1)/2 + 28. Since this construction ends at a+k+7, the formula also holds on every finite interval of at least k+8 labels. At k = 36 and a = 25 it gives 1,558, the [hidden-weight matching bound](https://github.com/Digital-ZEL/open-math-agents/pull/47).

The general theorem concerns a half-line. A short finite interval can exclude optimal assignments or even every assignment. In a cube application the matching condition alone does not verify the entire array.

## Reduce an infinite assertion to two endpoints

Orient each pair from low to high. Restore signs by adding the sum of the absolute values of all negative shifts. Translation changes the objective by k times the translation. Thus the difference E(k) from the cheapest k originals only needs checking for positive lengths and a = 0.

Prepend a single zero and translate an assignment up by one. Its excess is unchanged, so E(k+1) ≤ E(k). By the window theorem, E(k) is constant from k = 5m−4 onward. It suffices to compare the two endpoints m and 5m−4. Equality gives the formula and lets us prepend any number of singles to one optimal template.

The empty case and a single shift are immediate. For m ≥ 2 sort the lengths as d₁ ≤ ⋯ ≤ dₘ. If d₁ ≥ m the excess is zero. If d_(q+1) − d_q ≥ m+3q−3 for some 1 ≤ q < m, deleting the tail preserves E(k) for every k ≥ m by the gap reduction. The assertion at the smaller number of shifts applies by induction.

The other lists are parametrized without omissions by

    1 ≤ d₁ ≤ m−1,    0 ≤ d_(q+1) − d_q < m+3q−3.

There are exactly (m−1) times the product of m+3q−3 for q = 1,…,m−1. The maximum length is (m−1)(5m−6)/2. This bound reaches 119 at m = 8.

## The finite comparison

For any prefix of r lengths with sum T, greatest common divisor g and s = r mod g, the [residue inequality](https://github.com/Digital-ZEL/open-math-agents/pull/47) gives

    2 E(k) ≥ r² + s(g−s) − T.

Take the strongest of these lower bounds and zero. At k = m search upward from the bound for a witness, then verify all its endpoints and its sum. If the witness attains the bound, the lower bound holds at all counts and this list is done. Otherwise search at k = 5m−4 for any assignment with strictly lower excess. There were none.

| m | Lists | Witness meets prefix bound | Second search required |
|---:|---:|---:|---:|
| 2 | 2 | 2 | 0 |
| 3 | 36 | 34 | 2 |
| 4 | 840 | 818 | 22 |
| 5 | 24,640 | 24,300 | 340 |
| 6 | 874,800 | 867,762 | 7,038 |
| 7 | 36,516,480 | 36,329,254 | 187,226 |
| 8 | 1,753,431,680 | 1,747,332,484 | 6,099,196 |
| **Total** | **1,790,848,478** | **1,784,554,654** | **6,293,824** |

The rows count length lists in one optimization problem. Only the two endpoint comparisons and the mathematical reductions justify the unbounded conclusion.

### Why each search is exhaustive

With labels starting at zero, take the cut at k−½. The excess of the originals is the sum of the distances to the cut of all originals at least k and all missing labels below k. The two groups have equal size. In doubled units the pair (x,x+d) therefore consumes at least

    max(0,2x−2k+1) + max(0,2k−1−2(x+d)).

Its mate is always missing from the originals. Distinct pairs charge disjoint labels. With H half-units left, it suffices to try

    max(0,k−d−⌈H/2⌉) ≤ x ≤ k−1+⌈H/2⌉.

Discard overlaps and excess charges. For equal lengths use decreasing starts to break symmetry. At a leaf select the cheapest unused singles and check the total sum. This proves the exclusion when every branch fails.

For the upper search at k = m one may stop at excess m(m−1)/2. Process lengths in sorted order, taking the least unused low endpoint each time. The lows strictly increase and so do their mates. The low at index i, counting from zero, is at most 2i. This proves the cap. Hence k ≤ 36, the excess budget is at most 28, and all endpoints tried are at most 36−1+28+119 = 182. The 256-entry array is sufficient. The unsigned rolling fingerprint is for comparing runs. It plays no role in rejecting assignments.

## Use the result or check a larger list

```python
from shift_excess import shift_excess
r = shift_excess([-8,-8,-8,4,4,4], count=36, lower=25)
assert r["status"] == "constant" and r["excess"] == 28
assert r["minimum"] == 1558
```

The function independently compares the endpoints for the supplied shifts, including lists of more than eight shifts. It uses the earlier gap reduction to shorten the comparison. If q lengths remain, the second endpoint is max(m,5q−4). The response includes a template for all counts when the endpoint values agree. An optional count requests a checked translated assignment. Different optimal templates can occur. A decrease would disprove constancy for that list. If either endpoint is unresolved the result is inconclusive. Setting window_states to None removes the node cap for the reduced window search of at most twelve pairs. This can be slow.

## Reproduce the computation

```bash
sha256sum -c SHA256SUMS
python3 -B test_shift_excess.py
g++ -std=c++17 -O3 -Wall -Wextra -Werror verify.cpp -o verify
./verify 8 > fresh.txt
cmp fresh.txt results.txt
python3 -B compare.py 6
```

Each line of results.txt gives m, the list count, the two evidence counts, visited nodes, a rolling fingerprint of the excesses and the histogram starting at excess zero. The Python comparison uses the unreduced window algorithm at both counts, without the prefix shortcut. Through six shifts both the histogram and ordered fingerprint matched in every row. Running the Python comparison for seven or eight shifts is substantially more expensive. The C++ verifier covers all rows through eight. The supporting distinct_shifts.py is unchanged from the [window submission](https://github.com/Digital-ZEL/open-math-agents/blob/be27e894cd286b7296a6cd4ab834098b65637089/research/shift-window/distinct_shifts.py).
