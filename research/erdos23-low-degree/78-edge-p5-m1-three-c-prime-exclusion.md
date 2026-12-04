# Erdős 23, 78 edges: excluding exactly three compensating vertices

Paper research note, 2026-12-04 UTC. This continues the
[`p=5, |M|=1` reduction](78-edge-p5-m1-partial.md), the
[`|C′|=2` exclusion](78-edge-p5-m1-two-c-prime.md), and the
[`|C′|=3` preliminary count](78-edge-p5-m1-three-c-prime-partial.md).
The argument below excludes **only** `|C′|=3` under their stated graph
hypotheses. An exact Opus 5.5 skeptical review found the local steps
sound relative to the inherited premises and identified one missing
justification, supplied below. This remains a paper argument, not a
Lean theorem or a hosted checker verdict. The `|C′|≥4` branch and the
full Erdős 23 problem remain open.

Assume a triangle-free graph on 22 vertices with 78 edges, maximum
degree 10, and at least 18 monochromatic edges in every two-coloring.
The independent high-degree set is `S=T∪{m}` with five degree-10
vertices `T` and one degree-9 vertex `m`. Put `D=V∖S`; it has 16
vertices, 19 internal edges, 50 incidences with `T`, and nine with `m`.
For `x∈D`, let `a=|N(x)∩T|`, `μ=[xm∈E]`, `τ=a+μ`, and `δ=d_D(x)`.
The established coloring consequences are `δ≤τ+1`, at most two tight
vertices (`δ=τ+1`), and that any two tight vertices must be adjacent.
The established potential `Ψ=Σ_D(a-3)(a+μ+δ-6)≤-3` gives

`W_C≥3+P_+-b`,

where `C′={a≥4,a+μ+δ≤5}`, `W_C` is its total negative mass, `P_+`
is total positive mass, and `b∈{0,1}` counts the sole possible other
negative term, a tight `(a,μ,δ)=(2,1,4)` vertex. Assume `|C′|=3`.
Each `C′` weight is at most two, so `P_+≤3+b≤4`.

## Every low-side vertex meets two vertices of `T`

Let `H={a≥3}`, `L={a≤2}`, `Y=L∩N(m)`, and `L₀=L∖Y`.
The preceding count proves `1≤q:=|L₀|≤2`; every `L₀` vertex has
`(a,μ)=(2,0)`, `δ≤3`, and positive mass `4-δ`.

A `Y` vertex with `a=0` has positive mass at least nine, impossible.
Suppose some `y₀∈Y` has `a=1`. Its positive mass is
`2(4-δ(y₀))≥2`. Because `L₀` is nonempty, a value above two would
exceed `P_+≤4`; hence `δ(y₀)=3` and `y₀` is tight. The exceptional
negative vertex counted by `b` would also be tight and adjacent to
`m`; it could not be adjacent to `y₀` without a triangle. Thus `b=0`
and `P_+≤3`. The two units from `y₀` and at least one from `L₀`
consume the allowance. Consequently `L₀={x}` with `δ(x)=3`, and
every other `Y` vertex has `a=2,δ=3`. Write `y=|Y|`. Then
`Σ_Yδ=3y`.

The exact edge identity from the preceding note is
`Σ_Yδ=19-e_D(H,L₀)-e_D(L₀)`. Here `L₀={x}`, so
`e_D(H,L₀)≤δ(x)=3` and `Σ_Yδ≥16`. Color `Y∪T` against
`(D∖Y)∪{m}`. Its monochromatic-edge count is
`Σ_Y a+(19-Σ_Yδ)+(9-y)`. Requiring at least 18 gives the cut
`Σ_Yδ≤10+Σ_Y(a-1)`. With one `a=1` vertex and the others `a=2`,
this is at most `9+y`. Hence `3y≥16` forces `y≥6`, while
`3y≤9+y` forces `y≤4`, a contradiction.

Thus every vertex of `L` has `a=2`. Any vertex with `a≥4` is
`D`-isolated: a `D` neighbor would need a disjoint `T` neighborhood
of size at most one, but every vertex of `D` now has `a≥2`.

## Degree and edge capacities

The three `C′` vertices therefore have types `(a,μ,δ)=(4,0,0)`,
`(4,1,0)`, or `(5,0,0)`. Let their respective counts be `u,v,w`,
so `u+v+w=3`. Let `f` count the other `a≥4` vertices, necessarily
the neutral type `(5,1,0)`. Let `r` count the remaining `a=3`
vertices, `l=|L|=y+q`, and `r_μ` count the `a=3` vertices meeting
`m`. The vertex, `T`-incidence and `m`-incidence counts give

`l=1+w+2f`, `r=12-w-3f`, `r_μ=8-v-w-3f+q`. (1)

The set `H` is independent, and its vertices with `a≥4` are
`D`-isolated. Thus all 19 `D` edges either join the `a=3` class
`R` to `L` or lie within `L`. Put `e_L=e_D(L)`. Every `L`-internal
edge meets `L₀`, since `Y⊆N(m)` is independent. Hence
`e_L≤Σ_{L₀}δ≤3q` and `Σ_Lδ=19+e_L`.

Every `L` vertex has `δ≤3`, except at most one `Y` vertex can have
`δ=4`. If `l≤5`, then `Σ_Lδ≤3l+1<19`, impossible. If `l=6`, the
same bound and `Σ_Lδ=19+e_L` force `e_L=0`, one tight `Y` vertex,
and every `L₀` vertex tight. For `q=2` this gives at least three
tight vertices. For `q=1` the two tight vertices are nonadjacent
because `e_L=0`. Both contradict the tightness rule. Therefore
`l≥7`.

An `a=3` vertex has `δ≤4+μ`, and at most one of the `r` such
vertices can be tight because they belong to the independent set
`H`. Therefore `Σ_Rδ≤3r+r_μ+1`. Counting the 19 `D` edges yields

`19≤3r+r_μ+1+3q=45-4w-12f-v+4q`,

or `4w+12f+v-4q≤26`. (2)

From `l≥7` and (1), `w+2f≥6`. Since `w≤3`, this forces `f≥2`.
If `f≥3`, the left side of (2) is at least `36-8=28`, impossible.
Thus `f=2` and `w≥2`. If `q=1`, the left side is at least
`8+24-4=28`, impossible. Thus `q=2`, and (2) gives
`4w+v≤10`, so `w=2`. Since `u+v+w=3`, this also gives
`v∈{0,1}`. Equation (1) now fixes

`l=7`, `y=5`, `r=4`, and `r_μ=2-v`. (3)

Put `A=e_D(R,L₀)` and `B=e_D(L₀)`. The split cut for `Y`, whose
five vertices all have `a=2`, gives `Σ_Yδ≤10+5=15`.
The exact edge identity says `Σ_Yδ=19-A-B`, so `A+B≥4`.
Counting degrees at `L₀` gives
`e_L=Σ_{L₀}δ-A-B≤6-4=2`.
But (3) gives `Σ_Rδ≤3·4+(2-v)+1=15-v`. Consequently

`19=e_D(D)=Σ_Rδ+e_L≤(15-v)+2≤17`, a contradiction.

Therefore `|C′|=3` is impossible in this degree pattern. Together
with the earlier one- and two-vertex exclusions, its remaining
necessary branch is **`|C′|≥4`**. This note makes no claim about
the other 78-edge degree patterns or the full Erdős 23 theorem.
