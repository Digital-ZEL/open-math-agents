# 41 consecutive starts on every odd side from 47

**How the minimum support of an integer cube changes with its first line sum**

29 December 2026

Fill an n by n by n cube with arbitrary integers. Its N = 3n² axis-parallel lines must have sums a, a+1, …, a+N−1 in some order. Minimize the number of nonzero cells. Negating the entries changes the start to 1−N−a and preserves the minimum. Write t = max(a,1−N−a).

> **Theorem.** For every odd n ≥ 47, let L = (N+29)/4 and S = (N+3)/2. For 0 ≤ i ≤ 40 and t = L+i, the minimum is S+⌊i/14⌋. For t > L+40 it is at least S+3.

All endpoints are integers. The first and last rows below give 27 starts per side. The [earlier fourteen-start construction](https://github.com/Digital-ZEL/open-math-agents/pull/21) supplies the middle row.

| Reflected start | Minimum | Side 51 starts | Side 51 minimum |
|---|---:|---:|---:|
| L to L+13 | S | 1,958 to 1,971 | 3,903 |
| L+14 to L+27 | S+1 | 1,972 to 1,985 | 3,904 |
| L+28 to L+40 | S+2 | 1,986 to 1,998 | 3,905 |

### An example at the first jump

On side 51, sums 1,971 through 9,773 need exactly 3,903 cells. Moving both endpoints up by one costs one more cell. The same jump occurs between starts −9,773 and −9,774 in the opposite direction. The Lean theorem `NumberCube.window51` covers both signs of all 41 starts.

### A longer interval on side 51

The minimum is **3,902** for the preceding 58 starts, 1,900 through 1,957. It is **3,906** for 1,999 through 2,012. This gives 113 consecutive starts and their reflections, with 85 positive cases beyond the two previously known fourteen-start intervals in this range.

### Scope

The [source question](https://mathoverflow.net/questions/162476/) allows the interval to vary. This note prescribes the interval and optimizes support. It makes no claim to settle the remaining starts at arbitrary side. The [catalog translation](https://lefttosolve.com/p/mo-162476/agent.txt) fixes 0 through 11 and remains on hold.

<!-- page -->
## The additional intervals

For a given odd n ≥ 47 put r = max(3,⌊(n−13)/12⌋) and k = n−12r. Select p from the row for k and take nonnegative integers u,v with u+v ≤ r. Write j = p+6u+14v.

| k | Allowed p |
|---:|---|
| 11 | 0, 1, 3, 9 |
| 13 | 0 to 3, 6, 13 |
| 15 | 0, 1, 3, 8, 9 |
| 17 | 0 to 7, 23 |
| 19 | 0 to 3, 5, 8, 10, 29 |
| 21 | 0 to 4, 6, 7, 9, 12 to 14, 17, 18, 20, 22 |
| 23 | 0 to 4, 8, 12 to 14, 43 |

> For each such j, the minimum is S+2j from L+1+27j through L+13+27j. When j = 0 this also holds at L. Beyond the right endpoint the minimum is strictly larger.

Every row contains 0 and 1, which gives the first and third ranges on page one. For j > 0 the preceding start L+27j cannot be added by this argument. It is the right endpoint of the earlier family with index j−1 whenever that index is available.

### Finding a representation

For each p with j−p nonnegative and even, put b = (j−p)/2. Solve 3u+7v = b by taking the largest integer v ≤ b/7 congruent to b modulo three. Replacing v by v−3 increases u by seven, so the largest feasible v minimizes u+v. It suffices to test that v ≥ 0 and u+v ≤ r.

### Parameters for the construction

Write s = S+2j, c = 5N−9s = (N−27)/2−18j and t = L+13+27j−e. Then

    2t+3c+2e = 2N,       N−2c = 27+36j.

Here e ranges from 0 to 12, with e = 13 allowed only at j = 0. The layout on page four gives c = 6m positive.

<!-- page -->
## A lower bound for signed entries

Reflect to make all targets positive. Suppose a competing cube has w occupied cells. Call an occupied cell visible if it lies alone on some line. It can do so on only one line, since otherwise a sum repeats. There are V singleton lines for V visible cells and no empty lines. Hence 3w ≥ 2N−V.

Remove singleton lines and every line meeting a hidden occupied cell. At least

    B ≥ N−V−3(w−V) ≥ 5N−9w

lines remain, where B is the actual number. On each, choose two occupied cells. Both are visible and their weights are positive. All visible weights are distinct, and any one can be chosen at most twice. The selected total is at least twice the sum of the smallest B targets, and at most the sum of the largest B targets. For B > 0 this gives

    2t+3B ≤ 2N+1.

If w ≤ s−1 then B ≥ c+9. This contradicts the displayed inequality for e ≤ 12. If t is past the right endpoint, even B ≥ c is impossible, so w > s. Both comparisons allow negative hidden values. The middle row on page one uses the same argument with 2t+3c = 2N+1−2e for its own c and 0 ≤ e ≤ 13.

### The exceptional first start

At j = 0 and e = 13, equality would be necessary throughout for w ≤ s−1. Thus w = (N+1)/2, B = c+9 = (N−9)/2, and V = 2N−3w = B+3. Each nonsingleton line has exactly two occupied cells. The two hidden cells meet six distinct lines.

The B smallest targets each occur twice among the selected weights. Each of the three remaining visible cells must therefore meet a hidden cell on each of its nonsingleton lines. These must be different hidden cells, since distinct points share at most one line. The two hidden cells have no common line. To have a common neighbor they must differ in exactly two coordinates. Only the two other corners of their rectangle can be common neighbors. Three are required.

This is the [odd-side exclusion](https://github.com/Digital-ZEL/open-math-agents/pull/19) used by `NumberCube.oddBridgeLower`. That theorem proves the new lower bounds and strict increases without any construction assumptions beyond room for c ≥ 1.

<!-- page -->
## Building the cycles

Each cycle vertex and each anchor has one singleton line. Other lines pair adjacent vertices or an anchor with a hidden cell. Each anchor meets one hidden 1 and one hidden 2. The finite file `blocks.json` contains 57 centers and three clusters. The checker enumerates projected pairs in all three directions, checks singleton counts and all cyclic adjacencies, and verifies both neighbors of every anchor.

### The center and outer clusters

Reserve the last k symbols per axis. Center (k,p) contains (3k²−27)/2−18p cycle vertices and 9+12p anchors. It has one cycle of length 6ℓ with ℓ ≥ 1, and otherwise six-cycles. In particular ℓ ≤ (23²−9)/4 = 130.

Partition the remaining symbols into M = 6r pairs (2i,2i+1). The six pairs with the same index modulo r form a cluster. Add the last center symbol as its local symbol zero. A cluster covers all its projected pairs except (0,0), already in the center. Use u clusters of type 6, v of type 14, and the rest of type 0. Type d contains 42−3d six-cycles and 12d anchors.

### Crossing between groups

Use the pair construction from [the zero-interval proof](https://github.com/Digital-ZEL/open-math-agents/pull/18). Put h = (k−1)/2. For 0 ≤ d < M take w = 2d below 3r and w = 2d+1 otherwise, reduced modulo M. Keep triples of differences d,w,w−d all nonzero modulo r. Each column has distinct retained values, by parity for w and by the two successive ranges for w−d. At most twelve choices are lost. Six d are multiples of r, at most three more have w−d zero modulo r, and at most three more solve 2d ≡ 0 or −1 modulo r on the respective halves.

Use M−6−h choices. For r=3, h=5 use d=1,2,4,5,7,8 with w=2d and add (10,5). Take all translates (i,i+d,i+w) modulo M. In each projection match its h unused admissible differences to the h pairs of unshared central symbols in the omitted coordinate, taking every translate. This covers every remaining pair once.

Each resulting block of three pairs carries the cycle 100, 110, 010, 011, 001, 101 in local bits. There are M(M−6+2h) ≥ 396 such blocks. Counting lines now gives N = 2c+3(9+12j) and m = c/6 ≥ 396+ℓ.

<!-- page -->
## A change in the middle of the labeling

Let e = 3w+z with 0 ≤ z ≤ 2. We need a permutation of 0 through 6m−1 on the cycles. Its adjacent sums must cover the half-open interval below, with one triple removed.

    [3m+z−3, 9m+z)   except   [g, g+3),     g = (4+2z)m+z−3.

For z = 0 or 1, use the table `PATTERNS` in `odd_bridge.py`, indexed by z and the parity of m. It specifies b ≤ 5, a base row, and b+2 fixed rows. Put q = (m−b)/2. Each pair (a,h) denotes aq+h. Add i times (1,1,−2,1,1,−2) to the base row for 0 ≤ i < 2q, **omitting i = q−2 and q−1**. Insert the fixed rows. There are now m rows.

### Why the table works for all lengths

For labels and adjacent sums separately, subtract the desired generating polynomial from the sum of X raised to each mark. Multiply by 1−X². A single mark x contributes X^x − X^(x+2). For a progression with first exponent x and length d, unit steps leave terms at x and x+1 minus terms at x+d and x+d+1. Steps of two leave X^x − X^(x+2d). Reverse a decreasing progression first. Use the two runs [0,q−2) and [q,2q).

All remaining exponents have the form aq+h. The finite additions in `polynomial.py` cancel at every pair (a,h) in all eight identities. The four templates use respectively 46, 64, 46, 52 distinct pairs for vertices and 48, 66, 48, 54 for edges. Cancel 1−X² in the Laurent polynomial ring. This proves both multiset equalities for every q ≥ 2. Replacing x by 6m−1−x changes adjacent sums y to 12m−2−y, giving z = 2 from z = 0.

### Joining ℓ rows

Since m ≥ 396+ℓ and ℓ ≤ 130, q−2 ≥ ℓ. Join the first ℓ progression rows, beginning at the largest index and moving down. For consecutive rows ABCDEF and abcdef, delete edges de, fa, AB, CD and insert Ba, AC, eD, df. This joins the two cycles and leaves DE and FA available for the next join. The identities F = C+1 and A+B = D+E+1 preserve the four sums as a multiset. The Lean theorem `OddBridge.hexIdentities` verifies the exchange and reflection.

<!-- page -->
## Filling every remaining sum

Place t+x on the vertex labeled x. The singleton sums occupy [t,t+c). Write B = t+N−c−3w. Substitution into the adjacent-sum formula gives [B−3,B+c) except for the triple beginning at B+(1+2z)m−3.

The three uncovered parts are the middle interval [t+c,B−3), the missing triple and the last 3w sums. The first has length 27+36j−3w−3 ≥ 12. All lengths are multiples of three. Give the smallest value of each successive triple to one anchor. With its hidden neighbors 1 and 2 it realizes the whole triple.

Each hidden color has one cell per three anchors. All occupied cells are positive, and the support is

    c + 5(N−2c)/9 = s.

Negation gives the reflected example. This completes the two new rows on page one and every additional interval on page two. The included earlier generator `odd_bands.py` provides the intervening fourteen starts by its [six- and nine-cycle argument](https://github.com/Digital-ZEL/open-math-agents/pull/21).

### The extra side-51 rows

At positive t there is no empty line, so 4w ≥ 2N and at least 3,902 cells are necessary. The file `paths51.json` contains a common list of 3,902 positions and one row of weights per start from 1,900 through 1,957. Checking all three projections verifies every sum. The layouts came from a path on 3,898 vertices and four further cells. The check needs no assumption about that search.

For 1,999 through 2,012 take p = 1 in the earlier family on center 15. The program `check_window.py` checks all 226 signed examples from 1,900 through 2,012, totaling 1,763,478 sums per method.

### What was checked

The general proof uses finite geometry certificates, symbolic identities and the written assembly. Lean proves the lower bound, the local exchange and the full side-51 theorem. In that finite theorem, inverse line indices and sample values give a lower estimate on every target. Equality of total weights forces equality on every line. The formal lower bound still permits negative entries.

Direct enumeration and the arithmetic test agreed on 69,788 distinct pairs (n,j) through side 501 for the new construction. The audit reconstructed every new band on odd sides 47 through 69 and selected bands on six larger sides. Sparse accumulation and dense slicing each verified **195,322,956 line sums** in 17,092 signed arrays across 656 bands. Six invalid inputs were rejected.

Both signs of the 41 starts through side 501 were checked by formula. The checker rebuilt all 2,460 corresponding arrays on 30 selected sides, with 54,770,916 sums per method. These samples overlap the preceding check.

<!-- page -->
## Reproduction

Use Python 3.10 or later in the extracted directory. Coordinates are zero based. Each sparse entry is a pair consisting of a coordinate triple and its value. Omitted entries are zero. The formula option uses integer arithmetic without allocating the cube.

```sh
sha256sum -c SHA256SUMS
python3 -B polynomial.py
python3 -B odd_bridge.py
python3 -B combined.py 51 1971 --formula
python3 -B combined.py 51 1958 --check Cube-51-1958.json
python3 -B combined.py 51 -9773 > reflected.json
python3 -B combined.py 51 -9773 --check reflected.json
python3 -B check_window.py
python3 -B audit.py --jobs 4
python3 -B check_lean.py
```

### Formal evidence

The last Python command checks 45 recorded receipts, five dependency digests and all 41 packed arrays. It does not invoke Lean. To replay independently, use Lean 4.33.1 and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` with its dependencies on LEAN_PATH. In a clean copy of the lean directory run the following in Bash.

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor \
         IntervalSamples OddBridgeLower HexJoin Band51At{1958..1998} \
         Window51
do
    lean -DautoImplicit=false -o "$m.olean" "$m.lean"
    leanchecker -v "$m"
done
```

The clean replay checked all 50 modules. All 45 compiled objects with reviewed receipts matched the recorded hashes. The final checks instantiated four exact minima on side 51 and the strict lower bound at 1,999.

### Further questions

The preceding results leave starts 1,899 and 2,013 on side 51 outside this proof. The general construction leaves the starts immediately below L open on many odd sides. The finite path examples suggest looking for a uniform labeling there.
