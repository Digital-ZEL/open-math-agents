# Consecutive line sums on sides 47 and 99

**Minimum support for a prescribed integer interval**

29 December 2026

A cube of side 47 has 6,627 axis-parallel lines. Choose any integer a and require the line sums to be a, a+1, …, a+6,626 in some order. Entries are integers and may repeat or be negative. How few nonzero entries can we use?

> **The sums 1,664 through 8,290 require exactly 3,315 nonzero cells.** Move the interval one unit lower and 3,314 suffice. At 1,664, attaining the ordinary counting bound would require three distinct common neighbors where only two can fit.

## The complete answer on side 47

Call the number of nonzero cells the support. Negating all entries preserves support and sends a to −6,626−a. Write t = max(a, −6,626−a).

| Reflected start t | Minimum support |
|---|---:|
| −3,313 through 0 | 3,313 |
| 1 through 1,663 | 3,314 |
| 1,664 | 3,315 |
| 1,665 and above | 3,682 − max(0, ⌊(13,264−2t)/27⌋) |

The following ranges use the original start a. Both endpoints are included.

| Nonzero cells | All starts a giving this minimum |
|---:|---|
| 3,313 | −6,626 through 0 |
| 3,314 | −8,289 through −6,627 or 1 through 1,663 |
| 3,315 | −8,303 through −8,290 or 1,664 through 1,677 |
| 3,316 | −8,317 through −8,304 or 1,678 through 1,691 |
| 3,682 | At most −13,245 or at least 6,619 |

Together with [the previous tables](https://github.com/Digital-ZEL/open-math-agents/pull/12), this settles every prescribed start on sides 2 through 47. On side 99 we also determine the minimum for every reflected start from 7,357 onward. The [original question](https://mathoverflow.net/questions/162476/) lets the interval vary and asks about existence.

<!-- page -->
## Why the extra cell is necessary

On either side n put N = 3n² and t = max(a,1−N−a). Let s be the support. Call an occupied cell visible if it is alone on some line, and hidden otherwise. No cell is alone on two lines, since those sums would coincide. Thus the number v of visible cells equals the number of singleton lines.

At most one line is empty. Counting the three incidences of each occupied cell gives

    3s ≥ 2(N−1) − v,     v ≤ s,     s ≥ ⌊N/2⌋.

If t > 0 no line is empty. Then v ≥ 2N−3s, so s ≥ ⌈N/2⌉. Discard all singleton lines and all lines through hidden cells. The number b of surviving lines satisfies

    b ≥ N − v − 3(s−v) ≥ 5N−9s.

Choose two occupied cells on each survivor. Visible cells have distinct positive values because each value occurs as a singleton sum. Each can be chosen at most twice. The 2b choices therefore sum to at least twice the sum of the smallest b targets. Their sum is at most the sum of the largest b targets, since each surviving line contains only visible cells and zeros. For b > 0 this gives

    2bt + b(b−1) ≤ b(t+N−1) − b(b−1)/2,
    2t + 3b ≤ 2N+1.

Put R = max(0, ⌊(2N+1−2t)/3⌋). Thus s ≥ ⌈(5N−R)/9⌉. For side 47, 5N = 9·3,682−3, giving the floor expression on page one.

### Equality fails at one start

For odd N take t = (N+29)/4 and suppose s = (N+1)/2. Then v ≥ s−2 and b ≥ s−5 = R. Equality forces v = s−2, exactly two hidden cells and six distinct lines through them. All nonsingleton lines have exactly two occupied cells.

Since 2t+3b = 2N+1, the choices must use each of the smallest b targets twice. The other three visible cells must each meet hidden cells on both of their nonsingleton lines. Two distinct points share at most one line, so each must meet both hidden cells.

The hidden cells share no line. To have a common neighbor they must differ in exactly two coordinates. Only the other two corners of that coordinate rectangle can be common neighbors. This rules out the required three, raising the bound by one at 1,664 on side 47 and at 7,358 on side 99.

<!-- page -->
## Checking the side-47 constructions

The file `side47.json.xz` contains a compressed JSON list. Each row is `[t, [[position, value], ...]]`. Number the coordinates from 0 through 46. Encode (x,y,z) as 2,209x+47y+z. Omitted cells are zero.

| Evidence | Coverage |
|---|---:|
| Stored rows, −3,313 through 6,618 | 9,932 |
| Checks including both signs | 19,864 |
| Line sums computed by each method | 131,638,728 |
| Distinct finite original starts | 19,863 |

Both signs at t = −3,313 give the same interval. The dense verifier fills the grid and sums slices along each axis. It checks all 370 inverse ranges. For each signed case it also changes one cell and separately shifts the requested start by one. Both alterations must fail.

The independent sparse verifier reads one row at a time. Each occupied cell contributes its value to three counters. This verifier derives the lower bound from N and recomputes both signs, checking all positions and the sequence of starts.

### The two infinite tails

In `tails.json` each position has a positive intercept v and a slope d equal to zero or one. For t ≥ 6,619 set its value to v+(t−6,619)d. The intercepts give sums 6,619 through 13,245. Exactly 2,209 slopes are one, with one on each line. Every line sum rises by one per step and all 3,682 cells stay occupied. Negation covers the other tail.

### Finding the arrays

For negative reflected starts we used one cycle of 3,313 occupied cells. At zero we used the uniform construction. For positive starts below 1,664 a path of 3,310 cells and four extra cells sufficed. Higher starts use the [earlier constructions](https://github.com/Digital-ZEL/open-math-agents/tree/530b504f6f5a8dcd946f82620ad9a0071e58bc9d/research/sides-40-41) and additional layouts with seven groups of six coordinates and five shared coordinates. Switching cells between parallel slices joined short cycles before labeling.

### A check using sampled entries

For positive entries, assign each target a line and give an inverse index to prove the assignment is a bijection. If up to two entries on each line already reach its target, the full sum is at least that target. When three times the total cell weight equals the sum of all targets, equality must hold on every line. Lean uses this argument in `IntervalSamples.sharp` for the cases listed on page six.

<!-- page -->
## Five starts on odd multiples of 47

For odd d ≥ 3 put W = d² and h = (W−1)/2. For each j from 0 through 182 set t = 1,691+27j and s = 3,316+2j. On side 47d the minimum is **Ws** at all five starts

    T = Wt−h−e,     e ∈ {0, 3, 6, 9, 12},

and at their reflections. For example, side 141 needs 29,844 cells at starts 15,203, 15,206, 15,209, 15,212 and 15,215.

### Expanding the cube

In each positive finite row, every line has one or two occupied cells, at least one visible. Join two visible cells if they share a line. The graph has maximum degree two and admits a greedy three-coloring. For 0 ≤ i < W put

    A = i−h,     B = i if i ≤ h and i−W otherwise,     D = −A−B.

Each offset permutes −h through h. The two branches for D list h,h−2,…,−h and h−1,h−3,…,1−h.

Write i = du+v. Replace each occupied cell at (x,y,z) of value w by copies at (dx+u, dy+v, dz+((u+v) mod d)). Give a visible copy value Ww plus its color offset and a hidden copy value Ww. Any two residues determine the third. Each lifted line thus receives one color offset or the negative of the unused offset. The sums above each old line fill the interval of radius h around W times its sum. These intervals are consecutive.

### Moving the expanded sums

For each of the 183 seeds, c = 5N−9s and 2t+3c = 2N+1. The program `shift.py` checks that cycle cells give the c smallest sums and their edges give the c largest. Each other visible cell is an anchor meeting hidden values 1 and 2.

Put M = WN and C = Wc. Subtract e from each expanded cycle entry. Its singleton sum falls by e and each edge sum by 2e. The uncovered targets are [T+C,T+M−C−e) and [T+M−e,T+M). Their lengths M−2C−e and e are nonnegative multiples of three. Assign the first number of each consecutive triple to one anchor copy and reset the hidden copies to 1 and 2. This covers every target. Finally 2T+3C+2e = 2M+1. One fewer cell would require at least C+9 surviving lines, impossible since 2e < 27.

<!-- page -->
## Closing the upper range on side 99

Put N = 29,403 and t = max(a,−29,402−a). At t = 7,357 the minimum is 14,702. At 7,358 it rises to 14,703. For every t ≥ 7,359 the exact minimum is

    16,335 − max(0, ⌊(58,807−2t)/27⌋).

In particular, **7,629 through 7,641 require 14,723 cells**. The [earlier cycle formulas](https://github.com/Digital-ZEL/open-math-agents/tree/530b504f6f5a8dcd946f82620ad9a0071e58bc9d/research/sides-40-41) cover 9,532 onward. Indeed g = 16 gives the limit 9+18(3g(g−1)+g−1) = 13,239 on the cycle length, followed by the uniform tail at 29,391. The new certificates cover 2,175 starts from 7,357 to 9,531. The first uses a path of 14,698 occupied cells and four extra cells. The remaining starts use cycles.

### One cycle for each support

For s from 14,703 through 14,863 put c = 5N−9s and B = N−⌊3c/2⌋. For this support take t = B−e with 0 ≤ e ≤ 12 for even c or 0 ≤ e ≤ 13 for odd c. Also allow e = 13 at c = 14,688. The ranges are consecutive. Page two gives the lower bound at the extra start. Elsewhere one fewer cell would require 2t+3(c+9) ≤ 2N+1, which fails.

Each layout in `cycles99.json.xz` gives a cycle of length c and (N−2c)/3 anchors. Each cycle cell has one singleton line and shares its other two lines with its neighbors. Each anchor has one singleton and meets hidden values 1 and 2. Each hidden cell meets three anchors. Thus there are c+5(N−2c)/9 = s occupied cells.

### Labeling all starts with three permutations

Write e = 3k+r with 0 ≤ r ≤ 2. Put t+x at the cycle vertex labeled x, using a permutation of 0 through c−1. The program checks that the adjacent label sums, together with q omitted triples, are exactly

    [⌊c/2⌋+r−3q, ⌊c/2⌋+r+c).

For odd c the labels come from joining the earlier six- and nine-cycle formulas. For even c we store three permutations. The function `holes` specifies the omitted triples. Adding 2t puts the upper endpoint at t+N−3k. This leaves the omitted triples, a middle interval of length N−2c−3k−3q and the top 3k targets. All lengths are nonnegative multiples of three. An anchor assigned the first value of each triple supplies all three sums. Direct dense and sparse checks each cover 127,903,050 sums on 4,350 signed arrays, including the path and its reflection.

### Where the larger starts come from

For 9,532 through 29,390, `side99.py` calls the included `bands.py` and `even.py` from the earlier proof. At 29,391 the 16,335 positive entries in `tail99.json` take over. Add t−29,391 to the 9,801 entries marked with a unit slope. The verifier checks every intercept and one unit slope per line, as on side 47.

<!-- page -->
## Reproduction and proof scope

Use Python 3.9 or later and the standard library. Run from the extracted directory. The sparse audit streams the table. For a smaller memory footprint, run the dense checks with one worker.

```sh
sha256sum -c SHA256SUMS
python3 -B verify.py 47 1664 --summary
python3 -B verify.py 47 1664 --check Cube-47-1664.json
python3 -B verify.py 47 -8290 > reflected.json
python3 -B verify.py --jobs 4
python3 -B audit.py
python3 -B side99.py --jobs 4 --full
python3 -B side99.py 7641 --cells > example99.json
python3 -B check_lean.py
python3 -B shift.py 47 1691 3 12
```

For the expansion checks run `families.py --expand 3` and `shift.py --audit 3`, then repeat with 5. Put δ = 2N+1−2t−3(5N−9s) for a positive finite side-47 row. The ordinary expansion meets the counting bound precisely when Wδ < 27. The second term becomes Ws−⌊Wδ/27⌋ and the half-support term is smaller than Ws. The 183 seeds with δ = 0 work for every odd d ≥ 3. Another 184 have δ = 1 and 184 have δ = 2. The checks cover 551 ordinary expansions at factor three, 367 at factor five and 915 shifted examples at each factor.

### What Lean proves

The theorem `NumberCube.window47` proves the exact minimum for every a with 1,663 ≤ max(a,−6,626−a) ≤ 1,678. Its corollary `NumberCube.side47_start1664` gives 3,315. The three `Band99At` modules cover the individual starts 7,357, 7,358 and 7,641. The remaining results use the written arguments, finite certificates and earlier constructions.

The Python record checker regenerates the packed certificates and matches the sources, statements and replay receipts. To generate a candidate run `python3 encode.py 47 1664 Cube-47-1664.json`. For a fresh Lean run, work in a copy of `lean/` with Lean 4.33.1, Mathlib `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. Use Bash.

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor \
         IntervalSamples Band47At{1663..1678} Window47 \
         Band99At7357 Band99At7358 Band99At7641
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
```
