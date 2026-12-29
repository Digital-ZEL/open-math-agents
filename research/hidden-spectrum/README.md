# The missing −8

**An exact spectrum of hidden weights and a bound for distinct integer shifts**

29 December 2026

Fill a 5 × 5 × 5 cube with integers. The sums of the 75 axis-parallel lines must be the integers from t to t+74, once each. For t = 22, 23, 24 or 25, the minimum support is 38. Call an occupied cell *hidden* if every line through it meets another occupied cell.

There are exactly two hidden cells at this minimum. Each has three visible neighbors, one on each line. Let c be their number of common neighbors. A visible cell is the only occupied cell on one line, so its weight equals a prescribed sum.

> **Theorem 1.** In each entry of the table, every integer between the two endpoints except zero occurs as a hidden weight. No other value occurs. Each column can use one fixed arrangement of the 38 occupied cells.

| Start t | No common neighbors | One common neighbor | Two common neighbors | Values across columns |
|---:|---:|---:|---:|---:|
| 22 | −25 to 50 | −25 to 45 | −26 to 45 | 216 |
| 23 | −19 to 39 | −20 to 39 | −21 to 39 | 177 |
| 24 | −14 to 28 | −14 to 28 | −15 to 28 | 127 |
| 25 | **−7 to 17** | −9 to 17 | −10 to 17 | 77 |

The counts distinguish different values of c. They give 597 triples (t,c,y). Negating all entries changes the start to −74−t and the weight to −y. The same placements give all 597 reflected triples.

### Why the highlighted entry is different

A general inequality allows −8 at start 25 when the neighbor sets are disjoint. Equality would force six pairs using twelve consecutive numbers. Every difference would be divisible by four. Each residue occurs three times in the twelve numbers, making such a pairing impossible.

The [earlier endpoint theorem](https://github.com/Digital-ZEL/open-math-agents/pull/43) gives the extremes without fixing c. This note determines the entire set with c fixed. The proof also yields a general method for minimizing sums of distinct integers under prescribed shifts.

<!-- page -->
## How overlap constrains a hidden weight

For odd n ≥ 3, put N = 3n², W = (N+1)/2, q = (N−9)/2, L = (N+29)/4. Write t = L−e with 1 ≤ e ≤ 4 and Z = 9+eq/3. Work with W occupied cells and prescribed sums t through t+N−1. All statements are conditional on such a cube existing.

By [rigidity](https://github.com/Digital-ZEL/open-math-agents/pull/34) there are two hidden cells with weights y and x. Each nonsingleton line contains two occupied cells. No line joins the hidden cells. Their sets of visible neighbors have c ≤ 2 common members. Common neighbors can only be the other corners of a coordinate rectangle.

Let A be the k = q+3 visible weights. These are distinct singleton sums. Put P(s) = s(2t+s−1)/2 and D = sum(A)−P(k). Counting every cell on its three lines gives

    D ≥ 0,                 D+x+y = Z.

Replace the three neighbors of y in A by their pair sums with y. All three new targets are distinct and outside A. The new set T has k members and excess E = D+3y. The other cell has j = 3−c untouched neighbors. Each can still be shifted by x, with all results fresh.

### The lower endpoints

Adjoining the j shifted labels to T gives k+j targets. Removing their j original labels from T gives k−j targets. Compare their sums to P(k+j) and P(k−j). Since the second difference of P is j², we have

    E ≥ 0,        2E + jx ≥ j²,        E+x = Z+2y.

When c = 0, adding E ≥ 0 to the second inequality gives E+x ≥ 3. Equality requires E = 0 and x = 3. When c = 1 the second inequality gives E+x ≥ 2. When c = 2 substitute the one remaining neighbor to obtain E+x ≥ 0.

### The upper endpoints

The earlier theorem gives y ≤ Z−3. For c > 0 choose a shared neighbor b. Adjoin b+x to A to obtain D+b+x ≥ t+k. Also b+y ≤ t+N−1. Subtracting and using the mass identity gives **2y ≤ Z+q+5**. For n = 5 these bounds give every endpoint in the table apart from the highlighted lower endpoint.

<!-- page -->
## The exceptional obstruction

At n = 5, t = 25 we have k = 36, Z = 20 and P(36) = 1,530. Suppose the two triples of neighbors are disjoint and y = −8. From E ≥ 0 on the preceding page,

    E = 20 + 2y − x = 4 − x ≥ 0.

Remove all six neighbor weights from A to form S. Adjoin all six pair sums to A to form R. Disjointness matters here. The sizes are 30 and 42. The sums give

    P(30) + P(42) ≤ sum(S) + sum(R)
                    = 2 sum(A) + 3x + 3y
                    = 2P(36) + 40 + x + y.

The left side is 2P(36)+36. Thus x ≥ 4. We have x = 4, and **both sets must attain their minimum sums**. The unique minimizers are the initial intervals S = {25,…,54} and R = {25,…,66}.

The twelve numbers in R outside S are the six neighbors and their six pair sums. Three pairs have difference −8 and three have difference +4. Both shifts preserve every residue modulo four.

| Residue | Labels in the twelve-number interval |
|---:|---|
| 0 | 56, 60, 64 |
| 1 | 57, 61, 65 |
| 2 | 58, 62, 66 |
| 3 | 55, 59, 63 |

Each row has odd size. Even one odd row contradicts a pairing. Hence y ≥ −7. This proves the last exclusion. The previous page already gives y ≥ −8 before the exception is applied.

### Why the remaining 597 triples are possible

The file `spectrum.json` contains three placements and one weight vector for each triple. The first two positions are hidden. The first has the requested weight. The checker recomputes all projections, identifies singleton lines, counts common neighbors and checks every shift used in the proof. It independently sums dense slices and repeats the checks after negation. Lean decodes an independent packing of all 597 arrays. Page six gives the verification procedure.

<!-- page -->
## A general bound for integer labels

Let A contain k distinct integers at least a. Choose r different members b and assign a fresh integer f(b) ≥ a to each. The new labels are distinct and outside A. Put Δ = sum(f(b)−b) over the chosen members. Assume a positive integer g divides all the differences. Let s be the remainder on dividing r by g.

> **Theorem 2.** With P(k) = k(2a+k−1)/2,
>
> **2(sum(A)−P(k)) + Δ ≥ r² + s(g−s).**

For g = 1 this is the second difference argument on page two. Equality for g = 1 forces the selected labels and their partners to fill the interval from a+k−r through a+k+r−1. In particular any integer-valued function constant on each pair has even sum there. This is the invariant used on page three.

### Proof by residue classes

Partition labels according to (b−a) modulo g. In class i let kᵢ be the number of original labels and rᵢ the number selected. Every selected pair stays in one class. The cheapest j labels in class i have sum

    Pᵢ(j) = j(a+i) + g j(j−1)/2.

Remove the rᵢ selected labels from that class and, separately, adjoin their partners. Comparing both sums with Pᵢ gives a second difference of g rᵢ². Summing over the classes gives

    2 sum(A) + Δ ≥ 2 sumᵢ Pᵢ(kᵢ) + g sumᵢ rᵢ².

The union of the cheapest kᵢ labels in every class is itself a legitimate set of size k. Its sum is at least P(k). For any integer h the product (rᵢ−h)(rᵢ−h−1) is nonnegative. Consequently

    g sumᵢ rᵢ² ≥ g ((2h+1)r − g h(h+1)).

Taking h = ⌊r/g⌋ gives the stated bound. In the exceptional example r = 6 and g = 4. The residue term adds four to the required second difference. The theorem applies even when f is not a translation. Its Lean statement allows any h.

<!-- page -->
## An exact formula for equal absolute shifts

Choose m distinct original labels out of k. Shift them by prescribed signed amounts, all with magnitude d > 0. All k+m labels must be distinct in the integer interval starting at a. Write m = hd+b with 0 ≤ b < d. Let v count the negative shifts.

> **Corollary.** Whenever feasible, the least possible sum of the k original labels is
>
> **P(k) + dv + d²h(h−1)/2 + dhb.**

On the half-line feasibility requires only m ≤ k. In a finite interval of w labels, also require k+m ≤ w and

    m ≤ d ⌊w/(2d)⌋ + max(0, (w mod 2d) − d).

Indeed, orient each pair from its smaller to its larger label. Restoring the given signs adds dv. Apply Theorem 2 with r = m, g = d and Δ = md to get the lower bound. The finite capacity counts disjoint pairs along the d residue chains. Each chain of length l has capacity ⌊l/2⌋.

### Meeting the bound even in a tight interval

In chain i let uᵢ count its members among the first k labels. Let vᵢ count the rest, taking it as unlimited on the half-line. Give h pairs to every chain, and one extra pair to each of b chains with uᵢ and vᵢ both at least h+1. Such chains exist.

To see this, the first k and remaining w−k consecutive labels each supply at least h per class, since both lengths are at least m. If either supplies h+1 everywhere, the other supplies h+1 in at least b classes. Otherwise each supplies h or h+1. A chain then has capacity h+1 exactly when both counts are h+1. The capacity inequality gives at least b such chains.

For a chain assigned p pairs, leave its first uᵢ−p labels unpaired. Use the next 2p positions as p successive pairs. The lower endpoints raise the sum over the first uᵢ positions by d p(p−1)/2. Summing gives the formula. Finally reverse any v pairs.

The Python workflow uses this construction in compressed form. Only the pairs and the intervals of unused original labels are stored. This corollary and the feasibility argument are written deductions from the verified inequality.

<!-- page -->
## Reproducing the results

From the packet directory run these checks with CPython 3.10 or later. No third-party Python packages are needed.

```sh
sha256sum -c SHA256SUMS
python3 -B spectrum.py
python3 -B spectrum.py --example 25 0 -7
python3 -B spectrum.py --example -99 0 7
python3 -B check_lean.py
python3 -B test_distinct_shifts.py
python3 -B bench_shifts.py
```

The Python function `distinct_shifts(count, lower, shifts, upper=None, sum_limit=None, witness=None)` minimizes the original sum. Each signed shift uses a different original label. The optional upper bound applies to every label. A supplied witness is checked for distinctness, interval membership, signed differences and objective value.

For mixed lengths the solver applies Theorem 2 to selected subsets after orienting pairs. Near equality, the excess sums of the two sets on page three add to a known small integer. The solver enumerates partitions of that integer and matches the exposed labels. It can also search finite intervals of up to 20 labels directly. An unfinished search returns bounds. See `METHOD.md` for details and limits.

The independent benchmark checks 10,405 bounded inputs, comprising 8,001 exact minima and 2,404 infeasible instances. Another 12,288 formula checks include k = 10⁷⁵. These counts measure software tests.

### Formal verification

`FiveSpectrum.complete` proves both directions for the twelve ranges, using `NeighborBounds.byOverlap`, `ResidueGap.exception` and 597 kernel-checked examples. `DistinctShifts.window` and `DistinctShifts.modular` prove the general bounds. The Python receipt checker validates sources, statements and encodings. Fresh replay of all 13 modules used Lean 4.33.1 with Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` on LEAN_PATH. In Bash from `lean` run

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor LastFour \
    SingleWeight NeighborBounds ResidueGap FiveCheck FiveSpectrum \
    DistinctShifts ResidueEnergy
do
    lean -DautoImplicit=false -o "$m.olean" "$m.lean"
    leanchecker -v "$m"
done
```

The [original question](https://mathoverflow.net/questions/162476/) allows the interval to vary. This study prescribes it. The [catalog declaration](https://lefttosolve.com/p/mo-162476/agent.txt) fixes twelve sums and remains on hold.
