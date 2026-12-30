# Power-of-two cycles in mixtures of chorded heptagons and chordless nonagons

Digital-ZEL · 30 December 2026 · Computer-assisted special case of [Erdős #64](https://www.erdosproblems.com/64)

**Claim.** Let a nonempty finite simple cubic graph have a spanning collection of disjoint cycles of lengths seven and nine. Suppose every seven-cycle in this collection has exactly two chords and every nine-cycle in it is induced. Then there is a simple cycle of length a power of two at least four. There is no restriction on the number of links between two different cells.

This adds a mixed case to [the nonagon argument](https://github.com/Digital-ZEL/open-math-agents/pull/71). It uses the flexible-cell idea from @djinyus on the [problem board](https://lefttosolve.com/p/Erdos64.erdos_64). The separate [chorded nonagon result](https://github.com/Digital-ZEL/open-math-agents/pull/72) allows chords on nine-cycles when all cells have order nine. We do not combine both strengthenings here.

## Cells and costs

A cell is a cycle with its chords. The remaining links match the ports (vertices of internal degree two) between distinct cells. Write N for an induced nonagon. A flexible cell H has at least three ports. Between any two distinct ports it permits all costs E = {4,5,6,7}. At every entry at least one other port permits all costs G = {3,4,5,6,7}. A cost counts edges on a simple internal path plus one outgoing link. We prove the claim for arbitrary such H cells mixed with N cells, assuming the ports of each cell are distinct and each has exactly one link.

For a seven-cycle, a chord of cyclic distance three already gives a square. The two chords in a square-free graph therefore skip one vertex each. If the short arcs overlap in an edge there is a square. Otherwise the chords are equivalent by symmetry to 0–2 and 3–5, with ports 1,4,6. The pair 1,4 permits E and the two pairs involving 6 permit G. The script audit.py enumerates every placement and all relevant simple paths. A circuit of distinct cells with distinct ports at each turn allows independent costs, so each sum gives a simple cycle, including for two cells joined twice.

Suppose no dyadic cycle exists. If all cells are H, follow G turns until a cell repeats. There is at least one G and the closing cell offers E, giving the full interval [3g+4,7g+7] for g ≥ 1 and hence a power of two. So there is an N.

## Routes

Take simple routes of distinct cells starting at N with an arbitrary entry. At successive N cells alternate A (distance 2 or 3) and B (distance 1), starting with A. H cells do not advance this phase. Normally follow a G turn there. The following two **optional** exceptions permit a different exit of cost set E. All references to a fresh cell mean outside the route prefix through the current H.

* After B at Q, if the preceding N cell P linked directly to Q and a G exit now links to P at distance four from the port P used to reach Q, any other exit is permitted.
* After A at X, if a G exit leads to a fresh N cell Z and the two neighbors of its receiving port link to the two ports at distance four from the exit used at X, any other exit is permitted.

These exceptions apply only in an H immediately following the specified N. They are permissions determined by the prefix and the graph. The use of a different exit does not visit the cell indicated by the G exit. No two exceptional turns are consecutive.

Choose a route ending at N ready for A, with the largest possible number of completed AB pairs. There is always the zero-pair route. We analyze attempted continuations by another pair and any intervening H turns, stopping at the first repeated cell or the next fresh N ready for A. The latter would contradict maximality.

## Arithmetic for a return involving H

A return closes a circuit by replacing the earlier turn of the repeated cell by an arbitrary closing turn. The remaining n prescribed N turns alternate, beginning with either phase. Write a string of digits for alternative costs. A offers 38 or 47, B offers 29, a closing N offers one of 29,38,47,56, and a closing H offers E. Write e,g for the numbers of prescribed E,G turns. We have e ≤ n+1. For a circuit containing H, the only possibilities missing powers are as follows.

| Prescribed N turns | e | g | Closing cost |
|---|---:|---:|---|
| none | 1 | 0 | 56 |
| B | 0 | 1 | 56 |
| B | 1 | 0 | 56 |
| A of cost 47 | 2 | 0 | 56 |

Routes.lean checks n ≤ 5, g ≤ 5 by exact sums. The empty circuit is excluded. Here is the unbounded part. For a full integer interval write its slack as maximum minus twice minimum. Slack at least −1 guarantees a power of two. Adding alternatives whose successive gaps are at most the interval width plus one preserves fullness between extremes. Slack adds under taking extreme sums. The contributions of A,B,E,G and a closing turn are bounded below by −1,5,−1,1 and −4 respectively.

With at least two interval turns (including a closing H) their combined width is at least six and all other gaps are at most seven. With just one interval turn and n ≥ 6, add an A first. This gives width at least six with no holes if the interval is G or the A is 47. The one remaining case has only A turns of type 38 and a single E. One E,38,29 contains [14,19]. Each of the remaining complete pairs increases slack by seven and keeps an interval. With at least two remaining pairs, even allowing −1 for an unpaired turn and −4 for closing, slack is at least −9+14−1−4 = 0. If E itself closes, the subtraction of four is unnecessary.

In the full-interval cases put h = floor(n/2). Slack is at least 4h − (n mod 2) − (n+1) + g − 4. This is at least −1 when h ≥ 3 or when g ≥ 6. This proves the table.

## Rerouting the exceptions

For a given A exit at the terminal X, follow G through fresh H cells until an N is reached or a cell repeats. A G-only approach to the B cell cannot itself return through H by the table (the return would contain A or close at H). A direct link to an old N without H simply blocks this A exit.

If we reach a fresh B cell Q, try each adjacent exit and then follow G through fresh H cells. Any repeat involving H must be the B-only row with one G. In particular it closes at X. There are two orders.

1. **X–Q–H–X.** Use the first permission at H. The alternative cannot return to X. Both return ports there would have distance four from the same port, hence would be adjacent, and E plus 29 gives eight. It cannot return to Q either. That would require distance four on Q from its H link by the first row. In the triangle of cells using the original G link to X, the new H link to Q and the X–Q link, costs include E,56 and either 47 or 56, giving 16. Any later return through further G cells is excluded by the table. The alternative thus extends the route.
2. **X–H–Q–X.** Both B exits must return directly to X. A further G would give two G turns, and a fresh endpoint would extend. Their two ports on X are exactly the pair at distance four from the A exit. Use the second permission at H, with Z = Q. A direct return to X would require one of the occupied ports. A link to Q would have to land at distance four from its original H link, since E with any of the other bare turns hits a power. Now use the new H–Q link, one of the Q–X links and X–H. The costs again include E,56 and either 47 or 56. So Q is impossible. If the new exit reaches a different fresh B cell, its only possible obstruction is again two direct links to the same occupied pair on X, impossible. Further G turns preclude that obstruction.

In either retry there is one additional possibility from the last table row. It can only occur while leaving H immediately after A by the second permission. In cyclic order it is P–H1–X–H2–P, with A at X of distance three and closing distance four at P. The second permission at H2 supplies a fresh Z outside that circuit. Replace X–H2 by X–Z–H2, using one of the two links to Z and the unused G link in reverse. At X the new distance is one or two because the former distance was three and the replacement port is four away. At Z the distance is one. The two H cells offer E, and P offers 56. Both 29+29+E+E+56 and 38+29+E+E+56 contain 16 or 32 (here plus denotes set addition). This rules out the last row. If an attempted return closes at H, the table has no such exception.

## Reduction to the nonagon check

Thus every A exit is blocked directly by the N suffix or enters a fresh N whose two B exits are both blocked directly by that suffix. A return crossing an earlier H would contain A, and the last row would require an exceptional H immediately after that A, absent on a direct attempt. In particular the suffix can be cut at the most recent H, leaving its first entry unconstrained.

This is exactly the impossible ending in the bundled [nonagon proof](suffix/README.md). The check there allows both parities of suffix length, forgets the oldest entry and permits different A exits to visit the same fresh N. It uses only the links actually tested and the N suffix. The presence of other cells beyond the cut does not affect the contradiction.

## Reproduction and scope

Run with Lean 4.33.1, Python 3 and a C++17 compiler.

```sh
lean Routes.lean
python3 audit.py
cd suffix
lean Tail.lean
g++ -std=c++17 -O3 check.cpp -o /tmp/mixed-suffix
/tmp/mixed-suffix > /tmp/mixed-counts
diff -u expected.txt /tmp/mixed-counts
```

The Python checks include a 30-vertex cubic example with one N and three chorded heptagons. Its order excludes a partition into nonagons. The two Lean certificates concern cost arithmetic only. The structural arguments and finite graph search are outside Lean. The general conjecture remains open.
