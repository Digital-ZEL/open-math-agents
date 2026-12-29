# Fourteen consecutive starts on every odd side from 47

**Minimum support in signed integer cubes**
29 December 2026

Choose an odd side n ≥ 47 and let N = 3n². Fill the cube with arbitrary integers so the N axis-parallel line sums are a, a+1, …, a+N−1 in some order. Write t = max(a,1−N−a). Negating all entries exchanges the two possible starts with the same t.

> **Theorem.** Whenever (N+85)/4 ≤ t ≤ (N+137)/4, the minimum number of nonzero cells is (N+5)/2. Once t passes the upper endpoint, at least one more cell is necessary.

These endpoints are integers because N is 3 modulo 4. On side 51 every start from **1,972 through 1,985** needs exactly **3,904** occupied cells. The reflected starts are −9,787 through −9,774. At 1,986 the lower bound rises to 3,905.

### A larger family

Write n = 12r+k using r = max(3,⌊(n−13)/12⌋). Choose p from the row for k and nonnegative integers u,v with u+v ≤ r.

| k | Allowed p |
|---:|---|
| 11 | 0, 8 |
| 13 | 0, 3, 12 |
| 15 | 0, 1, 2, 8, 17 |
| 17 | 0 through 4, 9, 22 |
| 19 | 0 through 6, 8, 9 |
| 21 | 0 through 9, 11, 12, 14, 18, 20, 22, 23, 24 |
| 23 | 0, 4, 8, 12, 13 |

Put j = p+6u+14v. Add **27j** to both interval endpoints and **2j** to the minimum. The same conclusion holds, including the strict lower bound after the upper endpoint. The case p = u = v = 0 proves the opening theorem. Different j give disjoint intervals. Different representations of one j count only once.

For instance, n = 51 gives 35 distinct bands, covering 980 signed starts. Some overlap prior results. This construction does not claim to classify the intervening starts. The [original question](https://mathoverflow.net/questions/162476/) allows the interval to vary. Here we prescribe it and minimize support.

<!-- page -->
## Why the minimum cannot be smaller

Let s be the prescribed answer and let c count the cells we will arrange in cycles.

    s = (N+5)/2+2j,       c = 5N−9s = (N−45)/2−18j.
    t = (N+137)/4+27j−e,       0 ≤ e ≤ 13.
    2t+3c+2e = 2N+1,       N−2c = 45+36j.

The construction below gives c ≥ 9. This also follows from the center table since N ≥ 3k²+36·14r. In particular 47+36j ≤ N.

### Counting incidences

Consider any competing array with S nonzero cells. A visible cell occurs alone on at least one line. It cannot occur alone on two lines since that would repeat a sum. Thus V visible cells give V singleton lines. No line is empty because the targets are positive after reflection. Consequently 3S ≥ 2N−V.

Discard singleton lines and all lines through hidden occupied cells. The number B remaining satisfies

    B ≥ N−V−3(S−V) ≥ 5N−9S.

Every remaining line contains at least two occupied cells, all visible. Their weights are positive and pairwise distinct across cells because each weight is a singleton sum. Select two cells on each remaining line. A cell can be selected at most twice. Their total weight is at least twice the sum of the B smallest targets and at most the sum of the B largest. When B > 0 this gives 2t+3B ≤ 2N+1.

If S ≤ s−1 then B ≥ c+9, contradicting 2t+3c = 2N+1−2e since 2e ≤ 26. Once t exceeds the upper endpoint, even B ≥ c is impossible. Thus S > s there. This proof allows negative hidden values throughout.

### Five cases where the bounds now meet

At j = 1 and e = 0, the new arrays improve five earlier upper bounds from factor-three expansions. Every reflected case has the same minimum.

| Side | Start | Old upper bound | Exact minimum |
|---:|---:|---:|---:|
| 57 | 2,498 | 4,887 | 4,878 |
| 75 | 4,280 | 8,451 | 8,442 |
| 81 | 4,982 | 9,855 | 9,846 |
| 87 | 5,738 | 11,367 | 11,358 |
| 93 | 6,548 | 12,987 | 12,978 |

### What Lean checks

The declaration `NumberCube.oddBandLower` proves both inequalities directly for the signed support set, with explicit hypotheses 47+36j ≤ N and 4t ≥ N+85+108j. It uses the earlier general deficit bound. The local labeling identities on page four also have Lean proofs. The upper bound combines the written assembly below with finite coordinate certificates.

<!-- page -->
## Assembling the coordinates

Every building block consists of disjoint cycles, anchors, and hidden cells marked 1 or 2. Each cycle vertex and anchor has one singleton line. The remaining lines pair neighboring cycle vertices, or pair an anchor with a hidden cell. Each anchor sees one hidden cell of each kind.

The file `blocks.json` gives 49 centers and three cluster choices. The checker enumerates every projected pair in each direction, verifies distinct points, singleton counts and cycle edges, then inspects both neighbors of each anchor. No search assumption enters the proof.

### Center and clusters

Reserve the last k symbols on each axis for the center. Its tile for p contains (3k²−45)/2−18p cycle vertices and 15+12p anchors. It has one cycle of length 6b+9 for some b ≥ 0, and otherwise six-cycles.

Group the remaining symbols into M = 6r pairs (2i,2i+1). The six pairs with the same index modulo r form a cluster of twelve symbols. Include the last center symbol as its thirteenth, indexed locally by zero. The cluster covers all its projected pairs except (0,0), already covered by the center.

Use u clusters of type 6, v of type 14 and all others of type 0. A cluster of type d contributes 42−3d six-cycles and 12d anchors. Thus the total anchor count is 15+12j. The remaining pairs below introduce no anchors.

### Pairs between groups

Write h = (k−1)/2. Use outer differences d modulo M with d, w and w−d all nonzero modulo r, where w = 2d for d < 3r and w = 2d+1 modulo M otherwise. The retained w are distinct by parity, and the differences w−d are distinct because they are d or d+1. At most twelve d are excluded. Six are multiples of r, at most three more fail the w−d test on the upper half, and at most three more fail the w test by solving 2d ≡ 0 or −1 modulo r.

Take M−6−h choices and all translates (i,i+d,i+w). When r=3 and h=5 use d=1,2,4,5,7,8 with w=2d and add (d,w)=(10,5). Each projection lacks exactly h permissible differences. Match those to the h central pairs in the omitted coordinate and use all translates of each difference. Each required pair now occurs once. Put a six-cycle in each resulting two-symbol block. The pair coverage gives N = 2c+3(15+12j), as claimed.

<!-- page -->
## Labeling the cycles and anchors

Set c = 6m+9. The cycle lengths are 9+6b and m−b copies of six. We use the earlier six- and nine-cycle formulas in `labels` and the joining rule in `verify_labels`. They give a permutation of 0 through c−1 on the vertices. Let e = 3q+r′ with 0 ≤ r′ ≤ 2.

| r′ | Adjacent sums before the translation by 2t |
|---:|---|
| 0 | [3m+4,9m+13) |
| 1 | [3m+2,9m+14) except [5m+5,5m+8) |
| 2 | [3m+3,9m+15) except [7m+9,7m+12) |

Here intervals are half open. The first two rows follow from `SixNine.label_sets` and the fact that the number of entries equals the size of the target set. Replacing each vertex x of row 1 by c−1−x gives row 2. To join b six-cycles to the nine-cycle, use the last b rows as specified in `verify_labels`. The first splice and each further exchange preserve the multiset of adjacent sums by `SixNine.join_identities`. Applying that identity to the indicator of each integer proves preservation of multiplicity.

### Filling the gaps

Put t+x at each cycle vertex labeled x. The singleton sums are [t,t+c). Write B = t+N−c−3q. Substitution into the table gives the upper endpoint B+c for the translated edge sums. They start at B when r′ = 0, or B−3 otherwise. In the latter case the missing triple starts at B+r′c/3−3.

The gaps now consist of the middle interval from t+c to the first edge sum, the missing triple if present and the last 3q targets. The middle length is N−2c−3q minus three if there is a missing triple. It is nonnegative and divisible by three since N−2c ≥ 45. Assign each consecutive triple to one anchor, writing its smallest value there. The hidden entries 1 and 2 supply the two other sums.

Each color of hidden cells has one cell per three anchors. All entries used are nonzero, so the support is c+5(N−2c)/9 = s. Negating the entries supplies the reflected start.

<!-- page -->
## Verification and reproduction

Run in the extracted directory with Python 3.10 or later. A sparse witness lists pairs `[[x,y,z],value]` with coordinates starting at zero. Every unlisted entry is zero.

```sh
sha256sum -c SHA256SUMS
python3 -B odd_bands.py
python3 -B odd_bands.py 51 1972 --check Cube-51-1972.json
python3 -B odd_bands.py 51 -9774 --cells > reflected.json
python3 -B odd_bands.py 51 -9774 --check reflected.json
python3 -B odd_bands.py 51 1985 --formula
python3 -B benchmarks.py
python3 -B audit.py --jobs 4
python3 -B check_lean.py
```

The formula option avoids constructing the cube. For each center choice p, put b = (j−p)/2 when this is a nonnegative integer. The equation is 3u+7v = b. Take the largest v ≤ b/7 congruent to b modulo three. This minimizes u+v, so testing the resulting nonnegative counts suffices.

The audit compared this test with direct enumeration on odd sides 47 through 501, finding 67,987 distinct pairs (n,j). It built every band from this construction on odd sides 47 through 69, plus four bands apiece on sides 71, 75, 83, 99, 101 and 147. There were 582 bands and 16,296 signed arrays. Sparse accumulation and dense slicing each checked **191,011,800 line sums**. Six deliberately invalid inputs were rejected.

### Formal evidence

The last Python command checks recorded evidence. For an independent kernel replay, use Lean 4.33.1 with the Mathlib checkout at `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. In a clean copy of `lean/` run

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts Shifted SixNine JoinCycles OddBandLower
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
```

The independent replay checked all five modules. Four compiled object hashes matched the reviewed receipts. The global geometric construction is a written proof with executable checks. It uses the [signed layout](https://github.com/Digital-ZEL/open-math-agents/pull/18) and the earlier [cycle labelings](https://github.com/Digital-ZEL/open-math-agents/pull/5).
