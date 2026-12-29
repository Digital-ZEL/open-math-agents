# A minimum-sum formula for up to ten signed shifts

Choose k different original integers from the half-line starting at a. Apply each of m prescribed nonzero shifts to a different original. All k+m labels must be distinct. Repetitions among the shifts are allowed.

**For m ≤ 10 the minimum sum of the originals is k(2a+k−1)/2 + E for every k ≥ m.** The constant E can be computed by at most ten prefix lookups, regardless of the sizes of the integers. This computer-assisted theorem extends [the eight-shift result](https://github.com/Digital-ZEL/open-math-agents/pull/59). The finite computation has no Lean receipt. The question for unrestricted m remains open here. A finite upper endpoint can invalidate the formula.

## Example

For nine shifts of +8 and one of −16 the oriented excess is 16. Reversing the last pair adds another 16. At k = 40 and a = −2 the minimum sum is 700 + 32 = **732**. The final prefix bound alone gives only 12 before restoring the sign.

```python
from shift_table import shift_table
r = shift_table([8]*9+[-16], count=40, lower=-2, witness=True)
assert r["minimum"] == 732
assert r["prefix_steps"][-1] == {"size":10,"bound":12,"exception":16,"excess":16}
```

Omit count for the formula. The optional witness is constructed by a separate search at the known optimal cost. Its singles are stored as an interval. For more than ten shifts the code first tries the [gap reduction](https://github.com/Digital-ZEL/open-math-agents/pull/57). It reports an inconclusive result if more than ten remain. The lookup checks the digest of the table before using it.

## Formula and two bounds

Orient pairs upwards, put a = 0 and sort the positive lengths. Reversing a pair adds its length to the original sum, so restore the sum of the magnitudes of the negative shifts once at the end. Write P(n) = n(n−1)/2 and let E(k,D) be the minimum oriented original sum minus P(k) for the list D. Prepending a single 0 and translating all prior labels by 1 preserves the excess. Hence E is nonincreasing in k. The [window theorem](https://github.com/Digital-ZEL/open-math-agents/pull/57) gives constancy from k = 5m−4 onwards. Equality at m and 5m−4 suffices.

For each prefix D of length r write T for its sum, g for its gcd, s = r mod g. Starting at zero, update the previous oriented value b to

    c = max(b, ceil((r² + s(g−s) − T)/2)).

If the entire prefix has a row in exceptions.txt, replace c by the second integer in the row. Its first integer is r and the remaining r integers are the lengths. Otherwise keep c.

To justify the bound b, forget the last pair while retaining its low endpoint as an original. Induction in the number of lengths makes the preceding value a lower bound at every count. For the second bound let L be the set of singles and F the full set of occupied labels. At oriented excess e,

    sum(L) + sum(F) = 2P(k) + 2e + T.

In residue class j modulo g write the sizes of F and L as pⱼ+qⱼ and pⱼ−qⱼ. These are integers of the same parity because each pair lies in one class. The counts pⱼ sum to k and qⱼ sum to r. Filling each class from below bounds the displayed sum below by

    2 Σⱼ [j pⱼ + g P(pⱼ)] + g Σⱼ qⱼ² ≥ 2P(k) + r² + s(g−s).

The first inequality on the right uses k distinct labels. The square sum is minimized by counts differing by at most one. This proves the update bound.

## Finite coverage by extending an optimal prefix

Fix target length m, and assume the theorem at every smaller size. If the first length is at least m, use lows 0 through m−1 in length order. The excess is zero. Otherwise visit each first length 1 through m−1. At a visited prefix of size r < m, compute an optimal template at count r with largest occupied label H. Put h = m−r.

**Only try next lengths through H+h inclusive.** Indeed, if the next length exceeds H+h, translate the entire template by h. Take the h new lows 0 through h−1 and assign the remaining lengths in increasing order. Their mates strictly increase and lie above the translated template. The excess is still the prefix optimum. Forgetting those pairs and applying induction gives the reverse inequality at every k ≥ m. The same construction works for every intermediate prefix with at most h new lengths. Its excess is unchanged, so no skipped prefix can require an exception. This explains why the lookup needs no stored search tree.

On a visited list of size r find the first cost v ≥ c with a template at count r. The program checks disjointness and the sum again. When r = m and v > c it also excludes every cost below v at count 5m−4. This is exactly the set of rows stored in the table. For v = c the lower bound already settles every count. For a proper prefix, induction means the exact small-count answer holds at every count. The empty list and one pair both have oriented excess zero. This completes the induction subject to the finite checks.

## Exhaustiveness of the searches

For a budget B at count k, compare the originals to the initial k labels, cutting at k−½. The total distance to this cut of the missing labels below and extra originals above is the excess. A pair (x,y) with y = x+d charges at least

    max(0,2x−2k+1) + max(0,2k−1−2y)

in doubled units since y cannot be an original. Charges from disjoint pairs add. With J units left, all eligible starts lie between max(0,k−d−⌈J/2⌉) and k−1+⌈J/2⌉. The second budget follows from the same nested-set identity,

    [sum(L)−P(k−r)] + [sum(F)−P(k+r)] = 2e + T − r².

Each endpoint z below k−r is missing from L and costs at least k−r−z. Each z above k+r−1 is an extra point of F and costs at least z−(k+r−1). These charges add within the second budget, which is tested separately from the first. Equal lengths can be assigned decreasing starts. At a leaf, choose the cheapest unused singles and check the sum.

A greedy placement in length order taking the first unused low gives strictly increasing mates, each beyond all earlier labels. The i-th low is at most 2i counting from zero. Thus v ≤ P(r). Any low is at most r−1+P(r) at count r. For m ≤ 10, each successive maximum length grows by at most 9+45+9, starting at 9, so even the crude bound 9+9·63 plus the largest tested low 45+45 is below 1024. The program also checks the array bound. No digest or floating-point comparison is used for pruning.

## Reproduction

| m | Terminal lists visited | Exceptional rows |
|---:|---:|---:|
| 2 | 2 | 0 |
| 3 | 18 | 2 |
| 4 | 148 | 8 |
| 5 | 1,224 | 41 |
| 6 | 10,617 | 162 |
| 7 | 98,714 | 587 |
| 8 | 990,368 | 1,929 |
| 9 | 10,749,078 | 7,529 |
| 10 | 125,994,162 | 21,570 |
| **Total** | **137,844,331** | **31,828** |

These are inputs to one optimization problem. At eight shifts the earlier uniform gap bound visited 1,753,431,680 lists. The new tree visits 990,368 at that order. The counts depend on which optimal templates are chosen.

```bash
sha256sum -c SHA256SUMS
g++ -std=c++17 -O3 -Wall -Wextra -Werror verify.cpp -o verify
./verify 10 fresh-rows.txt > fresh-results.txt
cmp fresh-results.txt results.txt
cmp fresh-rows.txt exceptions.txt
python3 -B audit.py
python3 -B compare.py
python3 -B test_shift_table.py
```

The C++ output gives a header per target with visited search states, direct template insertions and a rolling fingerprint of terminal costs modulo 2⁶⁴. Each depth line gives depth, nodes at this depth, terminal exceptions, increases over the preceding prefix, largest length, largest nonterminal H, largest length giving an increase, and largest exceptional final length. Unused maxima are zero.

The independent Python audit checks every exceptional row. For each candidate cost it splits the second budget between L and F and enumerates all sets of each sum. A set either starts at zero or can be decremented, reducing its excess by its size. The first max(0,k−r−slack) singles are forced, since a missing earlier label costs more than the slack. For each nested pair of sets the audit tiles F minus L by pairing its least free point recursively. It checks attainment at r and excludes all smaller possible costs at 5r−4. This audit does not check completeness of the tree. That is the role of verify.cpp. The comparison script separately matches the published cost fingerprints on all earlier gap grids through six shifts.
