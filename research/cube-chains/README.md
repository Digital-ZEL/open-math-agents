# Joining consecutive intervals in signed cubes

For even side n = 2k, put Q = k². A signed integer cube has 12Q axis-parallel lines. Prescribe the distinct sums a through a+12Q−1. Write T = max(a,1−12Q−a), since negating every cell swaps those two starts.

## Boundary result

For every k ≥ 3 and 3Q−25 ≤ T ≤ 3Q, exactly 6Q nonzero cells are necessary and sufficient. Boundary26.lean proves this statement in NumberCube.Half.boundary26. High25.lean supplies the added case using twelve fixed six-cycles and a varying family of length Q−12. SmallStart, SevenStart and QuarterLow handle small seeds. The scaled version allows Q = q w for odd w and q ≥ 9, with T = w(3q−r)−(w−1)/2 for 0 ≤ r ≤ 25.

## Joining rule

Let D(q) be the positive starts from the templates in templates.json on q cycles. These templates have starts at most 3q. Let C(q) allow any nonempty sequence of those templates whose actual sum intervals abut. To append a final piece, try each prefix length u ≥ 1. A start t works exactly when t belongs to C(u) and t+12u belongs to D(q−u). Include D(q) itself. Since 1+12u ≤ 3(q−u), the search stops at floor((q−1)/5). This recurrence is exhaustive within this family. Other constructions may exist.

For example, Q = 676 and t = 13 use 26 cycles starting at 13 followed by 650 cycles starting at 325. The first interval is 13–324, the second 325–8124. Shift every vertex offset of the second piece by 312. A singleton shifts by 312 and a pair acquires 624, accounting for both the change of origin and the change in the template start. The result has 4056 occupied cells.

Joined.lean proves the joining rule, search bound and optimality given a Chain of valid covers. Its two-piece argument adapts the earlier EvenMiddle.joinCovers proof. Odd multiplication applies after joining. The Python program uses bit sets, with bit t indicating a covered start. The independent C++ program checks the actual sums for each enumerated case. Lean does not verify the JSON, software or enumeration totals.

## Reproduce

From this directory with Python 3.9+ and C++17, run

    python3 chains.py 52 2003 > cube.json
    python3 chains.py 52 13 > joined.json
    python3 export.py > rows.txt
    c++ -std=c++17 -O3 check.cpp -o check
    ./check < rows.txt

Use assertions enabled and only the bundled inputs. The generator accepts covered starts on even sides 6 through 210 and verifies the cube before returning a list of zero-based coordinates paired with integer values. The export regenerates starts.json, listing only positive starts. The checker includes both signs. Expect 139674 distinct signed inputs and 9054078120 line sums. For side 52 there are 321 positive starts in this family. This count overlaps earlier constructions.

For Lean 4.33.1 use the Mathlib environment and dependencies from [cube-affine](https://github.com/Digital-ZEL/open-math-agents/tree/a309e1d921d4f16e642dbf4cafea54c576eb9025/research/cube-affine) and [cube-boundary25](https://github.com/Digital-ZEL/open-math-agents/tree/a309e1d921d4f16e642dbf4cafea54c576eb9025/research/cube-boundary25). Build those first. With both directories on LEAN_PATH, run

    export LEAN_PATH="$PWD:$PWD/../cube-affine/lean:$PWD/../cube-boundary25:$LEAN_PATH"
    for m in High25 Joined Boundary26
    do
        lean -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done

These results concern prescribed intervals. They do not resolve the separate fixed twelve-sum catalog question.
