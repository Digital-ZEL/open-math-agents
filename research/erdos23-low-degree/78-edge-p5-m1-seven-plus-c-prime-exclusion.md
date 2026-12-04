# Erdős 23, 78 edges: excluding seven or more compensators

Paper research note, 2026-12-04 UTC. This excludes `|C′|≥7` in the
78-edge pattern with five degree-10 vertices and one degree-9 vertex.
An exact Claude Opus 5.5 skeptical referee recomputed the type census,
slack and potential sums, charging bound and equality case without
finding a gap, conditional on the premises below. Codex also checked
those steps independently. This is not a Lean proof or hosted checker
verdict. The full Erdős 23 theorem remains open.

Use the notation and necessary facts of the
[general reduction](78-edge-p5-m1-partial.md). Suppose `G` is
triangle-free on 22 vertices with 78 edges and every two-coloring has
at least 18 monochromatic edges. The independent high set
`S=T∪{m}` has five degree-10 vertices in `T` and one degree-9 vertex
`m`. Put `D=V∖S`, so `|D|=16`, `e(D)=19`, and for `x∈D` define
`a=|N(x)∩T|`, `μ=[xm∈E]`, `τ=a+μ`, `δ=d_D(x)`, `d=τ+δ`, and
`s=τ−δ`. Then

`Σ_D a=50`, `Σ_D μ=9`, `Σ_D δ=38`, and `Σ_D s=21`. (1)

Every vertex has `δ≤τ+1`, so `s≥−1`; vertices with `s=−1` are
*tight*. Tight vertices form a clique of size at most two. Every
`D` edge has endpoints with disjoint `T`-neighborhoods. The
potential obeys

`Ψ=Σ_D(a−3)(d−6)≤−3`. (2)

Let `C′={x∈D:a≥4,d≤5}`, let `W_C` be its total negative-potential
magnitude, and let `P₊` be the total positive-potential mass. The
only negative term outside `C′` is a tight `(a,μ,δ)=(2,1,4)`
vertex, of which there is at most one; denote its count by
`b∈{0,1}`. Hence `Ψ=P₊−W_C−b`.

## Eight or more

The four `C′` types are `(5,0,0)`, `(4,0,0)`, `(4,1,0)` and
`(4,0,1)`, with slacks `5,4,5,3`, respectively. Outside `C′`,
at most two vertices have negative slack, each equal to `−1`.
Consequently `Σ_D s≥3|C′|−2`. Equation (1) gives
`|C′|≤⌊23/3⌋=7`. In particular, `|C′|≥8` is impossible.

## Exactly seven: slack and potential

Suppose `|C′|=7`. Let `k₅` count `(5,0,0)` vertices, let
`k₄=7−k₅` count the `a=4` vertices, and let `j_μ` and `j_δ`
count `(4,1,0)` and `(4,0,1)`, respectively. The other
`k₄−j_μ−j_δ` vertices have type `(4,0,0)`. Their slack sum is

`Σ_{C′}s=5k₅+4k₄+j_μ−j_δ=28+k₅+j_μ−j_δ`.

The nine vertices outside `C′` therefore have slack sum
`j_δ−7−k₅−j_μ≥−2`, which yields

`j_δ≥5+k₅+j_μ`. (3)

Also `W_C=14−j_δ−j_μ`; from (2),

`P₊≤11+b−j_δ−j_μ≤6+b≤7`. (4)

No vertex in `D` has `a=0`. Indeed, for `μ=0`, its positive
potential mass is `18−3δ≥15` since `δ≤1`. For `μ=1`, its mass is
`15−3δ≥9` since `δ≤2`. Either exceeds (4).

## Charging the degree-one compensators

Each of the `j_δ` vertices of type `(4,0,1)` has one `D`
neighbor. Disjoint `T`-neighborhoods give that neighbor `a≤1`,
and the preceding paragraph makes `a=1`. Let `A₁` be the set
of distinct such neighbors, and let `c(y)` count the number
attached to `y∈A₁`. Then `Σ_{A₁}c=j_δ` and `c(y)≤δ(y)`.

The possible neighbor types and positive masses are:

| `y` type | `δ` | mass `2(6−d)` |
|---|---:|---:|
| `(1,1,δ)` | `1,2,3` | `6,4,2` |
| `(1,0,δ)` | `1,2` | `8,6` |

Every non-tight `y` has mass at least `2c(y)`. A tight
`(1,0,2)` vertex has mass at least `2c(y)+2`. A tight
`(1,1,3)` vertex has mass `2≥2c(y)−4`, with equality only
when `c(y)=3`. Since all `μ=1` vertices are independent,
there is at most one tight vertex of that type. If `b=1`,
there is none. Thus

`P₊≥Σ_{A₁}mass≥2j_δ−4(1−b)`. (5)

Combining (4) and (5) gives `3j_δ+j_μ+3b≤15`.
Equation (3) then gives `3k₅+4j_μ+3b≤0`. All these
counts are nonnegative, so

`k₅=j_μ=b=0`, `j_δ=5`, `W_C=9`, and `P₊=6`. (6)

There must be a tight `(1,1,3)` vertex `u∈A₁` with
`c(u)=3`. Otherwise (5) is strict: without such a vertex
the mass is at least `2j_δ=10`; with one having `c≤2`,
it is at least `2j_δ−2=8`. Since `δ(u)=3`, all three of
its `D` neighbors are in `C′`:

`N_D(u)⊆C′`. (7)

But (1) and (6) give `Σ_{D∖C′}s=−2`. As each slack is at
least `−1` and there are at most two tight vertices, exactly
two tight vertices lie outside `C′`. One is `u`; let the
other be `w`. The tight-clique rule requires `uw∈E(D)`,
contradicting (7), because no vertex of `C′` is tight.
Hence `|C′|=7` is impossible.

Together with the earlier [one- through six-compensator
paper exclusions](README.md) and the base potential inequality,
which excludes `|C′|=0`, this excludes this **one degree pattern**
on paper. Other degree patterns and the full conjecture remain open.
