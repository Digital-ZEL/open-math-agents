# Erdős 23, 78 edges: the six degree-10 vertices case

Paper argument, 2026-12-04 UTC. This proof was proposed in the exact Opus 5.5
`e78-resumed` response and checked independently against the displayed
degree, cut and coloring equations. It excludes only the `p=6` subcase under
the hypotheses below. It has no Lean or hosted Open Math Agents checker
verdict.

Suppose `G` is triangle-free on 22 vertices, has 78 edges and maximum degree
at most 10, and every two-coloring leaves at least 18 monochromatic edges.
Let `T` be its six degree-10 vertices. For any edge `uv`, the disjoint
independent sets `N(u),N(v)` can be colored oppositely, then the remaining
vertices locally optimized. Thus

`18 ≤ Σ_{w∉N(u)∪N(v)} floor(d(w)/2) ≤ 5(22-d(u)-d(v))`,

so adjacent degrees sum to at most 18. Consequently `T` is independent and
has no degree-9 neighbor. A degree-9 edge would force `2≤|T|≤4`: for such an
edge the four vertices outside its two neighborhoods must include at least
two degree-10 vertices, and all of `T` lie there. Hence the degree-9 set `M`
is also independent. The independent-set cut gives
`10|T|+9|M|≤78-18=60`, so `M` is empty.

Write `D=V∖T`; then `|D|=16`, the 60 `T`-`D` edges leave `e(D)=18`, and
`Σ_D d=96`. For `x∈D`, write `τ(x)=|N(x)∩T|` and
`δ(x)=|N(x)∩D|`. The coloring `T | D` has exactly 18 monochromatic edges.
Moving one vertex `x` into the `T` color would change the loss by
`τ(x)-δ(x)`, so `δ(x)≤τ(x)` for every `x`. Triangle-freeness also gives
`τ(x)+τ(y)≤6` whenever `xy` is a `D` edge.

Partition `D` into `L={τ≤2}`, `C={τ=3}`, and `H={τ≥4}`. Put
`ℓ=|L|`, `m=|C|`, and `q=Σ_H(6-τ)≥0`. Every neighbor in `D` of an `H`
vertex lies in `L`; every neighbor in `D` of a `C` vertex lies in `L∪C`.
The 18 `D` edges therefore obey

`18 ≤ Σ_L δ + e(C) ≤ Σ_L τ + 3m/2`.

Indeed, counting degrees at `L` covers every edge except `C`-`C` edges,
possibly twice on `L`-`L` edges, while `δ≤τ` and
`2e(C)≤Σ_C δ≤3m`. Also `Σ_D τ=60` and `|D|=16`, so

`3m=36+Σ_L τ-6ℓ-q`.

Combining these gives `3Σ_L τ≥6ℓ+q`. Since `Σ_L τ≤2ℓ`, equality holds
throughout: `q=0`; every `L` vertex has `τ=δ=2`; every `H` vertex has
`τ=6`; `e(L)=0`; and every `C` vertex has all three `D` neighbors in `C`.
An `L` vertex would now have to take its two `D` neighbors in `H`, but
`2+6>6` forbids such an edge. Thus `L` is empty, `m=12`, and `|H|=4`.
Every `H` vertex meets all six vertices of `T` and has no `D` edge. Every
`C` vertex has `τ=δ=3`; the `C`-`C` edges form a 3-regular graph.

Fix `t₀∈T`. Color `t₀` and all of `H` blue; color `T∖{t₀}` red. Color a
`C` vertex red exactly when it is adjacent to `t₀`. On every `C`-`C` edge,
the two three-element `T` neighborhoods are disjoint and therefore
complementary; exactly one endpoint is red. Thus every `D` edge is cut.
Each vertex of `H` contributes one monochromatic edge to `t₀`, for four
total. Vertex `t₀` has four `H` neighbors and hence six `C` neighbors. Each
of those six red `C` vertices has two red neighbors in `T∖{t₀}`, contributing
12 more. The coloring leaves `4+12=16` monochromatic edges, contradicting
the assumed minimum of 18.

Therefore the 78-edge case with six degree-10 vertices is impossible. Other
78-edge degree patterns and the full Erdős 23 problem remain open.
