# Minimum support on even cubes

**Consecutive line sums across zero, further positive intervals and the complete answer on side 48**

29 December 2026

An integer cube of side n has N = 3n² lines parallel to its axes. Prescribe an integer a and require their sums to be a, a+1, …, a+N−1 in some order. The support is the number of nonzero cells. Entries may have either sign.

> **Every even side n ≥ 4 needs exactly N/2 nonzero cells for all starts from −N−5 through 6.** These are all intervals containing zero, plus six more starts at each end.

For example, every interval on side 50 beginning between −7,505 and 6 requires exactly 3,750 cells. The result also holds at 303, where all 7,500 sums are positive.

## How many starts can we guarantee?

Write n = 2k and G(0) = 1, G(1) = 6, G(2) = 31, G(3) = 156, with G(i+1) = 5G(i)+1. For k ≥ 3 and any integer d ≥ 0 satisfying 6G(d) ≤ k², at least **N+42+24d** different starts attain N/2.

| Side | Largest eligible d | Guaranteed starts | Minimum cells |
|---:|---:|---:|---:|
| 12 | 1 | 498 | 216 |
| 48 | 2 | 7,002 | 3,456 |
| 50 | 2 | 7,590 | 3,750 |
| 52 | 2 | 8,202 | 4,056 |
| 100 | 3 | 30,114 | 15,000 |

Lean proves both results. On side 48 we also give the exact minimum at every integer start. There the actual number attaining half support is 10,368. See page five.

This research fixes the first sum. The [original question](https://mathoverflow.net/questions/162476/) lets it vary. The [catalog entry](https://lefttosolve.com/p/mo-162476/agent.txt) is under translation review because its formal target fixes twelve sums.

<!-- page -->
## Reducing the problem to six values at a time

If s cells are occupied, let v count the occupied cells that are alone on at least one line. None can be alone on two lines, since the two sums would coincide. There are exactly v singleton lines, at most one empty line and three incidences per occupied cell. Thus

    3s ≥ v + 2(N−1−v),     v ≤ s,     4s ≥ 2N−2.

For even N, integrality gives s ≥ N/2. This lower bound allows negative values and cancellation.

### Putting the labels into the cube

Partition each axis into k adjacent pairs, starting at zero. For each 0 ≤ i,j < k choose the block of side two whose pair indices are i, j and i+j modulo k. Each pair of block indices determines the third. Hence every line meets exactly one chosen block.

In each chosen block put six values on the following positions in cyclic order, leaving the two opposite corners blank.

    100    110    010    011    001    101

Each value occurs alone on one line. The other six sums are the cyclic adjacent pairs. We call one list of six values a row. For q rows let C(q,t) mean that the resulting 12q sums cover [t,t+12q), with the upper endpoint excluded. Coverage forces distinctness and prevents a zero vertex value, which would repeat a neighboring singleton sum.

If q = k², C(q,t) gives an optimal cube. We use arbitrary positive row counts in the intermediate steps. Two operations preserve coverage.

* **Reflection.** Negating every value sends C(q,t) to C(q,1−12q−t).
* **Concatenation.** C(b,t) and C(p,t+12b) give C(b+p,t) by taking their rows together. Their sum intervals are adjacent and disjoint.

The earlier [fifteen-start construction](https://github.com/Digital-ZEL/open-math-agents/pull/10) proves C(p,u) whenever p ≥ 6 and 3p−14 ≤ u ≤ 3p. The bundled `HalfFifteen.lean` proves this for arbitrary p. The [affine constructions](https://github.com/Digital-ZEL/open-math-agents/pull/15) provide additional starts independently.

<!-- page -->
## The induction across zero

We prove C(q,t) for all q ≥ 2 and 2−12q ≤ t ≤ 6 with t ≠ 0. This covers every interval with zero strictly inside, as well as six positive starts. Reflect if necessary to make t ≥ 1−6q. For a start below that threshold its reflection is negative and lies in the required range.

For 2 ≤ q ≤ 12 the file `seeds.json` gives all 517 required lists of rows after reflection. They account for 51,348 target sums. The checker recomputes each sum. In Lean, `EvenCore` supplies a row index for every target and proves membership in that row by kernel reduction.

### Removing the high end

Let q ≥ 13. Split the rows into two groups of sizes

    b = ⌊(3q−t)/15⌋,        p = q−b.

Since 1−6q ≤ t ≤ 6, we have 2 ≤ b < q and p ≥ 6. The remainder 3q−t−15b lies between 0 and 14. Rearranging gives

    3p−14 ≤ t+12b ≤ 3p.

The earlier construction covers the last 12p targets. Since 3p−14 ≥ 4, we still have t ≥ 2−12b. The induction hypothesis supplies C(b,t) for the first 12b targets. Concatenation completes the proof.

For example, on side 50 with t = −3,711 there are 625 rows. The split gives b = 372, p = 253. The high interval begins at 753, six below 3p. The lower interval contains zero and uses only 372 rows.

### Zero at an endpoint

When the first sum is zero the ring alone cannot work. All singleton values would be positive, so every adjacent sum would also be positive. We use the earlier zero construction, with a different first block, and its reflection. The theorem `integer_optimum` in `UniformStarts.lean` supplies the zero case. The function `zero` in `middle.py` gives the explicit values. On side two the earlier exact answer instead gives six cells precisely for −13 ≤ a ≤ 2.

<!-- page -->
## Repeating the split at positive starts

For m ≥ 3 choose any of t = 3m−2, 3m−1, 3m. For each depth d ≥ 0, C(q,t) holds throughout the following range of row counts. Write G(d) = 1+5+⋯+5ᵈ.

    mG(d) ≤ q < mG(d)+5ᵈ⁺¹.

At depth zero this means m ≤ q ≤ m+4. For q ≥ 6 use the fifteen-start theorem. For q = 4 or 5 use the earlier ten-start theorem, and for q = 3 check the three rows for each start in `EvenTiers.lean`.

At the next depth put b = ⌊(q−m)/5⌋. Because G(d+1) = 5G(d)+1, b lies in the preceding range. Write q = 5b+m+j with 0 ≤ j ≤ 4. For p = q−b the offset 3p−(t+12b) equals 3m−t+3j, between 0 and 14, and p ≥ 6. This proves the claim by concatenation.

### Counting disjoint intervals

Set q = k². Use the central N+12 starts and the fifteen starts ending at 3q with their reflections. For each i from 1 to d set r = ⌊q/G(i)⌋. Then r ≥ 6. Take m = r−3 through r. Since 5ⁱ⁺¹ = 4G(i)+1, every such m satisfies the row-count condition. These four triples cover 3r−11 through 3r.

The smallest such start is at least 7. At the preceding depth the quotient is at least 5r, so even the longer fifteen-start block lies strictly above the new one. Reflection adds twelve more disjoint starts. The total is N+12+30+24d. The theorem `NumberCube.Half.manyStarts` proves this lower bound.

### Example on side 50

Here q = 625. At depth one the quotient is 104, so the counted starts run from 301 to 312. At depth two the quotient is 20, giving 49 through 60. Both sets and their reflections are disjoint from the middle and the fifteen-start boundary. This gives 7,500+12+30+48 = 7,590. The count is conservative. The depth-three condition also works for m = 3 and 4, adding starts 7 through 12 and their reflections.

### Odd multipliers

For w = 2h+1 replace each row by w rows. For i from 0 to w−1 replace alternating values x by wx−h+i and wx−h+((i+h) mod w). Both corrections permute −h through h, as does their sum. Indeed the sum plus h is 2i for i ≤ h and 2i−w otherwise. Each sum y expands to [wy−h,wy+h], giving C(qw,wt−h). On side 50, q = 5, t = 6 and w = 125 give start 688.

<!-- page -->
## The complete answer on side 48

Set t = max(a,−6,911−a), reflecting the array if necessary. The minimum is

    max(3456, 3840 − max(0, ⌊(13825−2t)/27⌋)).

| Reflected start t | Minimum cells | Construction |
|---|---:|---|
| −3,455 through 1,728 | 3,456 | Cycles or the zero array |
| 1,729 through 1,742 | 3,457 | First higher band |
| 1,743 through 1,755 | 3,458 | Second higher band |
| 1,756 through 6,899 | 3,459 to 3,839 | Alternating bands |
| 6,900 and above | 3,840 | Affine tail |

In particular 3,456 cells suffice exactly for −8,639 ≤ a ≤ 1,728. With the [previous tables](https://github.com/Digital-ZEL/open-math-agents/pull/14) this covers every prescribed interval on sides 2 through 48.

### Lower bound when t is positive

Call the v singleton cells visible and all other occupied cells hidden. Now no line is empty, so v ≥ 2N−3s. Delete singleton lines and every line meeting a hidden cell. The number b left satisfies b ≥ N−v−3(s−v) ≥ 5N−9s.

When b > 0 choose two occupied cells per surviving line. Their values are distinct across visible cells and positive because they occur as singleton targets. Each cell can be chosen at most twice. Thus the selected values sum to at least twice the sum of the b smallest targets and at most the sum of the b largest. This yields 2t+3b ≤ 2N+1. Consequently

    5N−9s ≤ max(0, ⌊(2N+1−2t)/3⌋).

For N = 6,912 we have 5N = 9·3,840. Solving for the integer s and combining with the half-support bound gives the displayed formula. For t ≤ 0 that formula reduces to the half-support bound alone.

### Attainment

Direct checks cover every t below 6,900. At 6,900 the 3,840 positive entries in `tail.json` have slopes zero or one, with exactly one slope one on every line. This keeps the support fixed and raises every sum by one at each step. Negation covers the other tail.

<!-- page -->
## Verification and reproduction

Run in the extracted directory with Python 3.9 or later. Each JSON cell is a zero-based coordinate triple followed by its value. Omitted cells are zero.

```sh
sha256sum -c SHA256SUMS
python3 -B middle.py 50 -3711 --cells > example.json
python3 -B middle.py 50 303
python3 -B middle.py 50 688 --multiplier 125
python3 -B count.py 50
python3 -B check_middle.py
python3 -B side48.py 1710 --check Cube-48-1710.json
python3 -B check48.py --jobs 4
python3 -B compare.py
python3 -B check_lift.py
python3 -B check_lean.py
```

The general checks include 60,984 recursive labelings, 9,807 labelings at positive starts and 4,842 signed arrays on 49 even sides. On side 48 a common cycle of length 3,456 handles 5,165 nonzero starts through 1,710. The next eighteen starts use six-cycles. The single cycle and the new recursion both work at 6. They have one and 576 connected components respectively when cells sharing a line are joined. Coordinate and axis permutations cannot identify the arrays.

For side 48 each of two methods checked 143,147,520 sums in 20,710 signed arrays. One sums slices of the complete cube. The other accumulates three counters per occupied cell. The checks include all 385 inverse ranges, altered cells, incorrect starts and the affine slopes.

### Lean scope

The last Python command checks the stored receipts and inputs. Lean proves the general results and the exact transition for 1,710 ≤ t ≤ 1,756. The full side-48 table uses the written proof and finite checks. For fresh kernel replay use a copy of `lean/` with Lean 4.33.1 and Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474` and dependencies on LEAN_PATH. Run in Bash.

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts HalfLabels HalfCube HalfScale HalfThirteen \
         HalfFifteen EvenCore EvenMiddle EvenTiers EvenCount \
         CubeIntervals DenseNine Odd SharpFloor IntervalSamples \
         Band48At{1710..1713} Band48At{1729..1756} Window48
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
```
