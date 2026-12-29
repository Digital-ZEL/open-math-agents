# A growing interval of optimal starts

**Signed integer cubes of side 53, 65, 77, …**

29 December 2026

In an n by n by n integer cube, require the N = 3n² axis-parallel line sums to be the consecutive integers from a through a+N−1 in any order. Let μ(n,a) be the minimum number of nonzero cells. Negating the cube exchanges a and 1−N−a. Set t = max(a,1−N−a).

> **Theorem.** Suppose n = 12r+17 with r ≥ 3. For every 1 ≤ t ≤ (n²+3)/4 we have μ(n,a) = (3n²+1)/2. All occupied cells can be positive when a = t.

The [first twelve starts](https://github.com/Digital-ZEL/open-math-agents/pull/28) cover t from 1 through 12. Here we give one construction for **7 through (n²+3)/4**. The overlap allows two independent constructions on six starts. The displayed endpoint is a guarantee. We do not claim the minimum increases at the next integer.

| Side | Guaranteed through t | Minimum support | Reflected start at endpoint |
|---:|---:|---:|---:|
| 53 | 703 | 4,214 | −9,129 |
| 65 | 1,057 | 6,338 | −13,731 |
| 77 | 1,483 | 8,894 | −19,269 |
| 89 | 1,981 | 11,882 | −25,743 |
| 101 | 2,551 | 15,302 | −33,153 |

### Why this is optimal

The positive interval has no zero, so every line contains an occupied cell. A cell cannot be the sole occupied cell on two lines because their sums would coincide. Thus w occupied cells allow at most w singleton lines. Counting incidences gives 3w ≥ 2N−w. As N is odd, w ≥ (N+1)/2. This bound applies even if negative entries are allowed.

### What changes with the first sum

The layout has q = (n²−25)/4 six-cycles and two longer cycles. Split the six-cycles into two groups of sizes u and v with u+v = q. Increasing v by one and decreasing u by one shifts the target interval by one while keeping the support fixed. Take v = t−7. Both counts are nonnegative precisely for 7 ≤ t ≤ q+7.

<!-- page -->
## The two families of rows

Use the [earlier layout](https://github.com/Digital-ZEL/open-math-agents/pull/28) with b = 6. Each cycle vertex is a cell. Its marks are its weight and its weight plus the next weight, including wraparound. Insert a cell of weight 7+v on the empty line. This supplies the smallest target and adds 7+v to the two edges starting at positions 7 and 12 in the 15-cycle, counting from zero. The next page verifies the geometry.

### Fixed cycles

For x in the two rows below, assign the weight F(x) = x + h(x)u + (1+k(x))v. Here h(x) and k(x) count entries at most x in the respective cut lists A and B, with repetitions.

    A    10 10 19 28 34 44 49 58 63 73 82 82
    B    14 14 24 30 37 44 48 55 61 69 78 78

    22    8 63  9 34 16 41 36 40 30 28 26 21 18 62 13 61 17 29 44 20 32 19
    15   14 35 31 22 45 24 55 10 25 56 12 48 11 15 23

Adding the coefficients of 1, u and v on each edge, including the two adjustments, gives the exact multiset of 74 marks F(8), …, F(81). The function `fixed_check` verifies this identity. For example, the edge from 10 to 25 gains 7+v and yields F(42). The fixed marks leave gaps of size u at the A cuts and v at the B cuts, counted with multiplicity. A cut at 82 comes after the last fixed mark.

### Six-cycles

For i from 0 to u−1, take the following row A with D = 8+2u+v−2i.

    D, 19+2u+3v+i, 63+8u+10v+i, D+1, 34+4u+5v+i, 49+6u+8v+i

For i from 0 to v−1, take row B with D = 12+2u+3v−2i.

    D, 24+3u+3v+i, 55+7u+8v+i, D+1, 30+4u+4v+i, 48+6u+7v+i

All weights are positive. The first and fourth vertices interleave in the first double gap of their family. The edges 2–3 and 5–6 interleave in the final double gap, numbering vertices from one. The next page checks all the intervening gaps.

<!-- page -->
## Filling the gaps and placing the cells

A gap at c begins at c+v plus the total lengths of all preceding gaps. Sort by c, taking A before B at their shared cut 44. A numeral denotes a vertex and a pair denotes an edge. Direct addition in the two row formulas gives the following marks in increasing cut order within each family.

    A cut    10    19   28   34   44   49   58   63   73     82
    source   1,4    2  1–2    5  4–5    6  6–1    3  3–4   2–3,5–6
    B cut    14    24   30   37   44   48   55   61   69     78
    source   1,4    2    5  1–2  4–5    6    3  6–1  3–4   2–3,5–6

Each single source runs through consecutive values with step 1 or −1. For example, A edge 4–5 runs from 44+6u+6v−1 down to 44+5u+6v. B edge 4–5 then fills the next v values from 44+6u+6v. The two double sources in each family have step size two and opposite parities. This description allows either family to be empty. We cover all targets from 7+v to 81+12u+13v, exactly N marks.

### Geometry

Place the 17-symbol center on the last 17 symbols of each axis. In local coordinates its only missing line is (x,12,12). Insert at (13,12,12). The other two lines meet precisely the two indicated edges. The center has 66 six-cycles in addition to the two fixed cycles.

Group the first 12r symbols into M = 6r successive pairs. In each residue class of pair indices modulo r, use the cluster tile on its twelve symbols and the last center symbol. It omits the three projections involving two copies of that symbol. This accounts for all pairs within a class and all pairs with the last symbol.

Choose M−14 differences d modulo M with d, p and p−d nonzero modulo r, where p = 2d for d < 3r and p = 2d+1 otherwise. The p values are distinct by parity and injectivity on each half. The p−d values are d or d+1 and are distinct after discarding d = 0. At most twelve d fail. Six are multiples of r, three more can fail for p−d, and at most three more for p by parity of r.

Use all translates of (0,d,p) on the pair indices. In each projection eight eligible differences remain. Match them to the eight center pairs excluding the last symbol, taking all translates in the two outer coordinates. Each resulting triple of pairs carries a six-cycle. The projections are disjoint and exhaustive. The tile checks verify the required incidences locally. Counting marks now gives 75+12q = N, as required.

<!-- page -->
## Reproduction and scope

The [source question](https://mathoverflow.net/questions/162476/) allows a free choice of interval. This paper prescribes that interval and minimizes support. The [official declaration](https://lefttosolve.com/p/mo-162476/agent.txt) fixes twelve sums and remains on hold. The present work is a research contribution on the fork.

### Generate and check arrays

Use Python 3.10 or later. The generator covers t from 7 through (n²+3)/4 for the indicated sides. It also works directly on the center at side 17. Each entry gives a zero-based coordinate triple and a nonzero weight. All omitted entries are zero.

```sh
sha256sum -c SHA256SUMS
python3 -B two_rows.py 65 1057 --check Cube-65-1057.json
python3 -B two_rows.py 77 731 --check Cube-77-731.json
python3 -B two_rows.py 101 -33153 > reflected.json
python3 -B two_rows.py 101 -33153 --check reflected.json
python3 -B audit.py --jobs 4
python3 -B check_lean.py
```

The audit uses sparse accumulation and independent dense slices in three directions. It checks every start in the new construction on sides 17, 53, 65, 77, 89 and 101 in both orientations. It also tests seven positive starts and their reflections on each of ten more sides through 221. Each method checks **352,894,524 sums in 15,764 arrays**.

### What the Lean theorem proves

`NumberCube.TwoRows.coverage` proves the mark coverage assertion on page three for arbitrary nonnegative counts u and v. The proof joins 95 consecutive blocks, including empty blocks when a row count is zero. It uses only the Lean standard library. The geometric realization and lower bound are written arguments with finite incidence checks.

The Python receipt checker compares hashes and statements. To compile the proof and replay it independently, use Lean 4.33.1 in a clean copy of the lean directory.

```sh
export LEAN_PATH="$PWD"
lean -DautoImplicit=false -o TwoRows.olean TwoRows.lean
leanchecker -v TwoRows
printf 'import TwoRows\n#print axioms NumberCube.TwoRows.coverage\n' | lean --stdin
```
