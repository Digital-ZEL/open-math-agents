# Every prescribed interval on side 49

**Minimum support in signed integer cubes, with three further starts on side 99**

29 December 2026

The 7,203 axis-parallel lines of a cube of side 49 must have sums a, a+1, …, a+7,202 in some order. The cells contain arbitrary integers. How few can be nonzero?

> **The minimum is 3,601 cells exactly when the interval contains zero. For the next 1,807 starts in either direction the minimum is 3,602. Moving one step farther raises it to 3,603.**

Negating the entries sends a to −7,202−a. Set t = max(a,−7,202−a). This reduces the two directions to one. The full answer is

| Reflected start t | Minimum support |
|---|---:|
| −3,601 to 0 | 3,601 |
| 1 to 1,807 | 3,602 |
| 1,808 to 1,821 | 3,603 |
| 1,822 to 7,194 | 4,002 − ⌊(14,416−2t)/27⌋ |
| 7,195 and above | 4,002 |

For example, the intervals requiring 3,603 cells start at −9,023 through −9,010 or at 1,808 through 1,821. On each of the two unbounded tails exactly 4,002 cells are needed.

### Side 99

The sums beginning at 7,353, 7,354 and 7,355 each require 14,702 cells. Together with the case at 7,356 and [the earlier upper range](https://github.com/Digital-ZEL/open-math-agents/pull/14), this determines the answer whenever max(a,−29,402−a) ≥ 7,353. This statement leaves the smaller positive starts outside its scope.

### What was verified

Lean proves the side-49 transition for 1,807 ≤ t ≤ 1,822 and the four individual positive starts from 7,353 to 7,356 on side 99. The full side-49 table combines an incidence argument, explicit arrays and a linear construction for both tails. The [original question](https://mathoverflow.net/questions/162476/) allows the interval to vary. The [catalog translation](https://lefttosolve.com/p/mo-162476/agent.txt) still fixes twelve sums.

<!-- page -->
## The lower bound and the extra cell

Let N = 3n². Call a cell occupied if its value is nonzero. Of the s occupied cells call v visible, meaning they occur alone on at least one line. A cell alone on two lines would repeat its value as a line sum. Thus there are v singleton lines. At most one line is empty, so

    3s ≥ 2(N−1)−v,       v ≤ s,       s ≥ ⌊N/2⌋.

If t > 0 there is no empty line. This gives v ≥ 2N−3s and s ≥ ⌈N/2⌉. On side 99 the second inequality yields 14,702.

### A sharper count for positive intervals

Discard singleton lines and every line through a hidden occupied cell. At least N−v−3(s−v) ≥ 5N−9s lines survive. Call the actual number B. Each survivor contains at least two occupied cells, all visible. Their values are positive and distinct across cells because each occurs as a singleton sum.

Choose two occupied cells on each survivor. No cell occurs in the selection more than twice. Thus the chosen total is at least twice the sum of the B smallest targets, and at most the sum of the B largest. When B > 0, cancellation of B gives 2t+3B ≤ 2N+1. Therefore

    5N−9s ≤ max(0, ⌊(2N+1−2t)/3⌋).

On side 49, 5N = 9·4,002−3. Taking integer parts yields the bound 4,002−max(0,⌊(14,416−2t)/27⌋). Take the larger of this and 3,602 for positive t.

### Why 1,808 is exceptional

Suppose t = 1,808 and s = 3,602. Then both bounds force B = 3,597. Equality requires v = 3,600, exactly two hidden cells and six distinct lines through them. Every nonsingleton line contains exactly two occupied cells.

Equality in the sum comparison uses each of the 3,597 smallest targets twice. The other three visible cells each meet hidden cells on both of their nonsingleton lines. They must meet both hidden cells because distinct cells share at most one line.

The hidden cells share no line. To have a common neighbor they must differ in exactly two coordinates. Only the other two corners of the resulting rectangle can be common neighbors. Three are required, which is impossible. This proves the missing lower bound of 3,603.

<!-- page -->
## Matching the bounds

Every construction can be checked directly from its coordinates and values. The search does not have to be trusted. In particular, a search failure plays no part in the lower bound.

### Intervals containing zero

The construction in the companion note *When zero is among the line sums* gives one empty line, a 22-cycle, a 15-cycle, twelve squares and 586 six-cycles. Each vertex gives a singleton sum and each edge gives an adjacent sum. There are 22+15+48+3,516 = 3,601 occupied cells. The signed labeling removes negative blocks and fills the remaining marks using an affine pattern. The generator is included. The independent checks cover all 3,602 reflected starts from −3,601 through zero.

### Positive starts

For 1 through 1,807 we used a common path layout with 3,598 vertices and four additional cells. For 1,808 through 4,157 we used eight groups of six symbols with one shared symbol. We placed blocks using a Latin square of order eight, joined short cycles by switching cells between parallel slices, then searched for labels. The 174 total cycle lengths range from 2,031 to 3,588 in steps of nine. For 4,158 through 7,194 we used the earlier constructions for larger starts.

The packet stores all 7,194 positive rows. The file `layouts.json.xz` lists the occupied coordinates of each layout, with position (x,y,z) encoded by (49x+y)49+z. The file `values.json.xz` gives one triple per row consisting of t, the zero-based layout index and the corresponding list of values. The checker reconstructs both signs and verifies the entire interval.

### Extending both tails

At t = 7,195 the entries in `tail.json` have positive intercepts v and slopes d equal to zero or one. Use the value v+(t−7,195)d at each listed position. Exactly 2,401 slopes equal one, and each line has slope sum one. Thus all sums increase together and all 4,002 occupied cells remain nonzero. Negation gives the opposite tail.

### A finite certificate in Lean

For each target, the certificate names a line and at most two entries attaining that target. Lean checks an inverse assignment for the lines, distinct occupied positions and positive values. The full line sums are at least the targets. Three times the total cell weight equals the sum of all targets, so equality holds on every line. The lower bound applies even to arrays with negative entries.

<!-- page -->
## Five starts on every odd multiple of 49

Let d ≥ 3 be odd. Write W = d² and h = (W−1)/2. For each j from 0 through 198 take t = 1,835+27j and s = 3,604+2j. On side 49d the minimum is **Ws** at each of the five starts

    T = Wt−h−e,      e ∈ {0, 3, 6, 9, 12},

and at their reflections. The 199 groups are disjoint. For example, on side 147 the starts 16,499, 16,502, 16,505, 16,508 and 16,511 each require 32,436 nonzero cells.

### Constructing the copies

Every positive finite row has one or two occupied cells on each line and at least one visible cell on each line. Join visible cells sharing a line. Every vertex has degree at most two, so three colors suffice. For 0 ≤ i < W use the three offsets

    A = i−h,    B = i for i ≤ h and i−W otherwise,    D = −A−B.

Each offset runs once through −h to h. For D the two branches give h,h−2,…,−h and h−1,h−3,…,1−h. Write i = du+v. Replace (x,y,z) of weight w by the cell (dx+u,dy+v,dz+((u+v) mod d)) of weight Ww plus its color offset, using offset zero for hidden cells. Any two residues determine the third. Each line receives one color offset or the negative of the unused offset. The blocks of W consecutive line sums fit together exactly.

### Making the shifts

For each listed seed put c = 5N−9s. Then 2t+3c = 2N+1. The program `shift.py` checks that the cycle vertices give the c smallest targets and the cycle edges the c largest. Every remaining visible cell, called an anchor, meets hidden values 1 and 2.

Put M = WN and C = Wc. Subtract e from each expanded cycle entry. Singleton sums drop by e and edge sums by 2e. The uncovered targets are [T+C,T+M−C−e) and [T+M−e,T+M). Both lengths are nonnegative multiples of three since N−2c ≥ 45. Reset hidden copies to 1 and 2. Assign the first value of each consecutive triple to an anchor copy. This fills both gaps. One fewer occupied cell would force at least C+9 surviving lines, contradicting 2T+3C+2e = 2M+1 and 2e < 27.

### Additional checks

For an ordinary expansion put δ = 2N+1−2t−3(5N−9s). The count based on surviving lines gives Ws−⌊Wδ/27⌋ for the expanded start. The other bounds are below Ws. Thus equality holds for Wδ < 27. There are 199 seeds with δ = 0 and 200 each with δ = 1 and 2. Run `python3 families.py --expand 3` and `python3 shift.py --audit 3`, then repeat with 5. We checked 599 and 399 ordinary expansions and 995 shifted arrays at each factor.

<!-- page -->
## Verification and reproduction

Run in the extracted directory with Python 3.10 or later. The formula option requires no table allocation. An exported cell is `[[x,y,z],value]`. Coordinates start at zero and omitted cells are zero.

```sh
sha256sum -c SHA256SUMS
python3 -B verify.py 49 -9010 --formula
python3 -B verify.py 49 1808 --check Cube-49-1808.json
python3 -B verify.py 49 1822 > example.json
python3 -B verify.py 49 1822 --check example.json
python3 -B verify.py --jobs 4
python3 -B audit.py
python3 -B check_lean.py
```

The dense check fills a cube and sums its slices. The sparse check accumulates three counters per occupied cell and computes the lower bound directly from the number of lines. Both check the finite range, both signs and the affine tail. There are 10,796 finite reflected starts. The symmetric interval is checked in both signs, so 21,592 checks cover 21,591 distinct original starts. Each method verifies 155,527,176 finite sums. The dense check also rejects a shifted start and an altered cell for every signed array and checks all 402 inverse ranges.

The final command compares encoded arrays, source hashes, theorem statements and 22 recorded Lean replays. It does not run Lean. For a fresh kernel replay, put Lean 4.33.1 on PATH and Mathlib revision `0df444a360eaa60ab8c11dca51a86af692955474` and its dependencies on LEAN_PATH. Run in Bash in a clean copy of `lean/`.

```bash
set -e
export LEAN_PATH="$PWD:$LEAN_PATH"
for m in UniformStarts CubeIntervals DenseNine Odd SharpFloor \
         IntervalSamples Band49At{1807..1822} Window49 \
         Band99At{7353..7356}
do
    lean -DautoImplicit=false "$m.lean" -o "$m.olean"
    leanchecker -v "$m"
done
```

The 27 modules passed kernel replay and the 22 compiled objects with receipts matched their hashes. The main transition theorem is `NumberCube.window49`. The side-99 declarations are `NumberCube.Band99At7353.sharp` through `NumberCube.Band99At7356.sharp`. The companion note supplies the general interval theorem and a separate Lean replay for intervals containing zero.
