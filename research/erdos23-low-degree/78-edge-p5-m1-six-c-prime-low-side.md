# Erdős 23, 78 edges: partial low-side restrictions with six compensators

Paper and finite-count research note, 2026-12-04 UTC. This continues the
[`p=5, |M|=1` reduction](78-edge-p5-m1-partial.md) after the
[`|C′|=5` paper exclusion](78-edge-p5-m1-five-c-prime-exclusion.md).
It concerns **exactly `|C′|=6`** and proves that no vertex
has zero degree-10 neighbors, at most one vertex has exactly one,
and that vertex cannot have type `(1,0,1)`.
The six-compensator graph case remains open. Exact Claude Opus 5.5
reviewed the zero-neighbor proof and proposed the necessary inequality
below; Codex checked its algebra and enumerated its low-side integer
types. There is no Lean or hosted checker verdict.

Assume a triangle-free graph on 22 vertices with 78 edges and at
least 18 monochromatic edges in every two-coloring. Its independent
high-degree set `S=T∪{m}` consists of five degree-10 vertices `T`
and one degree-9 vertex `m`. Put `D=V∖S`; then `|D|=16` and
`e(D)=19`. For `x∈D`, write `a=|N(x)∩T|`,
`μ=[xm∈E]`, `τ=a+μ`, and `δ=d_D(x)`.
Every vertex has `δ≤τ+1`; tight vertices form a clique of size
at most two. `H={a≥3}` and `Y={a≤2,μ=1}` are independent.
The shifted potential `Ψ=Σ_D(a−3)(a+μ+δ−6)≤−3` yields
`W_C≥3+P_+−b`, where `C′={a≥4,a+μ+δ≤5}`,
every `C′` vertex has weight at most two, `P_+` is total
positive potential mass, and `b∈{0,1}` counts a tight
`(a,μ,δ)=(2,1,4)` vertex. With `|C′|=6`,

`P_+≤9+b≤10`. (1)

## Excluding `a=0`

If `a=0,μ=0`, then `δ≤1` and the positive mass is
`18−3δ≥15`, contrary to (1). If `a=0,μ=1`, then
`δ≤2` and the mass is `15−3δ≥9`. It must have
`δ=2`, mass nine, and be tight. Since this vertex lies
in the independent set `Y`, no other `Y` vertex can be
tight; in particular `b=0`. Equation (1) is exhausted.

Every other low vertex must have zero positive mass.
Every `L₀={a≤2,μ=0}` vertex has positive mass, as does
every `Y` vertex with `a=1`. An `a=2` vertex in `Y`
has zero mass only when `δ=3`; `δ=4` would be the
excluded `b` vertex. Thus `L₀` is empty, and `Y`
consists of the one `(0,1,2)` vertex and some number
`y₂` of `(2,1,3)` vertices. Since `H` and `Y` are
independent, all 19 `D` edges meet `Y`. Their degree
sum would be `2+3y₂=19`, impossible for integer `y₂`.
Therefore **every `D` vertex has `a≥1`**.

## At most one `a=1` vertex

Let `Y₁={a=1,μ=1}`, `Y₂={a=2,μ=1}`, and put
`y₂=|Y₂|`, `s₁=Σ_{Y₁}δ`, `s₂=Σ_{Y₂}δ`.
Write `M₁`, `M₂`, `M₀` for their positive masses on
`Y₁`, `Y₂`, and `L₀`, respectively, and put
`σ=Σ_{L₀}δ`, `E₀=e_D(H,L₀)+e_D(L₀)`.
The exact edge identity and the `Y` split cut are

`s₁+s₂=19−E₀`, `s₁+s₂≤10+y₂`. (2)

Since `M₂=3y₂−s₂+b`, eliminating `y₂` from (2) gives

`8+s₁+b≤2E₀+M₂`. (3)

Now `E₀≤σ`, while `M₀+M₁+M₂≤9+b` by (1).
Therefore

`s₁+M₁≤1+2σ−M₀`, or equivalently

`Σ_{x∈Y₁}(m(x)+δ(x))≤1+Σ_{x∈L₀}(2δ(x)−m(x))`, (4)

where `m(x)` is the positive potential mass of a low vertex.
No other graph-level assumption is used in (4).

The [finite necessary-count audit](check-e78-p5-k6-low-side.py)
enumerates all `L₀` and `Y₁` types with `a≥1`, subject to
their degree caps, total positive mass `≤9+b`, at most two
tight vertices, at most one tight `Y` vertex including `b`,
and inequality (4). It finds 56 necessary low-side multisets
when `b=0` and 40 when `b=1`. In both lists the maximum
number of `a=1` vertices is one. The script does not impose
all incidence counts or construct graphs, so these are only
necessary rows. Consequently **at most one `D` vertex has `a=1`**
when `|C′|=6`.

## Excluding `(a,μ,δ)=(1,0,1)`

Suppose the one possible `a=1` vertex `v` has type
`(1,0,1)`. Its positive mass is eight and its summand
on the right of (4) is `2δ−m=−6`. There is no `Y₁`
vertex. Equation (4) requires the other `L₀` vertices
to contribute at least five. Only `w=(2,0,3)` can supply
five within the remaining positive-mass allowance `1+b`.
Two such vertices would be tight alongside the `b` vertex
when `b=1`, violating the two-tight-vertex bound; when
`b=0`, the mass allowance permits only one. No further
`L₀` vertex fits. Thus `L₀={v,w}`, `σ=1+3=4`, and
`M₀=8+1=9`.

The inequalities used to derive (4) now read

`8+b≤2E₀+M₂≤2σ+M₂≤2σ+9+b−M₀=8+b`.

Every inequality is equality. In particular `E₀=σ`.
Writing `A=e_D(H,L₀)`, `B=e_D(L₀)` and
`E=e_D(L₀,Y)`, we have `E₀=A+B` and
`σ=A+2B+E`, so `B=E=0`.

If `b=1`, then `w` and the tight `Y` vertex are the
two tight vertices and must be adjacent. That would give
`E≥1`, a contradiction.

If `b=0`, the nine units of `M₀` exhaust the positive
allowance, so `M₂=0` and every `Y` vertex has type
`(2,1,3)`. The edge identity gives
`3y=Σ_Yδ=19−E₀=15`, hence `y=5`.
There are seven low vertices and nine high vertices.
Since `P_+=9`, the potential bound gives `W_C≥12`;
all six `C′` vertices have weight two. Their only
possible types are `(4,0,0)` and `(5,0,0)`, so none
meets `m`. But `m` has five neighbors in `Y`, none
in `L₀`, and needs four in `H`; only three vertices
of `H` lie outside `C′`. This is impossible.

Thus **the single `a=1` vertex cannot have type
`(1,0,1)`**. This equality-chain proof corrects an
incomplete degree-sum argument in an Opus response;
it is checked on paper but has no Lean or hosted checker verdict.

The remaining `a=1` types, the `a≥2` branch, larger values of
`|C′|`, other degree patterns, and the full theorem remain open.

A [subsequent paper proof](78-edge-p5-m1-six-c-prime-all-a2-exclusion.md)
excludes the `a≥2` branch when `|C′|=6`. Thus any surviving
six-compensator graph in this degree pattern has exactly one
`a=1` vertex. It has no Lean or hosted checker verdict.

A [later paper exclusion](78-edge-p5-m1-six-c-prime-exclusion.md)
also rules out that unique-`a=1` branch. It does not settle
larger compensator sizes or the full theorem.
