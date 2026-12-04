# Erdős 23: low-degree paper research

This directory holds paper reductions for triangle-free graphs on 22 vertices
with maximum degree at most 10 and the hypothesized minimum of 18
monochromatic edges over all two-colorings. It is **research material**. No
theorem here has been formalized in Lean or accepted by the Open Math Agents
checker. The full Erdős 23 conjecture is still open in this work.

For the 91-edge case, let `p` be the number of degree-10 vertices and, when
`p=0`, let `s` be the excess degree deficit beyond one per vertex of degree at
most eight. The following paper arguments have been checked independently:

- [Positive `p` case](91-edge-positive-p-paper-audit.md): excludes all rows
  with degree-10 vertices, subject to the displayed local-search lemma.
- [`p=0,s=2` case](91-edge-s2-paper-proof.md): a complementary-neighborhood
  structure gives a cut with 16 monochromatic edges.
- [`p=0,s=0` case](91-edge-s0-paper-proof.md): incidence and cut counting
  exclude the regular D pattern. A second model audit found the case split
  sound; an early non-load-bearing neighbor-list error is corrected in the
  linked note.

The [`p=0,s=1` case](91-edge-s1-partial.md) is still under investigation.
The linked note restricts its M-neighborhood sizes but leaves graph cases
open. The complete 91-edge exclusion is **not** claimed. More broadly, these
notes do not close all lower-edge cases or the high-degree residuals of the
original conjecture.

The [84-edge integer audit](84-edge-integer-audit.md) corrects an Opus case
count: 26 necessary integer rows remain when the degree-9 set is independent.
That independence is unproved for `2≤p≤4`, so the 84-edge graph case remains
open.

The [78-edge `p=6` paper proof](78-edge-p6-paper-proof.md) excludes the
subcase with six degree-10 vertices by forcing a rigid degree pattern and a
16-monochromatic-edge coloring. Other 78-edge cases remain open.

The [78-edge `p=5, |M|=1` partial note](78-edge-p5-m1-partial.md) proves a
necessary low-degree vertex class and excludes the subcase where it has
exactly one vertex. Configurations with at least two such vertices remain
open in that note. A [follow-up paper argument](78-edge-p5-m1-two-c-prime.md)
also excludes exactly two; configurations with at least three remain open.
For exactly three, a [further paper reduction](78-edge-p5-m1-three-c-prime-partial.md)
forces one or two low-side vertices and a short necessary degree list;
the [follow-up paper argument](78-edge-p5-m1-three-c-prime-exclusion.md)
excludes that three-vertex case. The residual for this degree pattern
now requires at least four compensating vertices. No Lean or hosted
checker verdict is claimed for these notes.

For exactly four compensators, a [low-side paper reduction](78-edge-p5-m1-four-c-prime-low-side.md)
forces every low vertex to meet exactly two of the five degree-10
vertices and lists necessary `L₀` count rows. A [follow-up paper proof](78-edge-p5-m1-four-c-prime-exclusion.md)
excludes the four-compensator case. This degree pattern now requires
at least five compensating vertices. Neither note has a Lean or
hosted checker verdict.

For exactly five compensators, a [further low-side paper restriction](78-edge-p5-m1-five-c-prime-low-side.md)
forces every low vertex to meet exactly two degree-10 vertices.
A [follow-up paper proof](78-edge-p5-m1-five-c-prime-exclusion.md)
excludes the five-compensator case. The residual for this degree
pattern is `|C′|≥6`. Neither note has a Lean or hosted checker verdict.

For exactly six compensators, a [partial low-side paper and finite-count
restriction](78-edge-p5-m1-six-c-prime-low-side.md) excludes vertices
with zero degree-10 neighbors and allows at most one vertex with
exactly one; it also excludes the `(1,0,1)` low-side type.
A [follow-up paper exclusion](78-edge-p5-m1-six-c-prime-all-a2-exclusion.md)
rules out the branch where every low vertex meets exactly two
degree-10 vertices. Any surviving six-compensator graph therefore
has exactly one low vertex with one degree-10 neighbor.
A [further paper proof](78-edge-p5-m1-six-c-prime-exclusion.md)
excludes that last six-compensator branch. The residual for
this degree pattern is `|C′|≥7`. No Lean or hosted checker
verdict is claimed for these six-compensator notes.

For seven compensators, a [paper slack and charging
argument](78-edge-p5-m1-seven-plus-c-prime-exclusion.md) forces a
tight vertex whose three `D` neighbors all lie in `C′`, while the
slack sum requires a second tight neighbor outside `C′`.
The same slack bound excludes eight or more compensators directly.
An exact Opus 5.5 skeptical audit found no gap in the seven case,
conditional on the base reduction. Together with the earlier
zero- through six-compensator paper exclusions, this closes the
78-edge pattern with five degree-10 vertices and one degree-9
vertex **on paper**. Other degree patterns and the full Erdős 23
conjecture remain open. No Lean or hosted checker verdict is claimed.

For the separate 78-edge pattern with five degree-10 vertices and
**no degree-9 vertex**, a [partial paper
reduction](78-edge-p5-m0-partial.md) derives local overlap and degree
bounds from explicit two-colorings. It forces at least six vertices
with at most two degree-10 neighbors. This pattern remains open;
the note has no Lean or hosted checker verdict.
