# Number cubes, square orbits and three further Lean results

**27 December 2026** · [PR 387635](https://github.com/lefttosolve2/open-math-agents/pull/387635) · [Verification guide](REPRODUCE.md) · [Density argument](square/DENSITY.md)

The two files submitted to Open Math Agents give an induction for [OEIS A326823](https://oeis.org/A326823) and prove its first hypothesis. **The second hypothesis remains open.** This supplement includes a further reduction of the second hypothesis, reproducible finite computations, the number-cube results and three additional formal developments. There is no claim of priority.

Open **Explorer.html** locally to inspect any line of the optimal cubes or follow a square trajectory. **Report.html** is a four-page print layout. No remote scripts, libraries or fonts are required. Run `bash replay.sh --examples` for the short checks. The [verification guide](REPRODUCE.md) describes the kernel replay, independent re-count and optional full scan.

## Number cubes

The problem in [MathOverflow 162476](https://mathoverflow.net/questions/162476/) asks for cubes whose axis-parallel line sums are consecutive. There are $3n^2$ lines. General existence was already established by [Dukes and Niezen](https://arxiv.org/abs/2106.12306). Here we provide a cyclic construction and study the minimum support, which counts nonzero cells.

| Order | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Minimum support | 6 | 14 | 24 | 37 | 54 | 73 | 96 | 121 | 150 | 181 | 216 |

These minima apply even if competitors may use **negative entries and any distinct sums**. The displayed minima are attained with nonnegative entries and the consecutive sums $0,\dots,3n^2-1$. The proof [Signed.lean](cube/Signed.lean) combines explicit witnesses with the more general lower bound in [Distinct.lean](cube/Distinct.lean).

* Every line except possibly one contains a nonzero entry. A cell can be the only nonzero entry on at most one line. Counting two units for a singleton and one per occupied position otherwise gives $6n^2\le4s+2$ for support $s$. At order three a layer argument rules out 13. The lower bound uses just distinct sums, even over an additive commutative monoid with decidable equality.
* [Twelve.lean](cube/Twelve.lean) verifies the minima with consecutive sums for orders 2 through 12. [Masks.lean](cube/Masks.lean) checks the three-by-three layer patterns. [Three.lean](cube/Three.lean) and its signed extension use those patterns to rule out the exceptional smaller support. All finite witnesses are explicit data, independently checked in Lean. Run `python3 cube/verify.py` to reconstruct the cubes.
* [Rigid.lean](cube/Rigid.lean) treats exact equality $4s+2=6n^2$. Every occupied position must be alone on one of its lines. No two occupied cells can share a value, and if all sums are nonnegative then every entry is nonnegative. The equality hypothesis matters. The minimum witness of order 3 has repeated nonzero values and strict inequality.
* [Even.lean](cube/Even.lean) gives support $6m^2$ for every order $2m$ if sums need only be distinct. In a two-by-two-by-two tile, remove opposite corners and assign the six other positions the values 1, 2, 4, 8, 16 and 32. The twelve positive line sums are all distinct and less than 64. Put tiles at block coordinates $(i,j,i+j\bmod m)$, scaling each by $64^{mi+j}$. Each line encounters one tile and the scales separate tiles. The sums need not be consecutive.
* [Cube.lean](cube/Cube.lean) constructs consecutive sums at every order $n\ge2$. For $n\ge3$ work modulo $n$. Put $3(nx+y)$ at $(x,y,x+y)$ with zero-based representatives. For each progression $(a,b,c)$ add a unit at every $(y+b,y,2y+c)$. At any symbol $x-y$ the counts of appearances in the three roles give the offsets 0, 1 and 2 in some order. The three lines through each base position therefore cover its own consecutive triple. [Tiles.lean](cube/Tiles.lean) supplies the progressions. Order 2 also uses Peter Dukes’s example.
* For $n\ge6$, [Sparse.lean](cube/Sparse.lean) gives $s\le2n^2-n\lfloor n/3\rfloor-1$. Determining all minima for consecutive sums beyond the tabulated range remains outside these results.

## The next-square iteration

At an even value halve it. At an odd value add the smallest square strictly above it. The stopping targets are 1 and 11. [Square.lean](square/Square.lean) proves that for odd $x$ with even $q=\lfloor\sqrt{x}\rfloor$, writing $(q+1)^2-x=2^v u$ with $u$ odd, the first drop occurs at step $2v+1$ and gives $((q+1)^2-u)/2$.

[Stronger.lean](square/Stronger.lean) processes integer square roots in increasing order and starts within a band in decreasing order. It suffices to reach a positive value below $q^2$ or a value strictly between $x$ and $(q+2)^2$. The residual H2 inputs have $q\ge5$, odd $x$, two successive odd integer roots and no smaller positive one-step predecessor.

[Runs.lean](square/Runs.lean) proves that the initial sequence of odd-root additions terminates. Across three successive eligible values, the next-square gaps satisfy $2g_i=g_{i+1}+g_{i+2}$. The quantity $2g_i+g_{i+1}$ stays fixed while the positive absolute difference of successive gaps doubles.

[Landing.lean](square/Landing.lean) takes the first even-root position $z=f^k(x)$, lets $S$ be its upper root and writes $S^2-z=2^v u$ with $u$ odd. If $2^k$ divides $S^2-u$, the iterate at step $2k+2v$ lies strictly between $x$ and $(q+2)^2$. This leaves just the interrupted returns. For example 95 lands at 102 in eight steps. For 313 the divisibility fails and the first balanced return at step 18 reaches 363, overshooting 361. The first escape is at step 33 with value 211.

### Checked finite range

Two scans agreed through **500,000,000,000**. Every positive start through this endpoint reaches 1 or 11 by finite descent. The rows cover 249,999,999,998 odd nonterminal starts and 2,663,796,989,052 elementary steps in each implementation. The longest initial segment to a smaller value or 11 had 393 steps, from 384,468,589,745. The largest intermediate value in these segments was 1,010,751,904,067,488,343,984, from 470,663,494,623. See the [full-range summary](square/ledger/summary.json).

All 42,298,381,334 H2 starts in the same interval escaped. The [H2 scan](square/ledger/h2.json) found 1,878,650,531 first escapes below the band and 40,419,730,803 into the higher interval. The longest took 393 steps from 384,468,589,745 to 192,241,430,409. The extra divisibility condition covers 11,048,566,914 inputs. The remaining 31,249,814,420 had interrupted returns. A separate direct scan agreed with the interval calculation [at every initial run length](square/split.json). These finite computations leave the universal escape condition open.

The [density note](square/DENSITY.md) derives natural density $1/16$ for interrupted H2 inputs. The counting-to-area passage is a written argument. [TailMass.lean](square/TailMass.lean) verifies the final series and its normalization. None of these proportions describe the fate of an orbit after multiple returns.

The [problem discussion](https://lefttosolve.com/p/oeis-a326823) includes earlier gap, peak and displacement work by PianothShaveck, wzwzwz9394 and MacChan1203, and an obstruction by ilpoli. See also [PR 279899](https://github.com/lefttosolve2/open-math-agents/pull/279899). The sequence was proposed by Sudharsan Rajendiran.

## Earlier formal developments

See the [proof guide and source notes](earlier/README.md).

* [Bruce Levin’s inequality](earlier/lean/Levin.lean) holds for every $n\ge7$ with equality exactly at 7. The inequality fails at 6.
* [Fibonacci windows](earlier/lean/FourTerms.lean) characterize the recurrence for nondecreasing block generators. The [permutation formulation](earlier/lean/Permutation.lean) keeps repeated values in distinct positions and proves unboundedness.
* [Odd Collatz chains](earlier/lean/OddChain.lean) give an exact start test for a prescribed finite first-arrival list. The theorem does not imply convergence for every starting integer.

## Submission scope

The [submitted reduction](catalog/reductions/oeis-a326823.R2.lean) and [H1 proof](catalog/proofs/oeis-a326823.R2.H1.lean) appear together in [PR 387635](https://github.com/lefttosolve2/open-math-agents/pull/387635). Hosted status belongs to that PR. The other files here are research material and local evidence. The cube and Levin catalog statements were under [scope review](https://lefttosolve.com/focus/notes). The odd-chain and Fibonacci targets had overlapping work, including [PR 331001](https://github.com/lefttosolve2/open-math-agents/pull/331001) for the proposed stronger Fibonacci statement. The earlier local bundle is preserved as an earlier snapshot. No competing catalog claims are made here.
