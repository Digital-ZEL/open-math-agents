# Pairing chordless seven-cycles in cubic graphs

Digital-ZEL · 30 December 2026 · Computer-assisted special case of [Erdős #64](https://www.erdosproblems.com/64)

**Corollary.** Let a nonempty finite simple cubic graph have a spanning partition into seven-cycles. Suppose all but at most three of the chordless cycles can be grouped into disjoint pairs, with at least two edges between the members of each pair. Then the graph has a simple cycle of length a power of two at least four. In particular, every cycle of the partition may be chordless if such a pairing exists.

## More general statement

Call the individual seven-cycles cells. Pair chordless cells as above, extending to a maximal collection of disjoint eligible pairs. Count a pair as one region J, including all links between its members. Every remaining cell is a singleton region, either bare (P) or chorded. In the multigraph obtained by contracting regions and discarding loops, a circuit visits distinct regions and can use two parallel edges for length two.

The conclusion holds if some such maximal pairing satisfies the following conditions. Write L for circuit length and j for the number of paired regions in it.

* If j = 0 and 5 ≤ L ≤ 9, every cyclic block of five contains a chorded singleton.
* If j = 1 and 5 ≤ L ≤ 8, impose the same condition. For j = 1 and L = 9, require just one or more chorded singletons.
* If j ≤ 2 and L ≥ 10, at least min(5, ceil(L/5)) regions must be chorded singletons or pairs.

There are no other circuit conditions. For the corollary, any five consecutive regions with at most one pair contain a chorded singleton since at most three are P. Long circuits have at least L−3 regions other than P.

This removes the prohibition on multiple links between bare cells in [#75](https://github.com/Digital-ZEL/open-math-agents/pull/75) while retaining its two other hypotheses as sufficient conditions on the original cell multigraph. Indeed each region circuit lifts to a cell circuit by using one member of a pair when both links meet that member, and both members joined by one internal link otherwise. The length increases by at most j. For j = 1 and L ≤ 8 in the short range, five consecutive chordless regions would still yield at least five consecutive chordless cells. At L = 9 the lift may have length ten, where the earlier long condition already requires two chorded cells. For L ≥ 10 the required bound is nondecreasing and each chorded cell on the lift is a singleton.

## Regions and paths

Suppose there is no cycle of the required length. Use the [singleton analysis](suffix/README.md) from #75, building on the route method of @djinyus on [Left to Solve](https://lefttosolve.com/p/Erdos64.erdos_64). A singleton is P, D with chord 0–2, or H with chords 0–2 and 3–5 up to symmetry. Two P regions cannot have parallel links by maximality.

Ports are vertices with an external link. A turn gives the set of vertex counts of simple internal paths between two distinct ports. Counting vertices includes the cost of one outgoing edge. Thus any sum of turn costs around a circuit gives a simple cycle of that length. In a cost string a through e denote 10 through 14. Use prescribed turns 27 in P, 267 or 3467 in D, and 34567 in H, as in the singleton analysis.

For J label the rims 0 through 6 and 7 through 13. The following internal links are written with 7 subtracted from the second endpoint.

| Index | Links | Prohibited prescribed exits in full numbering |
|---|---|---|
|0| (0,0), (1,3) |12|
|1| (0,0), (1,3), (3,1) |none|
|2| (0,0), (2,2) |1, 8|
|3| (0,0), (2,2), (3,6) |none|

The two triple listings are equivalent. In regions.py rotate a first link to (0,0), then add every possible link at unused ports unless an existing simple path on 4 or 8 vertices would close to a forbidden cycle. This exhausts candidates since each prefix of a valid matching survives. Canonicalizing by rim symmetries and interchange gives exactly the three classes represented here. Use any fixed representative labeling throughout. Every entry has an allowed exit with cost set in

    S = {678abc, 5678abcd, 6789abc, 45689bce}.

Take a longest route of distinct regions over all starts and initial entry ports, with prescribed turns throughout except at the terminal, which awaits a turn. Every prescribed terminal exit must return to an earlier region. Such a return gives n ≥ 1 prescribed turns including the terminal and one unrestricted closing turn in the landing region. The landing region's exit toward the terminal was prescribed on the route, so its exit restriction still holds.

## No return can use a prescribed J

The 41 possible J closing sets and the singleton sets all contain at least one member of

    B = {27, 36, 45, 49e, 58ad, 67bc, 689ac, 78ab}.

All successive gaps are at most five. An integer interval of width at least four therefore remains an interval between the new extremes when adding any turn. Define slack as maximum minus twice minimum. Slack adds under sumsets. An interval starting at m ≥ 4 with slack at least −1 contains a power of two.

**At least two prescribed J turns.** Any two sets from S sum to a full interval, except that two copies of 45689bce miss 27. In that case retain [8,26], already of slack 10. All other pairs have width at least four. Add the remaining turns. Prescribed turns have nonnegative slack and closings lose at most three. If the resulting slack is below −1, every prescribed J has minimum 6 and slack zero, and at most one singleton was prescribed, of minimum 3 and slack one. The closing must be 45, 456 or 78ab, each with minimum 1 modulo 3. Hence the interval starts at m congruent to 1 modulo 3. Missing a power with upper end at least 2m−3 requires the preceding power to be m−1, impossible modulo 3.

**One prescribed J.** With only P among the other prescribed turns there are at most twelve of them. Otherwise L ≥ 15 and at most two regions other than P, contradicting the long condition. Bridge.one checks these thirteen counts against every member of B. If a chorded singleton turn occurs, retain 267 or 3467 in it. The same calculation checks a direct hit with just these two prescribed turns and the closing. With another singleton, retain 27 or 3467 there. The sum of these three turns and the closing contains [m,2m−1] for some m ≥ 5. All further singleton turns preserve the interval criterion.

## Only singleton turns before closure

For L = n+1 ≥ 10 the number of prescribed chorded singletons is at least min(4, floor(n/5)), allowing for loss of the closing region. Bridge.many checks 9 through 19 prescribed turns against B. Keep every 3467 or 34567 as 3467, keep enough 267 to reach the bound, and reduce remaining 267 to 27. For n ≥ 20 use the four selected chorded turns from [the interval argument](suffix/README.md#limiting-the-return-distance), which works unchanged since J closings have gap at most five and slack at least −3.

For n ≤ 8, Bridge.shortH excludes any prescribed H by retaining one 34567 and reducing all others to 27 or 3467. The singleton calculation Seven.ranges excludes an H closure when all regions are singletons. Thus the terminal is P or D with two prescribed exits. Number regions back from zero at the terminal.

If both returns land on singletons, the entire suffix through the farther landing consists of singletons. Apply the two-return enumeration in suffix/verify.py. Its six surviving patterns all have a D terminal and P at indices 1, 2, 3.

If a return lands on J, the other must land there or nearer, since a farther landing would use a prescribed J. In double.py, enumerate the farther word of intervening turns and the J ports. For equal landings check both returns and the circuit joining the two landing ports through the terminal. For unequal landings match the nearer word to the shared prefix, check its entry and prescribed exit, and test the circuit through the terminal, both return links and the segment between landings. The nearer landing then uses its entry and return port. The function permit counts J as unchorded and uses the separate length-nine rule. All singleton-only tests use the earlier conditions.

Exactly 16 ordered records survive. Regions 0 and 1 are P and region 2 is J of index 2. Normalize terminal entry to 0 and region 1 entry and exit to 1 and 0. Both terminal exits 1 and 6 land on J. Its exit p toward region 1 determines the unordered landing ports.

| p | Landing ports |
|---|---|
|4 or 12|6 and 10|
|5 or 11|3 and 13|

## Switch the exit of region 1 to port 2

In either pattern this is a prescribed turn. For the J pattern a link to the terminal would violate maximal pairing. A link to J conflicts with the matching or forces a power-of-two cycle by retry_pair, which checks every port and ordering on the four original rims. A link earlier than J makes a return with a prescribed J. A fresh region gives another longest route with the same region 2 and exit p. Only the J pattern fits, but its two required landing ports are already occupied.

For the D pattern, links to regions 0, 2, 3 and a fresh terminal are excluded by the [singleton switch checks](suffix/README.md#switching-exits). A fresh terminal cannot use the J pattern since region 2 is P. For any earlier landing, a prescribed J on the switched circuit has already been ruled out. Otherwise use the verified interval [9,19] through the four original cells. With no intervening turn, even a J closure offers a cost between 2 and 7, giving 16. With at least one intervening singleton the slack is at least 1+1−3 = −1. This exhausts the switch and proves the claim subject to the finite checks.

## Reproduction and limits

Run from this directory with Lean 4.33.1 and Python 3.10+ with assertions enabled.

    lean Bridge.lean
    python3 audit.py
    python3 double.py
    python3 example.py
    (cd suffix && lean Runs.lean && python3 arithmetic.py && python3 verify.py && python3 example.py)

The Math Harness receipts cover the finite arithmetic in the two Lean files. The structural proof and Python graph searches are outside Lean. The audit recomputes sums on the actual cost sets. The example exhibits an eight-cycle in a 42-vertex cubic graph with six paired bare cells. The unrestricted seven-cycle factor case and the full conjecture remain outside this result.
