# A six-unit bound at 122 edges

**Result.** Suppose a maximal triangle-free graph on 28 vertices has maximum degree nine, exactly 122 edges and at least sixteen edges on every fourteen vertices. At each edge joining two degree-nine vertices the two residual edge counts sum to at most **88**. If eight vertices have degree below nine, they span **at least three edges**.

A vertex is full if its degree equals the maximum. Its residual is the graph outside its closed neighborhood. The maximum residual sum on a full edge now lies between 86 and 88. This removes nine of the 132 previous cuts at 122 edges. The counts for minimum residuals 41, 42 and 43 become **52, 44 and 27**.

We also give two arithmetic tests across all edge totals at degrees eight and nine. Together the results remove 177 of 5,329 cuts. The eight minimizing pairs and their edge ranges remain open. These are necessary conditions in the study of [Erdős 128](https://www.erdosproblems.com/128). Neither order 28 nor the general conjecture is settled.

## The last mark of sum seven

Write q(v) = 9 − deg(v) and let s(v) sum q over the neighbors of v. The total deficit is eight. For a full vertex the residual has 41+s(v) edges, by independence of the neighborhood. By [PR 149](https://github.com/Digital-ZEL/open-math-agents/pull/149) and [PR 150](https://github.com/Digital-ZEL/open-math-agents/pull/150) each full weight s is at most five, and the maximum full-edge weight sum is four through seven. Seven requires an edge yx of weights (4,3).

Assume that mark. The independent sets A = N(y) ∖ {x} and B = N(x) ∖ {y} have eight vertices each. Their deficits are four and three. The ten remaining vertices Z carry just one unit. Every full neighbor of y has weight at most three.

Write e for the edges of Z. The residuals of x and y give 44−e links from Z to A and 45−e to B. Summing degrees on A gives 16+e edges between A and B. The six cheapest cross degrees on either side sum to at least sixteen, so the other two are at least three each. Hence e ≥ 6. On each side the eight missing cross degrees sum to 48−e and the largest six sum to at most 32.

## Reconstructing the marked edge

Use the [attachment procedure of PR 150](https://github.com/Digital-ZEL/open-math-agents/blob/6eb7b4d2544cc742504c280809b32f2ba22b550c/research/sparse-28-sixtyfour/README.md). For every triangle-free Z, place the one deficit and split 9−deg_Z(i)−q(i) at each row i into its two loads. Both are positive by maximality at the missing links to x and y. The program counts these load profiles after the following necessary tests.

For any row subset U with at least five rows, take x, U and the j = 13−|U| cheapest vertices of A, charging for hits on U. The load on that side must be at least t+(8−j)⌈t/j⌉ for t = max(0,16−e(U)). Exchange x with y and A with B. Adjacent rows need disjoint supports on both sides.

A column on A misses exactly the B columns sharing a row with it. Indeed these rows are the only possible common neighbors across a missing pair. Its deficit equals the missing count minus its number of rows. If row i has loads a,b and lies in no independent row set larger than h, then a·max(0,b−h) ≤ 4 and b·max(0,a−h) ≤ 3. At least a missing counts must reach b and conversely. Test each rank using the total and largest-six bounds.

## Checking both traversals

Transposition-equivalent rows may be sorted by deficit, then by A load. Columns with identical histories are interchangeable on each side. The budgets differ, so no exchange of sides is used. After every placement bound each column's final deficit below by its forced missing count less its largest possible independent support, using zero as the minimum. Check the total budgets, the missing counts and whether required common neighbors remain possible.

One traversal adds the missing rectangles of successive rows. Another rebuilds missing sets from the opposite supports. They check final degrees, the weight bounds and the eight-plus-six test at full edges. A separate profile count uses the original labels and bounds on subsets of up to five rows, obtaining the larger-set bounds by subtraction from the fixed totals.

The three profile counts match on **all 12,172 cores**. Of these 6,916 have profiles. Both attachment searches agree per core on visits and completions. Across 38,276,840 profiles each makes 11,639,930,503 visits and finds **zero survivors**. This excludes (4,3). Both traversals share the mathematical tests and catalogue. The catalogue is separately checked by adding independent neighborhoods and testing explicit isomorphisms.

Thus every full edge has weight sum at most six, leaving at least two units of deficit outside its two neighborhoods. The possible marks of sum six are (5,1), (4,2) and (3,3).

## When eight vertices are deficient

Let D be the eight deficient vertices. Each has degree eight. Write b for their internal edges and assume b ≤ 2. The twenty full vertices have total weight 64−2b. A full vertex of weight i has i neighbors in D and 9−i full neighbors. Call it an i-vertex, or simply a five, four and so on.

**Neighbors of a five.** Its four full neighbors form an independent quartet Q with weight sum T ≤ 4. The set D ∪ Q spans u = b+T edges. Each of the fifteen full vertices outside this set and the five pays a fee of its weight plus its hits on Q. Their total is

    S = (64−2b−5−T) + (32−T) = 91−2u.

With minimum fee j, extend D ∪ Q by a minimizer and any one of the fourteen others. The minimizer has at most 9−j available neighbors. Hence

    14·16 ≤ 14(u+j) + S−j + 9−j.

This gives j ≥ 11−u. Since 15j ≤ S and u ≤ 6, we get b=2, T=4 and j≥5. All four members of Q are ones.

**Neighbors of a four.** Its five full neighbors are independent with weight sum T ≤ 10. Now take D and these five. The fifteen remaining vertices, including the four, pay total 109−2(b+T). Adding each individually gives 15·16 ≤ 15(b+T)+109−2(b+T). Thus b+T ≥ 11. At least four of the five neighbors are twos.

## Excluding fives

Suppose a five exists and fix its quartet. Every other full vertex outside the quartet has fee at least five, and the five itself has fee nine. There are no zeros. Each two must hit at least three members of the quartet. Therefore it has at most four slots for fours. Each four needs at least four twos.

Write k,h,m,l,u for the counts of fives, fours, threes, twos and ones. The quartet has 32 full contacts, so

    4k + h + 2m + 3l + 4(u−4) ≤ 32.

With twenty vertices and weight sum sixty this gives k ≤ 2. But h+2k = l+2u, u ≥ 4 and h ≤ l. This is impossible.

We now have only fours or smaller. Let v count zeros. There is at least one four. Otherwise all twenty weights must be three and b=2, giving minimum residual 44, excluded by [PR 140](https://github.com/Digital-ZEL/open-math-agents/pull/140). The fours form an independent set H, so h ≤ 10 by the [independent-set bound](https://github.com/Digital-ZEL/open-math-agents/pull/104). We have

    h = l + 2u + 3v + 4−2b.

## Counting contacts twice

For each four take its five full neighbors P. Count edges from P to full vertices outside P and outside H. Any such outside vertex of weight i needs at least 16−b−T−i hits on P, by adjoining it to D ∪ P.

If T=10 then P consists of five twos. With b ≤ 2 the demand is at least

    2(l−5)+m+3u+4v + (2−b)(15−h) ≥ 10.

Indeed 15−h ≥ 5, and the weight and count identities give the bound. If T=9 then b=2 and P consists of four twos and one vertex of weight one. The demand is at least

    3(l−4)+2m+4(u−1)+5v = 24−h ≥ 14.

Let a count the latter neighborhoods. The total demand is at least 10h+4a. A two with z neighbors in H appears in z neighborhoods and contributes at most z(7−z) ≤ 25−3z, with equality only for z=5. A one contributes at most z(8−z) ≤ 16. The twos have 5h−a contacts with H. Consequently

    10h+4a ≤ 25l − 3(5h−a) + 16u.

Substitute the identity for h. Equality is forced throughout, with b=2, u=v=a=0 and l=h. Each two meets five fours. Every demand is met exactly. In particular each three has exactly one neighbor in each P, and every two outside P has exactly two neighbors in P.

## The two equality cases

If h=5, all five twos meet every four. The ten threes each have one neighbor among the twos and five among the threes. Thus the threes induce the complete bipartite graph with parts of size five by equality in Mantel's theorem. Each two has two remaining neighbors, both threes in the same part by triangle-freeness. This cannot cover each odd part exactly once.

If h > 5, every two misses a four. Its two remaining neighbors both lie in that four's P, hence are twos. No three is possible and h=l=10. The twos form a union of cycles. Adjacent twos have complementary neighborhoods of size five in H. The cycles are even, hence one ten-cycle or cycles of lengths four and six. Each four selects one parity class per cycle.

Choose a vertex d isolated inside D. It must meet some two. Otherwise its eight neighbors are fours, and a missed four cannot have a common neighbor with d. Write x for its number of neighbors in H. It sees at most five twos by independence, so x ≥ 3. A two it sees rules out five fours, giving x ≤ 5.

The fours adjacent to d must avoid that two. This fixes one parity choice and leaves at most two patterns. Two of these fours have identical neighborhoods P among the twos. Take d, P and the other eight fours. This half spans exactly 25−10+x−2 ≤ 18 edges. But the degree sum of thirteen full vertices and d is 125. Subtracting 122 gives three more edges than the complementary half, which spans at least sixteen. The contradiction proves **b ≥ 3**.

## Full subsets at both maximum degrees

Now let d be the maximum degree, eight or nine. Put E for the total edges and t = 14d−E. The deficient set has f vertices and b edges. Its complement F has p = 28−f vertices and a = dp+b−E edges. A cut is indexed by d, the minimum full residual m, E, f and b.

Any fourteen vertices of F have degree sum 14d. Their induced edge count exceeds that of their complement by t. Thus the lower bound on them is 16+t. Let L(n) be a resulting edge floor on n vertices of F, zero below fourteen. Start at L(14)=16+t. For larger n test candidate edge counts M from ⌈nL(n−1)/(n−2)⌉ by deletion averaging.

Try every maximum degree z with nz ≥ 2M and M−z ≥ L(n−1). At least 2M−n(z−1) vertices have degree z. If this reaches 3, 6 or 9, respectively, there are 2, 3 or 4 independent maxima by the small triangle Ramsey numbers. Deleting k of them must leave at least L(n−k) edges whenever n−k ≥ 14.

For n ≥ 16 the graph left after removing a maximum vertex has degree cap c = min(z,M−z−L(n−2)). Its degree sum must fit this cap. In the original graph the z independent neighbors have degree sum at least B = 2M−z−(n−1−z)c. Deleting their k largest degrees gives M−⌈kB/z⌉ ≥ L(n−k) for 2 ≤ k ≤ min(z,n−14). The first count passing any degree case is the next floor. Require a ≥ L(p).

## A maximum degree inside F

Put r = m−E+d². This is the minimum neighborhood deficit on F. There are w = 2t−f extra deficit units after assigning one to each deficient vertex. In F the minimum degree is at least g = d−7 by [PR 105](https://github.com/Digital-ZEL/open-math-agents/pull/105) and [PR 151](https://github.com/Digital-ZEL/open-math-agents/pull/151).

Try the maximum degree z in F between g and min(d,p−1), with pz ≥ 2a, a−z ≥ L(p−1) and d−r ≤ z ≤ d−r+w. The lower bound uses a vertex attaining r. The upper bound holds at every vertex because only w extra units are available. When r > 0 require z < d.

For a full edge the deficient neighbors at its ends are disjoint. Their total deficit is at least 2r, with at most w extra units. Thus the two degrees inside F sum to at most 2(d−r)+w. For a maximum vertex its neighbors in F therefore have degree at most

    c = min(z, 2(d−r)+w−z, a−z+1−L(p−2)).

The last term deletes the two endpoints, counting their common edge once. Let n=p−1−z and J be the sum of degrees in F of those z independent neighbors. The n nonneighbors have degree sum 2a−z−J and span a−J edges. Require

    zg ≤ J ≤ zc,     ng ≤ 2a−z−J ≤ nz,
    L(n) ≤ a−J ≤ ⌊n²/4⌋.

Failure for every z excludes the cut. Passing is inconclusive.

## Results and replay

The input in cuts.txt lists the five indices d,m,E,f,b in that order, sorted from the table through PR 151. The three exclusion columns are applied in order. The last uses the eight-deficient result only at E=122.

| d | m | Input | Complement | Pivot | Eight | Retained |
|---:|---:|---:|---:|---:|---:|---:|
| 8 | 44 | 716 | 28 | 10 | 0 | 678 |
| 8 | 45 | 323 | 14 | 3 | 0 | 306 |
| 8 | 46 | 88 | 6 | 0 | 0 | 82 |
| 8 | 47 | 3 | 0 | 0 | 0 | 3 |
| 9 | 40 | 1,812 | 13 | 40 | 0 | 1,759 |
| 9 | 41 | 1,379 | 13 | 20 | 3 | 1,343 |
| 9 | 42 | 749 | 7 | 9 | 3 | 730 |
| 9 | 43 | 259 | 2 | 3 | 3 | 251 |

The two implementations agree on 168 floors and every cut. One intersects bounds on J. The other enumerates edge counts among the nonneighbors. All previous edge ranges survive.

Lean 4.33.1 checks twelve supporting arithmetic statements in Six.lean. The graph arguments, the enumeration and its coverage are external to Lean. The work is a partial result with no prize claim. See the reproduction instructions below.

## Reproduction

Use Python 3.10 or later and a C++17 compiler supporting GCC bit operations. Run from this directory. Replace sha256sum with shasum -a 256 on macOS. The full run can take considerable CPU time. Set CXX, JOBS and an executable TMPDIR as appropriate.

```bash
sha256sum -c SHA256SUMS
python3 -B audit.py
python3 -B equality.py
python3 -B controls.py
python3 -B replay.py
python3 -B replay.py sample
JOBS=4 python3 -B replay.py full
lean Six.lean
```

The saved check validates ordered records and totals. Each line has C, zero-based core index, profile count, visit count per traversal and survivors. The sample rebuilds the catalogue, tests a block with nonzero profiles and checks the short final interval. The profiles mode recounts every load profile. Full mode rebuilds all three searches in 1,218 intervals each. Only a complete traversal supports a fresh exclusion.

The small equality checks enumerate weight histograms and parity choices. The controls require rejection of a missing interval, repeated index, survivor, invalid side exchange and mismatched visits or profile counts. Stop on any incomplete coverage, disagreement, compiler failure or survivor. An arithmetic check alone cannot validate the graph searches.
