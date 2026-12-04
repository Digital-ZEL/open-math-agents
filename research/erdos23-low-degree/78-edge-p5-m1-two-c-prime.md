# Erdős 23, 78 edges: excluding exactly two compensating vertices

Paper research note, 2026-12-04 UTC. This continues the
[`p=5, |M|=1` partial note](78-edge-p5-m1-partial.md). An exact Claude
Opus 5.5 response proposed the cut below; its counting identity and all
four integer cases were checked independently. It excludes only
`|C′|=2`. No Lean or hosted checker verdict exists.

Assume a triangle-free graph `G` on 22 vertices with 78 edges, maximum
degree 10, and every two-coloring leaving at least 18 monochromatic edges.
Let its six high-degree vertices be the independent set `S=T∪{m}`, with
five degree-10 vertices `T` and one degree-9 vertex `m`. The remaining
16 vertices form `D` with 19 internal edges. For `x∈D`, write
`a=|N(x)∩T|`, `μ=[xm∈E]`, `τ=a+μ`, `δ=d_D(x)`, `d=τ+δ`, and `e=d-6`.
The checked potential is

`Ψ=Σ_D(a-3)e≤-3`. (1)

A vertex is *tight* if `δ=τ+1`. Two nonadjacent tight vertices give a
17-monochromatic-edge cut, so there are at most two and, if two, they
are adjacent. Put `C′={x∈D:a≥4,d≤5}`. Each `C′` vertex has negative
`Ψ` mass one or two. The only other negative term is a tight vertex of
type `(a,μ,δ,d)=(2,1,4,7)`; at most one such vertex exists because two
would share `m` and could not be adjacent. Let `b∈{0,1}` record its
presence, `W_C` be the total `C′` mass, and `P_+` the total positive
`Ψ` mass. Equation (1) says

`W_C≥3+P_+-b`. (2)

Suppose `|C′|=2`. Then `W_C≤4`, so `P_+≤1+b≤2`.

## The low-side count and cut

Let `H={a≥3}`, `L={a≤2}`, `Y=L∩N(m)`, and `L₀=L∖Y`. The set `H` is
independent because adjacent `D` vertices have disjoint `T`
neighborhoods and `3+3>5`. The set `Y` is independent because it lies
in `N(m)`.

Every `L₀` vertex contributes positively to `Ψ`:

| `(a,μ)` | `δ` bound from `δ≤τ+1` | minimum positive mass |
|---|---:|---:|
| `(2,0)` | `δ≤3` | `4-δ≥1` |
| `(1,0)` | `δ≤2` | `≥6` |
| `(0,0)` | `δ≤1` | `≥15` |

Because `P_+≤2`, there are at most two `L₀` vertices, and two would
both have `(a,μ,δ,d)=(2,0,3,5)`. Both would be tight. Equation (2)
would then require `b=1`, producing three tight vertices, impossible.
Hence `L₀` is empty or consists of one vertex `x` of type
`(2,0,3,5)` or `(2,0,2,4)`. The latter has positive mass two and
requires `b=1` by (2).

Counting `D` edges from `L` gives
`Σ_Lδ=19+e_D(L)`. Since `Y` is independent and `L₀` has at most
one vertex, `e_D(L)=e_D(x,Y)` when `x` exists. Substituting
`δ(x)=e_D(x,Y)+e_D(x,H)` yields

`Σ_Yδ=19-e_D(x,H)`, (3)

with `e_D(x,H)=0` when `L₀` is empty. In particular, the left side is
at least `19-δ(x)`.

The full cut condition from the earlier note, applied to `X=D∖Y`, is

`Σ_Yδ ≤ 1+Σ_{s∈S}min(|N(s)∩X|,|N(s)∩Y|)`.

For `m`, the minimum is at most `9-|Y|`; for each `t∈T`, it is at most
`|N(t)∩Y|`. Thus, because every `Y` vertex has `a≤2`, the cut implies

`Σ_Yδ≤10+Σ_Y(a-1)≤10+|Y|`. (4)

## Four exhaustive cases

1. **`L₀=∅`.** Equations (3) and (4) give
   `19≤10+Σ_Y(a-1)≤10+|Y|`. Since `Y⊆N(m)` and `d(m)=9`, we must
   have `|Y|=9` and every `Y` vertex has `a=2`. But then
   `Σ_Yδ=19`, so `Σ_Y(3-δ)=27-19=8`. Each such vertex's `Ψ` term
   is `3-δ`; at most one term is negative, namely the tight vertex
   counted by `b`. Hence `P_+≥8+b`, contradicting `P_+≤2`.

2. **`L₀={x}`, `x=(2,0,3,5)`, `b=0`.** Vertex `x` uses one unit of
   positive mass. Equation (2) forces `P_+=1`, so every `Y` vertex
   has `(a,μ,δ,d)=(2,1,3,6)`. Writing `y=|Y|`, equation (3) gives
   `3y∈[16,19]`, hence `y=6`. Equation (4) gives `18≤10+6=16`,
   a contradiction.

3. **`L₀={x}`, `x=(2,0,3,5)`, `b=1`.** There is one tight
   `(2,1,4,7)` vertex in `Y`; the remaining positive-mass allowance
   is at most one. Thus other `Y` vertices have `(2,1,3,6)`, except
   possibly one `(2,1,2,5)` vertex. Let `ε∈{0,1}` mark that exception
   and `y=|Y|`. Then `Σ_Yδ=3y+1-ε`. Equation (4) gives
   `2y≤9+ε`, while (3) gives `3y+1-ε≥16`. For `ε=0` these require
   `y≤4` and `y≥5`; for `ε=1`, `y≤5` and `y≥6`.

4. **`L₀={x}`, `x=(2,0,2,4)`, `b=1`.** Vertex `x` uses all
   positive mass, so `Y` consists of one tight `(2,1,4,7)` vertex
   and otherwise `(2,1,3,6)` vertices. Hence `Σ_Yδ=3y+1`.
   Equation (4) gives `y≤4`, whereas (3) gives `3y+1≥17`, hence
   `y≥6`.

These cases exhaust `|C′|=2`; positive mass on `H` would only reduce
the allowance for `L` and `Y`. Therefore exactly two compensating
vertices are impossible. Together with the one-vertex exclusion, this
leaves **`|C′|≥3`** in this degree pattern. No 17-edge coloring has
been constructed for that remaining branch, and the full 78-edge case
is still open.
