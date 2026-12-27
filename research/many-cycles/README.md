# More exact minima by placing several nine-cycles

This extends [the uniform bound and first two levels](../uniform-starts/README.md). As there, let N = 3n², let a be the first of the N consecutive line sums, and put t = max(a, 1 − N − a).

**Theorem.** Write n = 6m or 6m + 3 with m ≥ 2. Pick any positive **odd** k up to m² in the first case, or m² − 2m in the second. Whenever

> t = N − (27k − 1)/2 − e, with e an integer from 0 through 13,

the minimum number of occupied cells is **5n²/3 − k**. Entries may have either sign. For example, side 12 needs exactly 237 cells at every start from 379 through 392. The corresponding 14 negative starts follow by negation. The theorem makes no assertion for even k.

## Lower bound

With this capacity, N ≥ 108k, so t is positive and 9(k+1) ≤ N. A saving of k+1 would give at least 9(k+1) units of deficit in the inequality on page two of the [uniform proof](../uniform-starts/PROOF.md). It would force 2t + 27(k+1) ≤ 2N + 1. The actual left side is 2N + 28 − 2e ≥ 2N + 2. [ManyCycles.lean](ManyCycles.lean) proves the lower bound for general inputs satisfying these inequalities. The construction below is a written argument with executable finite templates.

## Arranging the blocks

First use a Latin square of order 2m, with rows and columns indexed by pairs (i,x), where i is taken modulo m and x is a bit. The symbol at (i,x), (j,y) is

> (i+j mod m, x XOR y XOR f(i,j)).

For m odd use f = 1 exactly when j = i+1 modulo m. For m even use f = 1 exactly when 2i ≥ m, taking 0 ≤ i < m. Each block (i,j) is a Latin subsquare of order two.

For n = 6m+3 increase the order by one. The positions (i,x), (i+x,x) form a transversal. The column indices are distinct, and the first symbol coordinate is 2i+x. For odd m each fixed x covers the residues once and the bit is x. For even m the parity fixes x, and the two choices of i differ by m/2, giving opposite bits. Replace the transversal by the new symbol, moving the displaced symbols to the corresponding new row and column. Put the new symbol at the new corner. Exactly 2m blocks were altered.

Choose k intact blocks. Replace every index by three coordinates. On each chosen block the four Latin entries collectively allocate all lines of a side-six cube since every pair of its three index sets occurs exactly once. Use the side-six [template](../uniform-starts/sharp/sharp6.json) and [nine-cycle](../uniform-starts/sharp/low.py) there. Use a full side-three template on each remaining Latin entry. No two pieces use a common line. The template incidence checks are those on page five of the uniform proof. Each line outside the cycles contains one anchor. Each anchor sees a fixed offset on one line and an adjustable offset on another. Each adjustable cell serves three anchors.

## Joint labeling

Use the positive start t. Write k = 2h+1 and c = 9k. Number the cycles i = 0 through k−1. In cycle i repeat these three digits three times in order.

> i, j = (i+h) mod k, 3h−i−j.

Each column permutes 0 through k−1. In the third column the indices i ≤ h give the evens in descending order and the rest give the odds in descending order. Two consecutive digits always sum to 3h minus the third, so the sums at each position run from h through 3h.

Use the cyclic base labels 0,5,1,6,2,7,3,8,4. At base label v with digit u place t + kv + u. Singletons give t through t+c−1. Adjacent base sums are 4 through 12 in some order. Thus pair sums form one interval starting at 2t+4k+h and ending at 2t+12k+3h. Relative to t these are exactly the c offsets from N−c−e through N−1−e.

## Partition of all remaining offsets

It suffices to partition [c,N−c−e) and [N−e,N) into triples (b,b+1,b+w), with every w used a multiple of three times. Intervals in this section exclude the right endpoint. For three triples with the same w, place w at one adjustable cell, put t+b at the corresponding anchors, and set all fixed offsets to one.

Write r = e mod 3. If r is zero use consecutive triples throughout. Otherwise put L = 18 for r = 1 and L = 27 for r = 2. Set B = N−2c−L−(e−r). Use the following special triples, with b = B+x for each listed x.

| r | x | w |
|---|---|---|
| 1 | 0, 2, c+4 | c+13 |
| 1 | c+6, c+8, c+10 | 6 |
| 2 | 4, 6, c+20 | c+5 |
| 2 | 0, 2, c+18 | c+8 |

To check coverage, measure from B. For r = 1 these triples cover [0,4), [c+4,c+17) and the first tail point. For r = 2 they cover [0,8), [c+8,c+12), [c+18,c+22) and the first two tail points. The remaining short runs [c+12,c+18) and [c+22,c+25) take three consecutive triples.

In both cases B ≥ c since N ≥ 12c. The prefix before B, the inserted gap of length c, and the remaining e−r tail points have lengths divisible by three. Fill every remaining run with consecutive triples. The total number of triples is (N−2c)/3, a multiple of three. Since each special group has three triples, the number with w = 2 is also a multiple of three.

The support is c + 5(N−2c)/9 = 5n²/3 − k. Negate every entry if t differs from a.

## Reproduce

Keep all four sibling directories together. Use Python 3.10 or later with assertions enabled.

    python3 -B cycles.py --test
    python3 -B cycles.py 12 3 0 --summary
    python3 -B cycles.py 12 3 13 > cube.json
    python3 -B ../certified-cubes/shifted.py 12 379 --check cube.json

The last file must fail the same check at 380. Use --reflect for the negative interval. The earlier atlas and generator retain their earlier bounds. This script supplies the improved examples.

For the formal lower bound, compile [UniformStarts.lean](../uniform-starts/UniformStarts.lean) as in its README. Put the resulting object on LEAN_PATH and run the following from this directory with the same Lean and Mathlib versions.

    sed '1s/^import FarStarts$/import UniformStarts/' ManyCycles.lean > CycleCheck.lean
    lean -DautoImplicit=false CycleCheck.lean -o CycleCheck.olean
    LEAN_PATH=".:$LEAN_PATH" leanchecker -v CycleCheck

The included Math Harness receipt checks the original module against the modular imports. Only the import line changes for the standalone check.

Digital-ZEL · 27 December 2026
