# Erdős 23, 78 edges: excluding exactly five compensating vertices

Paper research note, 2026-12-04 UTC. This excludes **exactly**
`|C′|=5` in the degree pattern with five degree-10 vertices and one
degree-9 vertex. It uses the [general reduction](78-edge-p5-m1-partial.md)
and the [five-compensator low-side lemma](78-edge-p5-m1-five-c-prime-low-side.md).
An exact Claude Opus 5.5 skeptical referee found no invalid count or
case in the argument below, conditional on those inherited paper premises.
Codex checked the algebra and an independent integer enumeration of
the necessary rows. This is **not** a Lean proof or hosted checker verdict,
and it does not settle other compensator sizes, other degree patterns,
or the full Erdős 23 theorem.

Let `G` be triangle-free on 22 vertices with 78 edges and assume every
two-coloring leaves at least 18 monochromatic edges. Its independent
high-degree set is `S=T∪{m}`, where the five vertices of `T` have
degree 10 and `m` has degree nine. Put `D=V∖S`; then `|D|=16`,
`e(D)=19`, `Σ_D a=50`, and `Σ_D μ=9`, where for `x∈D`,
`a=|N(x)∩T|`, `μ=[xm∈E]`, `τ=a+μ`, and `δ=d_D(x)`.
Every vertex has `δ≤τ+1`. Tight vertices, with `δ=τ+1`,
form a clique of size at most two. `H={a≥3}` and
`Y={a≤2,μ=1}` are independent.

The shifted potential `Ψ=Σ_D(a−3)(a+μ+δ−6)≤−3` gives
`W_C≥3+P_+−b`, with `C′={a≥4,a+μ+δ≤5}`, `W_C` its
total negative weight, `P_+` total positive mass, and
`b∈{0,1}` the count of tight `(a,μ,δ)=(2,1,4)` vertices.
Assume `|C′|=5`. Since each has weight at most two,
`P_+≤7+b`.

## Types and incidence counts

The preceding low-side lemma proves that every vertex with `a≤2`
actually has `a=2`. Thus every `a≥4` vertex is `D`-isolated:
its `D` neighbor would need at most one `T` neighbor if `a=4`,
or none if `a=5`. The five `C′` types are therefore
`(4,0,0)`, `(4,1,0)`, and `(5,0,0)`; other `a≥4`
vertices have neutral type `(5,1,0)`.

Let `u,v,w` count those three `C′` types in order, so
`u+v+w=5`, and let `f` count the neutral `(5,1,0)` vertices.
Write `L={a=2}`, `R={a=3}`, `L₀={a=2,μ=0}`, and put
`l=|L|`, `r=|R|`, `q=|L₀|`, `y=|Y|=l−q`.
Let `r_μ` count `R` vertices adjacent to `m`.
Vertex, `T`-incidence, and `m`-incidence counts yield

`l=3+w+2f`, `r=8−w−3f`, `r_μ=6−v−w−3f+q`. (1)

Each `L₀` vertex has positive mass `4−δ≥1` and
`δ≤3`. If `q=0`, then `L=Y`, so `H` and `Y` are both
independent and all 19 `D` edges meet `Y`. The split cut
`Σ_Yδ≤10+y` gives `y≥9`; since `y≤d(m)=9`, we have
`y=9`. But `Σ_Y(3−δ)=27−19=8`, so
`P_+≥8+b>7+b`. Thus `q≥1`.

Let `t₀` count tight `L₀` vertices and put
`σ=Σ_{L₀}δ`. Their positive mass is at least
`2q−t₀`, since `σ≤2q+t₀`. The potential allowance
and `t₀+b≤2` give `2q≤7+b+t₀≤9`, so

`1≤q≤4`. (2)

## Edge capacity and three necessary rows

All `D` edges join `R` to `L` or lie inside `L`.
Let `e_L=e_D(L)`; then
`Σ_Lδ=19+e_L≤3l+b`. If `l≤5`, this is impossible.
If `l=6`, equality forces `b=1`, `e_L=0`, and every
`L₀` vertex tight. As `q≥1`, a tight `L₀` vertex
and the tight `Y` vertex would be nonadjacent, contrary to
the tight-clique rule. Hence `l≥7`, or

`w+2f≥4`. (3)

At most one vertex of the independent set `R` is tight, so
`Σ_Rδ≤3r+r_μ+1`. Set `A=e_D(R,L₀)` and
`B=e_D(L₀)`. The exact edge identity and split cut give

`Σ_Yδ=19−A−B≤10+y`, hence `A+B≥9−y`.

Every `L`-internal edge meets `L₀`, and
`e_L=σ−A−B≤3q+y−9`. Therefore

`19=Σ_Rδ+e_L≤3r+r_μ+1+3q+y−9`.

Substituting (1) and `y=l−q` gives

`3w+10f+v−3q≤6`. (4)

Since `q≤4`, equation (4) excludes `f≥2`. If `f=1`,
equation (3) gives `w≥2`; equation (4) forces
`w=2`, `q=4`, `v≤2`, and `r_μ≤r` forces `v≥2`.
If `f=0`, then `w≥4`. For `w=5`, `v=0` and
equation (4) gives `q≥3`, whereas `r_μ=1+q>r=3`.
For `w=4`, `v∈{0,1}`, and equations (4) and
`r_μ≤r` leave two possibilities. The complete necessary
rows are:

| `f` | `u` | `v` | `w` | `q` | `l` | `y` | `r` | `r_μ` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 1 | 0 | 4 | 2 | 7 | 5 | 4 | 4 |
| 0 | 0 | 1 | 4 | 3 | 7 | 4 | 4 | 4 |
| 1 | 1 | 2 | 2 | 4 | 7 | 3 | 3 | 3 |

The [independent integer audit](check-e78-p5-k5-counts.py)
enumerates these necessary constraints and returns exactly these
rows. It does not test graph realizability.

In every row, `r_μ=r`: every `R` vertex meets `m`.
Every `Y` vertex meets `m` by definition, so an `R`–`Y`
edge would make a triangle. No such edge exists. The `a≥4`
vertices are isolated, and `R` and `Y` are independent.
Thus **every one of the 19 `D` edges meets `L₀`**.
Consequently `σ≥19`, but `σ≤3q≤12` by (2).
This contradiction excludes exactly `|C′|=5` under the
stated degree pattern.

Combined with the earlier paper exclusions for `|C′|=1,2,3,4`,
the remaining necessary branch of this pattern is `|C′|≥6`.
No result for that branch or for the full theorem is claimed.
