# Exact support at offset 54

At side 52 the least number of nonzero integer entries needed for the 8,112 axis sums to be precisely 1,974 through 10,085 is **4,056**. The previous seven-cell construction used 4,057.

More generally let k≥5 and q=k². At side 2k and start T=3q−54 the minimum is 6q. Negating all entries gives the same result at start 1−12q−T. This solves the prescribed-offset subproblem. It makes no priority claim about the original MathOverflow question or about other prescribed starts.

## Why the bound is attained

There are 12q lines. If the support has size s, at most s lines have one occupied cell, since two singleton lines through the same cell would have the same sum. At most one line has sum zero. Counting incidences gives 3s≥2(12q−1)−s, hence s≥6q by integrality.

Set m=q−25, so T=3m+21. Take the 25 fixed rows in the High54 entry of templates.json, reading each pair [a,b] as am+b. Add m moving rows indexed by 0≤i<m with vertices

    (47+i, 5m+155+i, 4m+111−2i, m+76+i, 4m+125+i, 4m+106−2i).

Each row contributes its six vertices v and six marks T+v+w for cyclic neighbors v,w. Together they cover the integers from 0 to 12q−1. The Lean proof checks this for every m, including m=0, by splitting the interval into bands and inverting the arithmetic progressions. The symbolic difference check in verify_rows.py gives a short independent verification. It takes the difference in multiplicity between x and x−2. Each progression of step two leaves only its first and past-the-end marks. A progression of step one leaves two marks at each end. The resulting signed coefficients cancel identically as pairs (coefficient of m, constant). Equality of the differences implies equality of the finite multiplicities.

For each row put T+v in the six positions 100,110,010,011,001,101 of a 2 by 2 by 2 block, with zeros elsewhere. The line sums are T plus its marks. Place one block at each (a,b,a+b mod k) on a k by k by k grid of blocks. Every line passes through just one selected block. This gives the required support.

## Formal result and checks

High54.lean proves NumberCube.Half.exactSide52 and NumberCube.Half.exact54. The reviewed theorem NumberCube.Half.scaled_High54 also gives the minimum at reflected start w(3r−54)−(w−1)/2 when k²=wr, w is odd and positive and r≥25. It uses the project’s existing HalfFifteen imports. High54.receipt.json records Lean 4.33.1 and the replay relative to the trusted local dependencies. The source and manifest are included.

With Python 3.10 or newer and assertions enabled run

    python3 verify_rows.py
    python3 test_woven.py
    python3 woven.py 52 1974 > optimal.json
    python3 "$H/scripts/harness.py" workflow cube-support --input optimal.json

For a formal replay with the project dependencies on LEAN_PATH and Math Harness at H, run

    python3 "$H/scripts/harness.py" lean-replay --reviewed High54.json

The generator extends cube-seven with the new seed and its odd dilations. It accepts even sides from 12 and reflected starts from 1 through 3q, plus side 10 for offsets 0 through 54. It uses j=max(0,ceil((3q−T−54)/15)) seven-cell blocks when no exact seed is selected. In that case the resulting 6q+j is an upper bound only. The original 54 seeds come from cube-helix. The sparse JSON uses zero-based coordinates.
