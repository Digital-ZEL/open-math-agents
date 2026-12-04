# Erdős 23, 78 edges: restrictions with five degree-10 vertices and no degree-9 vertex

Partial paper reduction, 2026-12-04 UTC. An exact Claude Opus 5.5
response proposed the colorings below; Codex independently checked
their edge counts and inequalities. They do **not** exclude this
degree pattern. There is no Lean or hosted checker verdict, and
the full Erdős 23 theorem remains open.

Suppose a triangle-free graph `G` on 22 vertices has 78 edges,
maximum degree at most 10, exactly five degree-10 vertices `T`,
no degree-9 vertex, and at least 18 monochromatic edges in every
two-coloring. The vertices of `T` are independent: if two were
adjacent, their disjoint neighborhoods would cover 20 vertices.
Color those neighborhoods oppositely, then choose the colors of
the two remaining vertices to give each at most five monochromatic
edges to the neighborhoods. Their mutual edge adds at most one,
giving at most 11, a contradiction.

Put `D=V∖T`, so `|D|=17`. For `z∈D`, let
`a(z)=|N(z)∩T|` and `δ(z)=d_D(z)`. Then

`e(D)=28`, `Σ_D a=50`, `Σ_D δ=56`, and `a(z)+δ(z)≤8`. (1)

On a `D` edge, the endpoints have disjoint `T`-neighborhoods,
so their `a` values sum to at most five.

## Colorings based at one high vertex

Fix `x∈T`. Write `R_x=D∖N(x)`, so `|R_x|=7`, and set
`e_x=e_D(R_x)`, `P_x=Σ_{z∈N(x)}a(z)`, and
`Q_x=Σ_{z∈N(x)}δ(z)`. Since `N(x)` is independent,

`Q_x=28−e_x`, and `e_x≤12` by Mantel's theorem. (2)

For `y∈T∖{x}`, put `c_{xy}=|N(x)∩N(y)|`. Both
neighborhoods have size ten inside the 17 vertices of `D`,
so `c_{xy}≥3`; also `P_x=10+Σ_{y≠x}c_{xy}`.

Choose any `Y⊆T∖{x}`. Color `N(x)∪Y` red and
`{x}∪(T∖(Y∪{x}))∪R_x` blue. The monochromatic count is

`e_x+Σ_{y∈Y}c_{xy}+Σ_{y∉Y,y≠x}(10−c_{xy})`.

Choosing each `y` separately to minimize its contribution gives

`e_x+Σ_{y≠x}min(c_{xy},10−c_{xy})≥18`. (3)

Taking `Y=T∖{x}` and `Y=∅` in the unoptimized count yields,
respectively,

`P_x≥28−e_x=Q_x`, and `P_x≤32+e_x`. (4)

Equation (3) also gives the overlap-deviation bound

`Σ_{y≠x}|c_{xy}−5|≤e_x+2≤14`. (5)

Because every vertex of `R_x` has total degree at most eight,
`Σ_{R_x}d≤56`. Its `D`-degree sum is
`2e_x+Q_x=28+e_x`, and its `T`-degree sum is
`50−P_x`. Hence

`P_x≥22+e_x`. (6)

In particular, (4) and (6) imply the per-vertex necessary range

`max(28−e_x,22+e_x)≤P_x≤32+e_x`, so `P_x≥25`. (7)

Equality in (6) requires every vertex of `R_x` to have degree
eight. Equality in (2)'s Mantel bound requires
`G[R_x]≅K_{3,4}`.

## Restrictions from independent sets

For any independent `A⊆D`, color `T∪A` red and
`D∖A` blue. The monochromatic count is
`28+Σ_A(a−δ)`, giving

`Σ_A(δ−a)≤10`. (8)

Coloring only `A` red gives `78−Σ_A d` monochromatic
edges, so

`Σ_A d≤60`. (9)

Let `H={z∈D:a(z)≥3}` and `L=D∖H`, with `ℓ=|L|`.
The `D`-edge endpoint bound makes `H` independent.
Color `H` red and `T∪L` blue. This leaves
`Σ_L a+e_D(L)` monochromatic edges. Since `a≤2` on
`L` and `e_D(L)≤⌊ℓ²/4⌋`, we have

`18≤2ℓ+⌊ℓ²/4⌋`, hence `ℓ≥6` and `|H|≤11`. (10)

These are necessary restrictions only. No graph contradiction
has been derived for `p=5, M=0`; it remains an open 78-edge
degree pattern in this paper analysis.
