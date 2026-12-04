# Erdős 23, 78 edges: six compensators with all low vertices at `a=2`

Paper research note, 2026-12-04 UTC. This excludes **the `|C′|=6`
branch in which every low vertex meets exactly two degree-10 vertices**.
It uses the [general reduction](78-edge-p5-m1-partial.md) and the
potential and split cut recorded in the
[six-compensator low-side note](78-edge-p5-m1-six-c-prime-low-side.md).
An exact Claude Opus 5.5 skeptical referee recomputed the counts and
found no omitted necessary row, conditional on those paper premises.
The [independent integer audit](check-e78-p5-k6-all-a2.py) returns
the same row. No Lean or hosted checker verdict is claimed; a single
`a=1` vertex may still survive, and the full theorem remains open.

Let `G` be triangle-free on 22 vertices with 78 edges and at least
18 monochromatic edges in every two-coloring. Its independent high
set `S=T∪{m}` has five degree-10 vertices `T` and one degree-9
vertex `m`. Put `D=V∖S`; then `|D|=16`, `e(D)=19`,
`Σ_D a=50`, and `Σ_D μ=9`, with
`a=|N(x)∩T|`, `μ=[xm∈E]`, `τ=a+μ`, and `δ=d_D(x)`.
Every vertex satisfies `δ≤τ+1`; tight vertices (`δ=τ+1`)
form a clique of size at most two. `H={a≥3}` and
`Y={a≤2,μ=1}` are independent. The potential bound for
`|C′|=6` is `P_+≤9+b`, where `b∈{0,1}` marks a tight
`(2,1,4)` vertex.

Assume every vertex with `a≤2` has `a=2`. Then all `a≥4`
vertices are `D`-isolated: a `D` neighbor of an `a=4`
vertex would have `a≤1`, and one of an `a=5` vertex
would have `a=0`. Let `u,v,w` count the six `C′`
vertices of types `(4,0,0)`, `(4,1,0)`, `(5,0,0)`,
respectively; let `f` count neutral `(5,1,0)` vertices.
Thus `u+v+w=6`. Write `L={a=2}`, `R={a=3}`,
`L₀={a=2,μ=0}`, and put `l=|L|`, `r=|R|`,
`q=|L₀|`, `y=|Y|=l−q`. Let `r_μ` count `R`
vertices adjacent to `m`. Vertex, `T`-incidence,
and `m`-incidence counts yield

`l=4+w+2f`, `r=6−w−3f`, `r_μ=5−v−w−3f+q`. (1)

## Bounding the low side

If `q=0`, then `L=Y`, and every one of the 19 `D`
edges meets `Y`. The split cut `Σ_Yδ≤10+y` forces
`y≥9`; also `y≤d(m)=9`, so `l=y=9`. The
`m`-incidence equation `y+v+f+r_μ=9` gives
`v=f=r_μ=0`. Equation (1) then gives `w=5`,
`r=1`, `u=1`. All `a≥4` vertices are isolated,
so the single `(a,μ)=(3,0)` vertex would have to
carry all 19 `D` edges. But its degree is at most
`τ+1=4`. Therefore `q≥1`.

Let `t₀` count tight `L₀` vertices. Each `L₀`
vertex has potential mass `4−δ`, with `δ≤3`.
Its mass is at least two unless tight, so their
total mass is at least `2q−t₀`. The potential
allowance and the tight-vertex bound `t₀+b≤2`
give `2q≤9+b+t₀≤11`, hence

`1≤q≤5`. (2)

All `D` edges join `R` to `L` or lie inside `L`.
Set `e_L=e_D(L)`. Then `Σ_Lδ=19+e_L≤3l+b`.
The inequality rules out `l≤5`. If `l=6`, equality
forces `b=1`, `e_L=0`, and every `L₀` vertex tight.
As `q≥1`, the tight `L₀` vertex and tight `Y`
vertex would be nonadjacent, contrary to the tight-clique
rule. Thus `l≥7`, or

`w+2f≥3`. (3)

## The unique necessary row

At most one vertex of the independent set `R` is tight,
so `Σ_Rδ≤3r+r_μ+1`. Put `σ=Σ_{L₀}δ`,
`A=e_D(R,L₀)`, and `B=e_D(L₀)`.
The exact edge identity and `Y` split cut give

`Σ_Yδ=19−A−B≤10+y`, so `A+B≥9−y`.

Every `L`-internal edge meets `L₀` and
`e_L=σ−A−B≤3q+y−9`. Hence

`19=Σ_Rδ+e_L≤3r+r_μ+1+3q+y−9`.

Substituting (1) and `y=l−q` gives

`3w+10f+v≤3q`. (4)

Since `q≤5`, equation (4) excludes `f≥2`.
Also `r_μ≤r` is exactly `q≤1+v`. If `f=1`,
equation (3) gives `w≥1`; equation (4) then
forces `w=1`, `v≤2`, while `q≤1+v`
and equation (4) require `v≥5`. Thus `f=0`.
Now `w≥3`. For `w=4`, `5`, or `6`, `v≤6−w`
and `q≤1+v` contradict (4). For `w=3`,
equations (4) and `q≤1+v` force
`v=3`, `q=4`, and `u=0`. The sole necessary row is

| `f` | `u` | `v` | `w` | `q` | `l` | `y` | `r` | `r_μ` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 3 | 3 | 4 | 7 | 3 | 3 | 3 |

Here every `R` and every `Y` vertex meets `m`.
An `R`–`Y` edge would make a triangle, so there are none.
The `a≥4` vertices are isolated, and `R` and `Y` are
independent. Thus all 19 `D` edges meet `L₀`, forcing
`σ≥19`. But `σ≤3q=12`, a contradiction.

Consequently `|C′|=6` can survive this degree pattern only
if **exactly one low vertex has `a=1`**. The earlier
low-side note excludes `a=0` and allows at most one
`a=1`, but does not yet exclude its remaining types.

A [subsequent paper proof](78-edge-p5-m1-six-c-prime-exclusion.md)
excludes the unique-`a=1` branch as well. It has no Lean
or hosted checker verdict.
