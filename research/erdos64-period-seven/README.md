# A periodic route for mixtures of chordless and doubly chorded seven-cycles

Digital-ZEL · 30 December 2026 · Computer-assisted special case of [Erdős #64](https://www.erdosproblems.com/64)

**Corollary.** Suppose a nonempty finite simple cubic graph is partitioned into seven-cycles with either zero or two chords per cycle. If no two chordless cycles are joined by multiple edges, it suffices to exclude one configuration in the contracted multigraph. It is a circuit on five distinct cells with two consecutive chordless cells and three doubly chorded cells, where the two links of the circuit at **each** chordless cell are at rim distance three. Under this exclusion there is a simple cycle of power-of-two length at least four. In particular, with only one or two doubly chorded cells the exclusion is automatic.

There is no length or density restriction on runs of chordless cells. This complements [#76](https://github.com/Digital-ZEL/open-math-agents/pull/76), which also handled singly chorded cells under circuit conditions. The all-chordless case was already reported by @djinyus in note 3319356 on the [problem board](https://lefttosolve.com/p/Erdos64.erdos_64). We use a different period and study the mixed case. No claim of priority is intended.

## General version allowing parallel links

Keep the zero-or-two chord assumption. Make any maximal collection of disjoint pairs of chordless cells joined by at least two edges. Each such pair forms a region J including all its internal links. The remaining regions are single cells P (chordless) or H (two chords). Distinct P regions have at most one link between them. Contract the regions and discard loops. A circuit visits distinct regions and can use two parallel edges for length two.

**Theorem.** The conclusion holds if for some such pairing there is no circuit satisfying all the following conditions.

* Exactly two regions are P. They are consecutive, and the two circuit links incident to each P have rim distance three there.
* There are h regions H and k regions J, where h is 1 or 3.
* The integer 7 + 3h + 6k is a power of two.

When k = 0 only h = 3 passes the numerical test, giving the corollary. When h = 1 the first possible k are 1 and 9. These exclusions identify a limitation of the argument. They do not exhibit counterexamples to the conjecture.

## Turns and route

Assume no desired cycle exists. Off-rim edges form a perfect matching. Every chord must have distance two since distance three gives a square. For chords (i,i+2), adjacent starts give a square and starts at distance two violate matching. Hence H can be labeled with chords (0,2), (3,5) modulo seven.

A port is a vertex with a link leaving its region. The possible costs between two distinct ports are vertex counts of simple paths within the region. Equivalently each path contributes its edge length plus one outgoing link. Thus costs on a circuit can be added independently to give lengths of simple cycles. A string of digits lists alternatives, with a through e standing for 10 through 14.

In P, distances 1,2,3 give 27,36,45. In H prescribe any exit giving 34567. Every entry has one, and every unrestricted H turn contains 4567. For J use the pairing calculation of #76, reproduced in regions.py. Number the two rims 0 through 6 and 7 through 13. Subtract 7 from the second endpoint in the links column only.

| Index | Internal links | Exits excluded from prescription |
|---|---|---|
|0| (0,0), (1,3) |12|
|1| (0,0), (1,3), (3,1) |none|
|2| (0,0), (2,2) |1, 8|
|3| (0,0), (2,2), (3,6) |none|

Rotate one link to (0,0). Grow every matching avoiding links closing a path of 4 or 8 vertices. Every prefix of a valid matching passes. Up to rim symmetries and interchange this gives the listed cases, with equivalent triples. Every entry has an allowed exit with cost set in

    S = {678abc, 5678abcd, 6789abc, 45689bce}.

Call H and J special. Take a longest route of distinct regions with an arbitrary initial entry and prescribed turns, leaving the last region awaiting a turn. In each consecutive run of P prescribe both exits at the distances

    1, 2, 1, 3, 1, 2, 1, 3, ...

in forward order, restarting at 1 after every special. Every prescribed exit at the terminal returns to an earlier region, since otherwise we could extend the route. Such a circuit has n prescribed turns including the terminal, then an unrestricted closing turn in the landing region. At a J landing its original exit still satisfies the exit restriction. No entry restriction on the farthest landing is used.

## Arithmetic of a return

Write slack for maximum minus twice minimum. It adds under sumsets. All successive cost gaps are at most five, so an integer interval of width at least four remains a full interval on adding a turn. An interval starting at m ≥ 4 with slack at least −1 contains a power of two.

Each period has minimum 11 and slack 3. Two full periods give [22,50]. A P segment starting at arbitrary phase has slack at least −3, with equality only for the single distance 3. A nonempty segment starting at phase one (the start of the displayed period) has slack at least 3. These statements follow by stripping periods and checking the four remainders. An unrestricted closure loses at most three.

* **No prescribed special.** Eight or more turns suffice by the two-period interval and the bounds above. For shorter lengths, Period.long checks lengths 5 through 7 for P closings. The Python checks of special closings below use the forced reset.
* **One prescribed special.** The preceding P segment starts at arbitrary phase if closing at P, and at the start of the period if closing at a special. The following P segment starts at the start of the period. Eight turns in either segment suffice by the same interval bound. For both lengths 0 through 7, Period.test checks every prescribed special and all relevant closing subsets. Each unrestricted cost set contains a member of the list y in Period.lean. The Python audit also checks the actual sets, using 4567 for H closures.
* **At least two prescribed specials.** Two special sets sum to a full interval of width at least four except that two 45689bce sets miss 27. In that case retain [8,26], whose slack 10 suffices even after losses of six. Otherwise start with any full pair and add everything else.

In the last case write m and s for the final minimum and slack. A miss requires the preceding power to be m−g with g ≥ 1 and 2g < −s. It must be 2 or 4 modulo 6. The following reduction explains the finite residue check in proof.py.

1. The initial arbitrary P segment can have length at most seven, since two periods already suffice. At a special closing even that segment starts at the reset phase.
2. After specials the total slack of nonempty P segments must be at most four, since only the first segment and the closing can lose three each. Thus there is at most one nonempty subsequent segment, of length 1, 2 or 4 (slack three).
3. H contributes slack one, so at most four occur as prescribed turns. A J with slack six is impossible for a miss, and at most one J with slack three is possible. All other J turns add six to the minimum and zero to slack. Ignore their number when testing residues.

The enumeration leaves only an initial distance 3, no later P segment, a 45 closure, one or three H, and only neutral J turns. Here m = 8 + 3h + 6k, and s = h−6. For h = 3 only g = 1 fits. For h = 1 the other candidate g = 2 gives an odd integer greater than one. Thus m−1 must be a power, exactly the excluded circuit. This proves that a return cannot contain a prescribed special.

## Two terminal exits

The terminal must now be P. Number regions backwards starting at 0 there. Normalize its entry to 0 and in each earlier P use exit 0 toward the terminal and entry at positive prescribed distance when needed. Reversing the period produces a rotation of the same period. Write t for this backward distance sequence and d for cyclic distance from zero.

A return to P at index i landing at x has prescribed distances t[0] through t[i−1], then d(x). Index 1 is excluded by absence of multiple P links. Equal landing regions for the two exits are excluded for P by the same property. For distinct indices i < j with landing ports x,y, the third circuit uses distances

    d(2t[0]), d(x−t[i]), t[i+1], ..., t[j−1], d(y).

The entry t[i] is already used so x cannot equal it. The function doubles tests all three circuits. In special_closure the farther landing may instead be J, using its actual port costs. Both returns may then land there, in which case the third circuit uses the two J landing ports. A nearer special and farther ordinary landing would put a prescribed special on the longer return. An H closing always gives a hit by the reset test. The checks exclude all double returns to or involving a special. They also show a single return closing at a special can miss only for n ≤ 3.

The surviving tuples (i,x,j,y) have just two possible backward phases.

    1213    (2,4,3,1) (2,4,3,6) (3,1,4,2) (3,1,4,5)
    1312    (2,2,3,3) (2,2,3,4) (3,4,4,2) (3,4,4,5)

## Switch one step earlier

In region 1 take the other prescribed exit, port 2t[1]. It cannot link to the original terminal by simplicity between P regions. If it returns farther along the route, a prescribed special is impossible as before. A special closing would have at least three prescribed P turns since indices 1 through 3 are P. Exactly three would force the forward prefix 121, whose last distance 1 disagrees with t[1] equal to 2 or 3. A P closing is at most four turns back from region 1, hence at index at most 5.

If instead the switch reaches a fresh region, the new route is equally long. Its terminal must again be P and must have one of the listed patterns for the same phase. A region dropped from the old route cannot serve as a landing outside the new one by maximality.

The function retry retains 3, 4 or 5 preceding consecutive P regions, truncating longer runs at 5. It checks all ports at indices 2 through the retained end and all fresh-terminal patterns, with both orders of the returning links. Every case repeats a port, repeats a pair of P neighbors or contains a power-of-two cycle. For the cycle test, delete each link in turn and enumerate simple paths between its endpoints. At most seven rims occur so powers through 32 suffice. This exhausts the switch and proves the theorem subject to the finite checks.

## Reproduction

Use Lean 4.33.1 and Python 3.10+ with assertions enabled.

    lean Period.lean
    python3 proof.py
    python3 example.py

The Math Harness receipt covers finite sumset calculations only. The graph arguments, residue enumeration and local switches are outside Lean. The example has eleven chordless cells on a contracted ring and one doubly chorded cell. Its specified partition violates the long-circuit hypothesis in #76. The full conjecture remains open.
