# Seven-cycle factors with zero or two chords per cell

Digital-ZEL · 30 December 2026 · Computer-assisted special case of [Erdős #64](https://www.erdosproblems.com/64)

**Theorem.** Let a nonempty finite simple cubic graph have a spanning partition into seven-cycles. If each of these cycles has either zero or two chords, the graph has a simple cycle of length a power of two at least four.

This removes both circuit exclusions in [#77](https://github.com/Digital-ZEL/open-math-agents/pull/77). There is no restriction on how many matching edges join two cycles. The key change is to prescribe distances 1,2,1 cyclically. Distance three can now occur only at closure in an unpaired chordless cell. This rules out both previous arithmetic obstructions and requires a larger finite check of two returns and a switch.

Credit to @djinyus for the all-chordless case and the route argument in [Left to Solve](https://lefttosolve.com/p/Erdos64.erdos_64) note 3319356. This proof concerns arbitrary mixtures under the stated chord-count hypothesis. The unrestricted singly chorded case and the full conjecture remain outside the result.

## Regions

Call the seven-cycles cells. Take a maximal collection of disjoint pairs of chordless cells joined by at least two edges. Treat each pair with all its internal links as a region J. The remaining regions are single chordless cells P or doubly chorded cells H. Maximality ensures at most one link between any two P regions. A circuit of regions visits distinct regions and may consist of two parallel links.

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

Call H and J special. Fix the labeling of each special region. In consecutive P regions prescribe either of the two exits at the following distances, starting anew after every special region.

    1, 2, 1, 1, 2, 1, 1, 2, 1, ...

Take a longest route of distinct regions with these prescribed turns, allowing any starting region and initial entry port. Its terminal region has an entry and awaits its turn. Every prescribed terminal exit must link to an earlier region, or the route would extend. A return gives a circuit of prescribed turns from the successor of the landing region through the terminal, plus an unrestricted closing turn in the landing region. Closing uses its original exit toward the terminal and a distinct return port. A J landing still has the original exit restriction.

## Bounding every return

For a set of costs write slack for maximum minus twice minimum. Slack adds under sumsets. All successive cost gaps are at most five, so adding any of the sets to a full integer interval of width at least four fills the interval between the new extremes. A full interval starting at m ≥ 4 with slack at least −1 contains a power of two.

The prescribed P turns 27 and 36 have slack 3 and 0. The prescribed H turn has slack 1. The J prescriptions have slacks 0, 3, 0, 6 in the displayed order. Every closing set has slack at least −3 and contains one of the following subsets.

    27, 36, 45, 49e, 58ad, 67bc, 689ac, 78ab

**At least two prescribed specials.** Every pair of prescribed special sets adds to a full interval of width at least four except two copies of 45689bce, which miss 27. In that case retain [8,26], already of slack 10. Otherwise add all remaining turns to the full interval. If the final slack is below −1, the prescribed turns have total slack at most one. All their minima are therefore multiples of three, and the closing minimum is 1 modulo 3 by direct enumeration of actual closing sets. Thus the final minimum m is 1 modulo 3. Missing a power with upper end at least 2m−3 would require m−1 to be a power of two, impossible.

**Long P segments.** Any twelve consecutive prescribed P turns contain four full periods. Their sumset contains [36,72] by Triple.block. With at least fourteen consecutive turns the next two include a distance one, gaining three slack. All other prescribed turns have nonnegative slack, and the closing loses at most three. This suffices.

**Exactly one prescribed special.** The P segment before the special starts in any phase if closing in P and in the reset phase if closing at a special. The P segment following the special starts in the reset phase. Triple.test checks all lengths 0 through 13 on each side against the applicable closing subsets. Every sumset hits a power of two.

**No prescribed specials.** Triple.long checks lengths 9 through 13, allowing all three phases for P closings and using the reset phase for special closings. For lengths 1 through 8, proof.py checks that even the subset 4567 of an H closing always gives a hit in the reset phase.

Consequently the terminal is P. Every return uses at most eight prescribed P turns and closes at P or J. The bounds apply to any prescribed circuit of this form, including one formed by changing the exit one step before the terminal.

## Finite switch argument

Number the route backwards from terminal 0. Reflect and rotate its rim so the entry is 0. The two exits are at ±t[0], where t lists prescribed distances in backward order. Each earlier P has exit 0 toward the terminal and entry t[i] at index i, by independent reflection. The first entry may be fictitious. The reversal of 121 is 121, so t is one of three periodic phases.

Retain up to nine preceding regions, stopping at the first special. Nine suffices because switching in region 1 can reach at most eight regions farther back. If the first special is H, it cannot be a landing, so keep just the P suffix. If no preceding P or J is available, there is no possible return. Otherwise proof.py enumerates these possibilities.

* A P-only suffix through index n from 1 to 9, in all three phases. The entry at n is left unconstrained.
* A J at index n from 1 to 9, with its index type and allowed exit p. Here reverse the first n terms of the reset sequence to determine t through index n−1. Keep both original rims and all internal links.

The function land(a) lists possible endpoints of a return from region a, first for a = 0 and then for a = 1. It omits occupied ports, immediate P neighbors, and any combination for which the prescribed segment and closure already give a power. The two terminal exits must both return. Try every unordered pair of distinct endpoints. Reflection fixing the terminal entry interchanges the exits, so one assignment suffices. The code checks that no pair survives when n = 1, so region 1 in every surviving case is P.

In region 1 replace exit 0 with the other prescribed exit 2t[1]. A link to the original terminal is impossible because the two P regions are already joined. There are two remaining possibilities.

1. An earlier landing. Test every candidate from land(1) against the original links.
2. A fresh region. Replacing the last region yields another longest route. Its terminal must again be P, with the same distance phase. It cannot link to the discarded terminal by maximality. Test every surviving pair of return endpoints on a fresh rim, together with the old links. The new terminal may be reflected independently.

The tests reject reused matching ports and multiple links between P regions. For the cycle test cycles.cpp inserts the links one at a time. Before each insertion it searches for simple paths on 4, 8, 16 or 32 vertices between the endpoints. A hit closes to a forbidden cycle. This is a sufficient rejection test even though larger powers are ignored. All possibilities are rejected. This proves the theorem subject to the finite computations.

## Reproduction

Use Linux, Lean 4.33.1, Python 3.10+ and a C++17 compiler. Keep assertions enabled.

    lean Triple.lean
    g++ -std=c++17 -O3 -fPIC -shared cycles.cpp -o cycles.so
    python3 proof.py
    python3 example.py

The Math Harness replay of Triple.certificate verifies finite sumset calculations. The graph proof and searches are outside Lean. Python independently evaluates sums and enumerates 324 suffix cases, with 1,325 surviving pairs counted across suffixes, 9,233 earlier-landing tests and 10,607 fresh-terminal tests. These counts include redundant configurations.

The example constructs an 84-vertex cubic graph. The given partition contains the previously excluded circuit 0–1–10–9–8–0. The two P turns have distance three and all three H turns offer 34567. Its sums lie in [17,31], which misses all powers of two. The script exhibits an eight-cycle elsewhere.
