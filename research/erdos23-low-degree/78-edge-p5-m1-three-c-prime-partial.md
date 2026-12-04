# Erdős 23, 78 edges: restricting three compensating vertices

Paper research note, 2026-12-04 UTC. This continues the
[`p=5, |M|=1` reduction](78-edge-p5-m1-partial.md) and its
[`|C′|=2` exclusion](78-edge-p5-m1-two-c-prime.md). The argument below
is a direct counting check. It **does not exclude** `|C′|=3` and has no
Lean or hosted checker verdict.

Assume the same triangle-free 22-vertex graph with 78 edges, maximum
degree 10, and at least 18 monochromatic edges in every two-coloring.
Its independent high-degree set is `S=T∪{m}` with five degree-10
vertices `T` and one degree-9 vertex `m`. The remaining set `D` has
16 vertices and 19 internal edges. For `x∈D`, let
`a=|N(x)∩T|`, `μ=[xm∈E]`, `τ=a+μ`, `δ=d_D(x)`, and `d=τ+δ`.
The established inequalities give `δ≤τ+1`, at most two tight vertices
(`δ=τ+1`), and

`Ψ=Σ_D(a-3)(d-6)≤-3`.

Put `C′={x∈D:a≥4,d≤5}`. Each vertex of `C′` contributes negative
`Ψ` mass one or two. The only other possible negative contribution is
one tight vertex of type `(a,μ,δ,d)=(2,1,4,7)`. Write `b∈{0,1}` for
its presence, `W_C` for total negative mass from `C′`, and `P_+` for
total positive mass. Then `W_C≥3+P_+-b`.

## Low-side restriction when `|C′|=3`

Here `W_C≤6`, hence `P_+≤3+b≤4`. Set
`H={a≥3}`, `L={a≤2}`, `Y=L∩N(m)`, and `L₀=L∖Y`.
An `L₀` vertex with `a≤1` has positive mass at least six:
`δ≤a+1` implies `d≤2a+1`, and `(a-3)(d-6)≥6`.
Thus every `L₀` vertex has `(a,μ)=(2,0)`, `δ≤3`, and positive mass
`4-δ`. Such a vertex is tight exactly when `δ=3`.

If `b=0`, three `L₀` vertices would need at least three units of
positive mass. Attaining three would make all three tight, contrary to
the two-tight-vertex bound; otherwise the mass is at least four, above
`P_+≤3`. If `b=1`, at most one `L₀` vertex can be tight. Three would
therefore cost at least `1+2+2=5`, above `P_+≤4`. Hence `|L₀|≤2`.

In fact `L₀` is nonempty. If it were empty, `L=Y` is independent
because all its vertices meet `m`, while `H` is independent since
adjacent vertices cannot each meet three of the five vertices of `T`.
Every `D` edge then meets `Y`, so `Σ_Yδ=19`. The cut separating `Y`
from `D∖Y` gives

`19≤10+Σ_Y(a-1)≤10+|Y|≤19`.

Equality forces `|Y|=9` and `a=2` for every `Y` vertex. Consequently
`Σ_Y(3-δ)=27-19=8`. These are precisely the `Y` contributions to
`Ψ`; at most one is `-1` and all others are nonnegative. Thus
`P_+≥8+b>4`, a contradiction. Therefore **`1≤|L₀|≤2`**.

For two vertices in `L₀`, the only possible pairs of their internal
degrees are, up to order:

| `b` | possible `(δ₁,δ₂)` | necessary tight adjacency |
|---|---|---|
| `0` | `(3,3)`, `(3,2)` | The two vertices are adjacent in the `(3,3)` case. |
| `1` | `(3,2)`, `(3,1)`, `(2,2)` | The tight `L₀` vertex is adjacent to the tight `(2,1,4,7)` vertex when `δ₁=3`. |

This table uses only the positive-mass allowance; additional positive
mass elsewhere may remove rows. It is a necessary list, not a list of
realizable graphs.

## A cut that remains available

Write `A=e_D(H,L₀)` and `F=e_D(L₀)`. Since `H` and `Y` are
independent, all 19 `D` edges occur in `H-Y`, `H-L₀`, `Y-L₀`, or
inside `L₀`. Counting the edges incident to `Y` gives the exact identity

`Σ_Yδ=19-A-F`.

The general cut inequality, applied to `D∖Y`, bounds the left side by
`10+Σ_Y(a-1)`. Therefore every remaining three-compensator graph must
satisfy

`A+F+Σ_Y(a-1)≥9`.

The one- or two-vertex `L₀` cases and this cut still need a graph-level
exclusion or a coloring with at most 17 monochromatic edges. No full
78-edge or Erdős 23 theorem follows from this note.

A [later paper argument](78-edge-p5-m1-three-c-prime-exclusion.md)
uses these restrictions to exclude `|C′|=3`; that later result is
still not a Lean or hosted checker verdict.
