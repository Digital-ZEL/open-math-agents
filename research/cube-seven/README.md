# Within one cell at offset 54

For every integer k≥5 let q=k². On a cube of side 2k with distinct axis sums 3q−54 through 15q−55, **the minimum number of nonzero integer entries belongs to {6q,6q+1}**. In particular at side 52 and start 1974 it is 4056 or 4057. The construction uses 4057 cells and gives all 8112 sums from 1974 to 10085. The previous generic upper bound in the local cube workflow was 4507. The question of attaining 4056 remains open here.

## Construction

A cycle with vertex labels v contributes six labels v and six labels U+v+w for adjacent v,w. Adding U to the labels gives line sums of a 2 by 2 by 2 cube. Put U+v at the six sites 100,110,010,011,001,101 in cyclic order. The other two sites are zero. Each occupied site is alone on one line, and the other six lines read neighbor pairs.

For the first twelve labels use the side-two example in [Peter Dukes's question](https://mathoverflow.net/questions/162476) with values in binary coordinate order

    0, 4, 0, 6, 1, 4, 2, 5.

Add A to every site of odd coordinate sum. Each line meets exactly one such site. The sums are now A through A+11, with at most seven occupied sites because 000 stays zero.

Use j of these blocks with starts T,T+12,…,T+12(j−1), followed by a cycle cover of length q−j at U=T+12j. Place one block in each position (a,b,a+b mod k) on a k by k by k grid of blocks. Every full line passes through exactly one selected block. This gives support at most 6q+j. The lower bound 6q follows from distinctness. Of 12q lines at most one is empty and at most one singleton line can use each occupied cell. For support s the incidence count gives 3s≥2(12q−1)−s, hence s≥6q.

At T=3q−54 take j=1. The remaining start U is 3(q−1)−39. The existing offset-39 template applies since q−1≥19. Seven.lean contains the general prefix lemma, the existing High39.lean seed argument and the theorem NumberCube.Half.Seven.offset54. The corollary side52 specializes it. The Lean proof adapts the earlier HalfCube.lean assembly and imports HalfFifteen. The private seed proof is reproduced locally for replay.

## Further starts

For k≥6 and 1≤T≤3q write d=3q−T and j=max(0,ceil((d−53)/15)). The remaining offset d−15j belongs to 0 through 53, and to 39 through 53 when j>0. Since j≤q/5, q−j≥25. Use the 54 existing templates in the [cube-helix catalog](../cube-helix/README.md) copied into templates.json. Their exact coverage can be checked by [stride differences](../cube-descent/README.md). This gives a gap of at most one cell for d from 54 through 68. Negating the cube changes the start to 1−12q−T. These extensions use the catalog and written argument. The named Lean theorem covers offset 54.

## Reproduce

Run Python 3.10 or newer with assertions enabled.

    python3 test_seven.py
    python3 seven.py 52 1974 > cube.json
    python3 "$H/scripts/harness.py" workflow cube-support --input cube.json

H points to an installed Math Harness. The generator and test script also work independently. Output is sparse JSON with zero-based coordinates. The generator requires an even side at least 12 and a reflected start from 1 through 3q. It constructs a witness even if a better solution is known.

For the reviewed Lean replay use Lean 4.33.1 with the project's trusted HalfFifteen imports on LEAN_PATH and run the following in this directory.

    python3 "$H/scripts/harness.py" lean-replay --reviewed Seven.json

The receipt is relative to installed dependencies. The upper bound leaves both possible minima under consideration. This result concerns prescribed signed intervals and makes no claim to solve the original MathOverflow question.
