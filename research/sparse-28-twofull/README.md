# Two full neighbors at order 28

**Proposition.** In a maximal triangle-free graph on 28 vertices of maximum degree nine, suppose every fourteen vertices span at least sixteen edges. Every vertex of degree nine has **at least two neighbors of degree nine**. Consequently the graph induced by the degree-nine vertices has minimum degree at least two, contains a cycle and has at least as many edges as vertices.

This is a computer-assisted restriction on [Erdős 128](https://www.erdosproblems.com/128). It leaves the general problem and order 28 open. The proof uses [the incidence bound and enumeration method in PR 150](https://github.com/Digital-ZEL/open-math-agents/blob/6eb7b4d2544cc742504c280809b32f2ba22b550c/research/sparse-28-sixtyfour/README.md). Call a degree-nine vertex full.

## What one full neighbor would imply

Fix a full vertex x. Its nine neighbors are the owners and the eighteen other vertices are rows. Each owner gives an independent column of its adjacent rows. A row's support is the set of its owners, and its weight is the size of its support. Maximality makes the weights positive. Write W for the total weight.

By PR 150, W is at least 64. If at most one owner is full then W is at most 8 + 8·7 = 64. Equality requires exactly one column of size eight and eight of size seven. We rule out this size distribution only.

Write f(J) for the weight sum plus the edge count of a row set J. On five rows f is at least sixteen, by adjoining the owners. On four rows of value p the fourteen extensions have combined added cost at most 64 + 36 − 2p by the degree bound. Thus 14·16 ≤ 12p + 100, giving p ≥ 11. On three rows the same calculation gives 15·11 ≤ 13p + 91, so p ≥ 6. We make **no adjacency assumption on two rows of weight one**.

## Reconstructing the columns

The deficit bound in PR 150 gives Σ max(4−w,0) ≤ 12. The five cheapest rows weigh at least ten by Mantel. These tests leave 151 sorted lists of weights. In each list try one type of size eight and eight of size seven. A type lists the weights in a column. Across all columns a weight w occurring n times must occupy exactly wn positions.

Use the column inequalities in PR 150. The cheapest three through six entries weigh at least 6, 11, 16, 22 respectively. If S is the type sum and h its maximum intersection with another column, require h ≤ S−23 at size seven. At size eight with largest weight M require h ≤ S−22−M. The second largest intersection j must satisfy j ≤ h, h+j ≤ S−24 and h+7j ≥ S−8. The maximum intersection is at least the ceiling of (S minus column size) divided by eight. These tests leave 51 lists. The first enumeration orders types by their minimum. The second places the column of size eight first and uses the remaining multiplicities.

Build the graph on the rows L of weight below four with maximum degree four, triangle-freeness and the bounds on f. As in PR 150, for each row of weight four its neighbor mask on L is independent and has size at most five. It must hit all triples of value six and four-sets of value eleven. Compare the necessary mask hits with the available degrees on every subset of L. A triple of value seven can have at most two outside rows costing four at the triple, since such rows form a clique. The precise capacity argument is in the section on the light graph in PR 150. Two constructions agree on the eleven surviving lists and the minimum number of edges in L.

Enumerate type multisets again. Apply the pairwise intersection caps, the supply test at each column and the balanced intersection test on every subfamily from PR 150. On U, the rows outside L, require at least the number of disjoint pairs given by the thirteen-row bound in that proof, strengthened below in one case. After each prefix, a pair can only finish disjoint if the exposed supports are disjoint and the remaining demands fit in the unused columns. The two traversals split equal-weight rows by previous column memberships, one with ordered labels and one with multiplicities. They restore all light rows with the original column multiplicities and caps. The count is a traversal count and need not count isomorphism classes.

## Testing a completed incidence matrix

For a row i write D(i) for the other rows having disjoint supports. Every residual neighbor belongs to D(i). The union of the supports in D(i) together with the support of i must cover all nine owners. Otherwise the missing link from i to an owner has no common neighbor. Also

    Σ min(9−w(i), |D(i)|) ≥ 80,

because every full residual has at least forty edges by the [separate residual exclusion](https://github.com/Digital-ZEL/open-math-agents/pull/123) and the preceding reductions in PR 150. The coverage and degree tests eliminate ten lists. The last one consists of two ones, five threes, eight fours and three fives.

## Three common neighbors

On this last list the graph on L has only twenty labeled possibilities. The two ones a and b have three common neighbors T among the threes. Each has one further neighbor among the threes, and those two further neighbors are adjacent. These are all the light edges. Every four must meet a or b.

For a short separate verification, add the seven light rows in weight order, trying every independent subset of earlier neighbors while maintaining degree at most four. Reject a violation of the three-, four- or five-row bound. For each terminal graph test every independent mask on the seven rows as the contacts of a four. Check the new four- and five-row bounds. The script shape.py verifies the description above even without the other capacity tests.

The ones have at most eight residual neighbors each and four already lie in L. All eight fours therefore meet exactly one of the ones, four on each side. Neither one can meet a five. A member of T cannot meet any four since this would give a triangle through one of the ones. Its only possible neighbors outside L are the three fives.

In particular, take x, the eleven rows in U and any two members of T. The latter are nonadjacent and contribute at most six edges to U. Thus **U must span at least ten edges**. This justifies the stronger disjoint-pair bound before restoration.

For a three to belong to T its support must miss both singleton supports. Its own support, the two singleton supports and the supports of all fives disjoint from it must together cover all nine owners, by maximality. At least three rows must pass this test. No candidate has three.

The two searches agree on 69,119,297 completed incidences for the last list. Of these 32,475 pass owner coverage and 616 also meet the degree-sum threshold. The first program further checks availability for the split of the fours, leaving 276. None passes the three-row test. The other program applies the three-row test directly to all 616 and also finds zero. This excludes a full vertex with just one full neighbor.

## Reproduction

Use Python 3.10 or later with assertions enabled and a C++17 compiler supporting GCC bit operations. Run from this directory on an executable temporary filesystem.

```bash
sha256sum -c SHA256SUMS
python3 -B shape.py
JOBS=3 python3 -B replay.py
```

On macOS use `shasum -a 256 -c SHA256SUMS`. Set CXX and TMPDIR if needed. The order-ten catalogue is identical to the one independently rebuilt in PR 150. The replay compares both list screens, light minima, normalized type multisets, traversal depths and completion counts. The two programs can order the same multiset differently. Equal histories may be permuted within each weight class.

In expected.txt the list key omits the fours and puts larger weights after a plus. The next fields give the U bound, number of grouped descriptions and ten prefix totals from depth zero to nine. After the bar come the complete count, largest degree capacity, coverage count, largest capacity after coverage, count reaching 80, split count, three-row count and a redundant further bound. Only the final list needs the last three diagnostics. Stop on any mismatch, missing case, nonzero exit or surviving configuration. No part of this additional enumeration is claimed as Lean-verified.
