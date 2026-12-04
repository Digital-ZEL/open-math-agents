# Erdős 23, 78 edges: excluding exactly six compensating vertices

Paper research note, 2026-12-04 UTC. This excludes **exactly
`|C′|=6`** in the 78-edge pattern with five degree-10 vertices
and one degree-9 vertex. It uses the
[general reduction](78-edge-p5-m1-partial.md), the
[six-compensator low-side restrictions](78-edge-p5-m1-six-c-prime-low-side.md)
excluding `a=0` and allowing at most one `a=1` vertex, and the
[all-`a=2` branch exclusion](78-edge-p5-m1-six-c-prime-all-a2-exclusion.md).
An exact Claude Opus 5.5 skeptical referee recomputed the type
census, incidence identities, cut and both cases below without
finding a gap, conditional on those inherited paper premises.
The [integer audit](check-e78-p5-k6-one-a1.py) independently finds
no necessary count row. This is not a Lean proof or hosted checker
verdict; larger compensator sizes, other degree patterns and the
full Erdős 23 theorem remain open.

Let `G` be triangle-free on 22 vertices with 78 edges and at least
18 monochromatic edges in every two-coloring. Its independent high
set `S=T∪{m}` has five degree-10 vertices `T` and one degree-9
vertex `m`. Put `D=V∖S`; then `|D|=16`, `e(D)=19`,
`Σ_D a=50`, and `Σ_D μ=9`, where for `z∈D`,
`a=|N(z)∩T|`, `μ=[zm∈E]`, `τ=a+μ`, and `δ=d_D(z)`.
Every vertex has `δ≤τ+1`; tight vertices (`δ=τ+1`)
form a clique of size at most two. `H={a≥3}` and
`Y={a≤2,μ=1}` are independent. The split cut is
`Σ_Yδ≤10+Σ_Y(a−1)`: apply the general cut to `X=Y`,
bound each `T` term by its incidence in `Y`, and the `m`
term by `9−|Y|`.

The earlier six-compensator notes leave only the possibility of
**one** vertex `x` with `a(x)=1`. Put
`μ_x=μ(x)∈{0,1}` and `δ_x=δ(x)≤2+μ_x`.
Every other low vertex has `a=2`.

## High types and incidence counts

By triangle-freeness, endpoints of a `D` edge have disjoint
`T`-neighborhoods. Thus an `a=4` vertex can meet only `x`,
and an `a=5` vertex is `D`-isolated. The six `C′` types are

| Count | `(a,μ,δ)` |
|---|---|
| `u` | `(4,0,0)` |
| `v` | `(4,1,0)` |
| `t` | `(4,0,1)` |
| `w` | `(5,0,0)` |

Hence `u+v+t+w=6`. The other `a≥4` vertices are neutral
types `g=(4,1,1)` and `f=(5,1,0)`; the symbols `g,f`
denote their counts. Every `t` or `g` vertex meets `x`, so
`t+g≤δ_x`. If `μ_x=1`, then `g=0`, since a `g` vertex
and `x` would share neighbor `m`.

Let `l` count `a=2` vertices, `r` count `a=3` vertices,
`q` count `(a,μ)=(2,0)` vertices, and `y₂=l−q`.
Let `r_μ` count `a=3` vertices adjacent to `m`.
The vertex count and `T`- and `m`-incidence sums give

`l=2+w+g+2f`, `r=7−w−2g−3f`,
`r_μ=7−μ_x−v−w−2g−3f+q`. (1)

In particular `r_μ≤r` implies

`q≤μ_x+v`. (2)

Every `D` edge meets `L={x}∪{a=2}`, because `H`
is independent. Put `e_L=e_D(L)` and let `b∈{0,1}`
mark a tight `(2,1,4)` vertex. Then
`Σ_Lδ=19+e_L≤3l+δ_x+b`.
If `μ_x=0`, `δ_x≤2`; if `μ_x=1,δ_x=3`, then `x`
is tight in the independent set `Y` and `b=0`.
In either case `δ_x+b≤3`. Consequently

`l≥6`, hence `w+g+2f≥4`. (3)

## A common edge-capacity inequality

Put `L₀={a≤2,μ=0}`, `σ=Σ_{L₀}δ`,
`A=e_D(H,L₀)`, and `B=e_D(L₀)`.
The `Y` split cut has `Σ_Y(a−1)=y₂`.
The exact edge identity yields

`Σ_Yδ=19−A−B≤10+y₂`, so `A+B≥9−y₂`.

Since `Y` is independent, `e_L=σ−A−B≤σ+y₂−9`.
The set `R={a=3}` is independent, so at most one `R`
vertex is tight and `Σ_Rδ≤3r+r_μ+1`.
All other high `D` edges are the `t+g` edges incident to
`a=4` vertices. Therefore

`19=Σ_Rδ+(t+g)+e_L
 ≤3r+r_μ+1+t+g+σ+y₂−9`.

Substituting (1) and `y₂=l−q` gives

`3w+6g+10f+v≤3−μ_x+t+σ`. (4)

Let `t₀` count tight `(a,μ)=(2,0)` vertices.
Their degree sum is at most `2q+t₀`.

## The two possibilities for `μ_x`

**If `μ_x=0`:** Now `x∈L₀`, so
`σ≤δ_x+2q+t₀`. From (2), `q≤v`.
Also `t+g≤δ_x≤2` and `t₀≤2`.
Equation (4) implies

`3w+6g+10f+v≤3+2q+t₀+t+δ_x≤9+2v−g`.

By (3), its left side is at least
`3(w+g+2f)+3g+4f+v≥12+3g+4f+v`.
Thus `v≥3+4g+4f`. Yet the `C′` count and (3) give
`v≤6−w≤2+g+2f`. These bounds are incompatible.

**If `μ_x=1`:** Now `x∈Y` and `g=0`, so
`σ≤2q+t₀` and (2) gives `q≤v+1`.
We also have `t₀+t≤4`: if `δ_x=3`, then `x`
is tight, so `t₀≤1` and `t≤3`; otherwise
`t₀≤2` and `t≤δ_x≤2`.
Equation (4) now gives

`3w+10f+v≤2+2q+t₀+t≤8+2v`.

By (3), its left side is at least
`3(w+2f)+4f+v≥12+4f+v`, so
`v≥4+4f`. But `u+v+t+w=6` and (3) give
`v≤6−w≤2+2f`. Again the bounds are incompatible.

Thus the unique-`a=1` branch is impossible. Together with
the prior all-`a=2` exclusion, this rules out **exactly
`|C′|=6`** in the stated degree pattern. Subject to the
earlier one- through five-compensator paper exclusions, its
remaining necessary branch is `|C′|≥7`.
