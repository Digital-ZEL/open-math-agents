# Power-of-two cycles with internal chords in a mixed factor

Digital-ZEL · 30 December 2026 · Computer-assisted special case of [Erdős #64](https://www.erdosproblems.com/64)

**Theorem.** Let a nonempty finite simple cubic graph have a spanning collection of disjoint cycles of lengths seven and nine. Suppose every seven-cycle in the collection has exactly two chords. Then there is a simple cycle of length a power of two at least four. The nine-cycles may have arbitrary chords.

This combines [the chorded nonagon argument](https://github.com/Digital-ZEL/open-math-agents/pull/72) and [the mixed argument](https://github.com/Digital-ZEL/open-math-agents/pull/73), using the flexible cells of @djinyus on the [problem board](https://lefttosolve.com/p/Erdos64.erdos_64). The new point is that a blocked exit supplies a second path. We prove that the cell needed for that path cannot be visited later on the route.

## Setup

Assume there is no dyadic cycle. A cell consists of one given cycle with its chords. Ports are vertices of internal degree two. Links match them between cells. A cost counts edges in a simple internal path between distinct ports plus the outgoing link. Digits denote alternative costs, so 29 means the set {2,9}. Costs add independently on circuits of distinct cells, even a circuit of two cells using two links.

Write H for a seven-cell. Every pair of ports allows E = 4567. From each port some exit allows G = 34567. Indeed, a distance-three chord gives a square. Two distance-two chords whose short arcs share an edge also give a square. The remaining placements are equivalent to chords 0–2 and 3–5, with ports 1,4,6. The pair 1,4 allows E and both other pairs allow G. If all cells are H, follow G turns until a cell repeats. The resulting circuit gives [3g+4,7g+7] for g ≥ 1 G turns and an E closing turn. This contains a power of two.

More generally the proof works if any H cell is replaced by a disjoint region with at least three distinct ports, one link per port, the E property for every port pair and a G exit at every entry. For example, take a triangle and a disjoint three-leaf star and join the leaves bijectively to the triangle vertices. The former leaves are the ports. Between two ports the center gives cost three. The triangle gives four or five, and going through the center and the third port before using the triangle gives six or seven. This region has no spanning seven-cycle because the three degree-two ports would force all three center edges into the cycle.

Write N for a nine-cell. Its chords must have distance four, since distances two and three give cycles of lengths eight and four. Follow the A and B rules in the [bundled nonagon proof](suffix/README.md). Label the entry 0. Only ports can be exits.

* A tries ±2 and ±3. If one of these is chorded also try ±1. If both neighbors are then chorded, also try ±4.
* B tries ±1 and, for each chorded neighbor, the port at distance two on that side if available.

A permits one of 38, 47, 259, 269, 456789. B permits 29 or 3678. For a closing N the bare arcs give one of 29, 38, 47, 56. The local checks in suffix/local.py and audit.py show that there is at least one B exit and, when N has any chord, every B exit permits 259, 269 or 3678. The latter check discards cells already containing a square or an eight-cycle.

## Routes

Take a route through distinct cells starting at an N link port, alternating A,B at successive N cells, starting with A. Intervening H cells normally use G without changing phase. Only immediately after an N may an H use a different exit, counted as E, under these two rules.

1. **B exception.** P links directly to Q, the B turn at Q has distance one and links to H, and a G exit of H links to P at distance four from its port toward Q. Here P and Q are nonagons.
2. **A exception.** After an A turn at X linking to H, a G exit leads to a nonagon Z outside the prefix through H. Both neighbors of the receiving port in Z link to the two ports at distance four from the exit used at X.

The exceptional turn uses an exit other than the indicated G exit. These rules depend only on the prefix and the graph.

Choose a route through the largest possible number of complete AB pairs ending at a fresh N ready for A. Zero pairs are allowed. Try to append another pair, following G through intervening H cells, with retries specified below. Each attempt ends at an earlier cell or contradicts maximality. A return replaces the original turn of the repeated cell with an arbitrary closing turn.

For an integer interval define slack as its maximum minus twice its minimum. Slack at least −1 ensures a power of two. Adding any turn to a full interval of width at least six produces another full interval since the successive gaps are at most seven. Slack changes by the maximum cost minus twice the minimum. A contributes at least −1, B at least 2, G contributes 1 and E contributes −1. B followed by its exceptional E contributes 4. Thus a B followed by an A, including either or both associated exceptional turns, contributes at least zero.

## Why a second path is available

Suppose an A exception is used at H after X, with the cell Z specified above. First we show that the route cannot reach Z later, even as a first visit. At the proposed arrival the distance d in Z from the G contact is 2, 3 or 4, since the contact and its neighbors already have partners. Close the path from H to Z either directly by the G contact or via Z–X–H using either neighboring contact. X lies before H and is absent from this segment. In the direct version H allows E between the two exits. Via X it also allows E, and X allows 56. Write D for cyclic distance from 0 modulo 9, and C(d) = {1+d,10−d}. The union of the available end costs is at least

    E + C(d)   or   E + 56 + C(D(d±1)).

It contains [d+5,24−d] in each case, with both signs available. The intervening N turns start at B, so they have nonnegative combined contribution with their exceptional turns. Extra G turns only help. This gives a dyadic cycle, a contradiction.

Now suppose a return circuit actually uses that exceptional E. The direct passage X–H can be replaced by X–Z–H using either of the two links. Z is absent by the preceding paragraph and freshness. The distance d at X between the circuit's incoming port and the H link cannot be four since both such ports link to Z. The direct and replacement passages offer

    E + C(d)   or   E + 29 + C(D(4±d)).

For d=1,2 these contain [6,23] and [7,24] respectively. For d=3 they contain [8,19] and [21,25]. The interval [8,19] alone has slack three. The N turns before X in circuit order, starting just after the closing cell, end in B if present. Those after H start at B if present. Pairing from the B end where needed, their total contribution including associated E turns is nonnegative. The arbitrary closing turn loses at most four, with no separate loss if X itself closes. One unpaired E immediately after a closing N can lose one more. If this occurs, adding that E fills the hole at 20 in the d=3 case and gives [12,32]. In every case there is a power of two. Hence a return cannot use an A exception as a prescribed turn.

## Remaining arithmetic

Let n be the number of prescribed N turns on a return involving H, excluding the closing turn. They alternate. The only remaining prescribed E turns follow a distance-one B, apart from at most one initial E if the preceding B is the closing cell. The only possible misses are the following.

| Prescribed N turns | E count | G count | Closing N |
|---|---:|---:|---|
| none | 1 | 0 | 56 |
| one B of cost 29 | 1 | 0 | 56 |
| one B of cost 29 | 0 | 1 | 56 |

For n ≤ 9 and g ≤ 4 G turns, Unified.lean verifies this exclusion. Each pair is A plus B, optionally with E attached to 29. For each pair count h, masks p represent lower subsets of sums without attached E and q with at least one attached E. The initial mask 1 denotes sum zero. For every permitted addition the shifted union contains some mask of the appropriate next class, as checked by plain and cover. The check function handles an unpaired turn, a possible attached E on that turn, an initial E, the G turns and the closing choices. A direct Python calculation in audit.py verifies the exact misses without reducing sets to masks.

For larger counts let h be the integer part of n/2. The slack bound is h−1−1+g−4, accounting for pairs, an extra turn, an initial E, G turns and closure. It suffices for h ≥ 5 or g ≥ 5. With two or more interval turns including any H closure, width is already at least six. With only one and h ≥ 5, combine G with any A, or E with any A other than 38, to get a full interval of width at least six. E with a 3678 turn works too. In the remaining case every pair is 38 with 29. One pair plus E contains [14,19]. Add the next 38 first to keep fullness. The remaining pairs gain seven each, more than enough even after the closing turn.

## Finishing the route

Try each A exit at the terminal X. Following G cannot return through an H before reaching a fresh B cell, by the table. If we reach a fresh B cell Q, try each B exit and then G. Every return through H now has just B and one G, closing at X. The enhanced costs for a chorded Q rule out this miss, so Q has both adjacent exits. There are two orders.

* **X–Q–H–X.** Retry at H using the B exception. Another return to X requires the two landing ports to be adjacent, giving eight by E plus 29. A return to Q requires distance four there. Use the original G contact to X, the alternative H contact to Q and the X–Q link. The costs include E,56 and either 47 or 56, giving 16. A later return through further G turns is impossible by the table.
* **X–H–Q–X.** Both B exits must return directly to X. A further G would give two G turns. Thus Q occupies both ports at distance four from the exit used at X. Retry H using the A exception. The second-path argument forbids reaching Q again or any return containing this exceptional turn. A return closing at H itself would have an H closing turn, already excluded by the table.

Both retries therefore extend the route, contrary to maximality. All remaining blocks use only the final uninterrupted suffix of nonagons. A direct return to an older N across H would contain the terminal A, which the table excludes. Forget the link into the oldest suffix cell. The retained tests are precisely the nonagon ending search in suffix/verify.cpp. That search allows either parity of the suffix length, ignores the oldest entry and does not require any unspecified matches to be completed. Its exhaustion gives the contradiction.

## Reproduction

Use Lean 4.33.1, Python 3 with assertions enabled and a C++17 compiler.

```sh
lean Unified.lean
python3 audit.py
cd suffix
lean Chord.lean
python3 local.py
g++ -std=c++17 -O3 verify.cpp -o /tmp/unified-suffix
/tmp/unified-suffix > /tmp/unified-counts
diff -u expected.txt /tmp/unified-counts
```

The example in audit.py has 30 vertices, a chorded nine-cycle and three doubly chorded seven-cycles. Lean checks arithmetic only. The graph proof and finite searches are outside Lean. This is a special case of the open conjecture.
