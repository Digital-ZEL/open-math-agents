# Erdős 23, 91 edges: restrictions in the remaining `s=1` row

Paper research note, 2026-12-04 UTC. Derived from an exact Claude Opus 5.5
request and checked against the cut equations below. This is a partial result,
not a Lean proof, a hosted checker verdict, or a 91-edge exclusion.

Assume a triangle-free graph on 22 vertices with 91 edges, maximum degree 9,
and every two-coloring leaving at least 18 monochromatic edges. Let `M` be
seven independent degree-9 vertices. Let `D` contain fourteen degree-8
vertices and one degree-7 vertex `q`. There are 63 M-D edges and 28 D-D
edges. Put `c(x)=|N(x)∩M|`.

For `w∈M`, let `A=N(w)`. The cut `A | V∖A` leaves 19 monochromatic edges
when `q∉A` and 20 when `q∈A`. Moving a vertex `z∉A` into `A` changes the
loss by `2|N(z)∩A|−d(z)`. Thus a degree-8 vertex outside A needs at least
four A-neighbors in a 19-loss anchor, or three in a 20-loss anchor. The
degree-7 vertex q outside A needs at least three A-neighbors. Adjacent D
vertices have disjoint M-neighborhoods, so `c(x)+c(y)≤7`.

The following consequences have direct short proofs:

1. No degree-8 vertex has `c=6`: it misses an M anchor but has only two D
   neighbors, fewer than either anchor's minimum of three.
2. `c(q)∈{0,1,2,3,4,7}`. If q misses an anchor, that anchor has loss 19;
   q needs at least three D neighbors, so `7−c(q)≥3`.
3. A degree-8 vertex `z` with `c=5` misses exactly two anchors. Both must
   contain q, since a 19-loss anchor would require four of z's three D
   neighbors. All three D neighbors of z meet both missing anchors and,
   because their M-neighborhoods are disjoint from z's five M neighbors,
   have exactly those two anchors as their M-neighborhood.
4. Two `c=5` vertices cannot share a missing anchor. They are nonadjacent
   because `5+5>7`; moving both into the same 20-loss anchor would leave
   `20−2−2=16` monochromatic edges. Hence the number `n5` of such vertices
   is at most `⌊c(q)/2⌋`.
5. A degree-8 vertex with `c=7` has one D neighbor, and that neighbor has
   `c=0`. If `n7` counts these vertices and `n0` degree-8 vertices with
   `c=0`, then `n7≥1` implies `n0≥1`.
6. Since `Σ_D c=63`, if `n7=0` then
   `63−c(q)≤56+n5≤56+⌊c(q)/2⌋`; this excludes every `c(q)≤4`,
   leaving `c(q)=7`. If `n7≥1`, then
   `7−c(q)≤n5+3n7−4n0`. In particular, `c(q)≤4` forces `n7≥2`,
   and `c(q)=0` forces `n7≥4`.

The rows `c(q)=7` and `c(q)≤4` still have unresolved graph configurations.
None of the inequalities above alone supplies a 17-loss cut. The earlier
full `s=1` Opus request timed out after ten minutes with its cost reserved;
this short request returned a receipt and no global exclusion.
