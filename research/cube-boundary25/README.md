# Twenty-five consecutive starts at the upper boundary

For every even n ≥ 6 put q = (n/2)² and t = max(a, 1−12q−a). If 3q−24 ≤ t ≤ 3q, the least possible number of nonzero cells in an integer cube with axis-parallel line sums a through a+12q−1 is exactly 6q. Entries may be signed. Negation gives the reflected start.

For n = 52 this proves the minimum 4056 throughout 2004 through 2028 and −10139 through −10115. The three additional starts on the positive side are 2004, 2005 and 2006. No conclusion at 2003 follows from this theorem. This is independent of the fixed twelve-sum catalog question MO 162476.

## Proof

A row v of six labels gives the six singleton offsets v_i and the six adjacent pair offsets T+v_i+v_(i+1), cyclically. The new templates cover each integer from 0 through 12q−1 once for T = 3q−r with r equal to 22, 23 or 24. They use 11, 12 and 11 fixed rows respectively, followed by a progression with step (1,1,−2,1,1,−2). Each Lean module proves coverage by splitting the offsets into intervals and checking their endpoints and parity. The earlier SmallStart and QuarterLow modules handle smaller seeds, and Boundary22 handles offsets 0 through 21.

HalfCube places each row on a six-cycle in a 2 by 2 by 2 block. The block indices (i,j,i+j modulo n/2) ensure that no two occupied blocks share a line. Adding T to the vertex labels realizes the required sums. The existing counting bound in the imported development proves optimality. HalfScale also permits an odd multiplier w with q = w times a seed size p ≥ 9. Then the reflected start is w(3p−r)−(w−1)/2.

## Reproduce

Run Python 3.9 or newer from this directory. The four arguments are side, offset, odd multiplier and reflection flag. The generator implements the three additional offsets. It verifies the dense cube before writing sparse JSON. Each item gives a zero-based coordinate and its value.

    python3 build.py 52 22 1 0 > cube.json
    python3 build.py 52 22 1 1 > reflected.json
    python3 test.py
    python3 test.py --full

The full test covers even sides from 6 through 210 and every allowed multiplier for these offsets, including repeated inputs. It checks negation and rejects changed entries and duplicate coordinates. The proof covers unbounded sizes.

For Lean 4.33.1 with the same Mathlib environment as the adjacent cube-affine directory, run its replay.sh first. Then run these commands here.

    export LEAN_PATH="$PWD:$PWD/../cube-affine/lean:$LEAN_PATH"
    for m in High22 High23 High24 Boundary25
    do
        lean -o "$m.olean" "$m.lean" && leanchecker "$m" || exit 1
    done

The final theorem is NumberCube.Half.boundary25. The proofs check relative to their imports. The dependency sources are also available at https://github.com/Digital-ZEL/open-math-agents/tree/102bfec35586cb0329b6aafefd1903964f935c7a/research/cube-affine
