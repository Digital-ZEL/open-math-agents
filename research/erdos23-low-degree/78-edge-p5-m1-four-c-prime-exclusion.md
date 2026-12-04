# Erdős 23, 78 edges: excluding exactly four compensating vertices

Paper research note, 2026-12-04 UTC. This continues the
[`|C′|=4` low-side lemma](78-edge-p5-m1-four-c-prime-low-side.md).
It targets **only** the 78-edge pattern with five degree-10 vertices,
one degree-9 vertex, and exactly four compensating vertices. It is
not a Lean theorem or a hosted checker verdict. An exact Opus 5.5
skeptical referee found the local argument sound relative to its
inherited premises and identified one non sequitur, removed below.
The other 78-edge patterns and the full Erdős 23 problem remain open.

Assume a triangle-free graph `G` on 22 vertices with 78 edges, maximum
degree 10, and at least 18 monochromatic edges in every two-coloring.
Let `S=T∪{m}` be its independent high-degree set, where `T` has five
degree-10 vertices and `m` has degree nine. The other 16 vertices form
`D`, with 19 internal edges, 50 incidences with `T`, and nine with `m`.
For `x∈D`, write `a=|N(x)∩T|`, `μ=[xm∈E]`, `τ=a+μ`, and
`δ=d_D(x)`. Every vertex satisfies `δ≤τ+1`; tight vertices
(`δ=τ+1`) form a clique of size at most two.

Assume `|C′|=4`, where `C′={a≥4,a+μ+δ≤5}`. The previous lemma
proves that every vertex with `a≤2` actually has `a=2`, and that
every vertex with `a≥4` is `D`-isolated. Its potential bound gives
`P_+≤5+b`, where `P_+` is total positive
`Ψ=Σ_D(a-3)(a+μ+δ-6)` mass and `b∈{0,1}` is the count of tight
`(a,μ,δ)=(2,1,4)` vertices.

## Counts and tightness bounds

Put `L={a=2}`, `R={a=3}`, `Y=L∩N(m)`, and `L₀=L∖Y`.
Let `q=|L₀|`, `y=|Y|`, `l=|L|`, `r=|R|`, and let `r_μ`
count the `R` vertices adjacent to `m`. The set `R` is independent,
and every `L`-internal edge meets `L₀` because `Y⊆N(m)` is
independent. Write `e_L=e_D(L)` and `σ=Σ_{L₀}δ`.

Every `L₀` vertex has positive potential mass `4-δ≥1`.
To prove that `L₀` is nonempty, suppose `q=0`. Then both
`L=Y` and `R` are independent, so `Σ_Yδ=19`. The split cut
`Σ_Yδ≤10+Σ_Y(a-1)=10+y` forces `y≥9`, while `y≤d(m)=9`.
Then `y=9` and `Σ_Y(3-δ)=27-19=8`. At most one term is
negative, equal to `-1` when `b=1`; therefore `P_+≥8+b>5+b`,
contradicting the potential allowance.

Let `t₀` be the number of tight `L₀` vertices. Their degree sum
obeys `σ≤2q+t₀`, because tight vertices have `δ=3` and the
others have `δ≤2`. Hence their positive mass is
`4q-σ≥2q-t₀`. The potential allowance and total tight count
give

`2q-t₀≤5+b`, `t₀+b≤2`, so `1≤q≤3`. (1)

The 19 `D` edges either join `R` to `L` or lie within `L`, so

`Σ_Lδ=19+e_L`. (2)

Every `L` vertex has `δ≤3`, except at most one vertex in `Y`
can be tight with `δ=4`. Thus `Σ_Lδ≤3l+b`. If `l≤5`, this
is less than 19, contrary to (2). If `l=6`, equations force
`e_L=0`, `b=1`, and every `L₀` vertex tight. With `q≥2` there
would be at least three tight vertices. With `q=1` the tight
`L₀` vertex and the tight `Y` vertex are nonadjacent because
`e_L=0`. Both violate the tightness rule. Therefore

`l≥7`. (3)

Classify the `a≥4` vertices. Let `u,v,w` count the four `C′`
types `(a,μ,δ)=(4,0,0),(4,1,0),(5,0,0)`, respectively, so
`u+v+w=4`. Let `f` count the remaining `a≥4` vertices, all of
neutral type `(5,1,0)`. Vertex, `T`-incidence, and `m`-incidence
counts give

`l=2+w+2f`, `r=10-w-3f`, `r_μ=7-v-w-3f+q`. (4)

At most one vertex in the independent set `R` is tight. Hence
`Σ_Rδ≤3r+r_μ+1`. Every `L`-internal edge meets `L₀`, so
`e_L≤σ≤3q`. We also use a sharper bound from the `Y` split
cut and exact edge identity. Set `A=e_D(R,L₀)` and
`B=e_D(L₀)`. Because the `a≥4` vertices are `D`-isolated,

`Σ_Yδ=19-A-B≤10+y`, so `A+B≥9-y`.

Counting degree at `L₀` gives
`e_L=σ-A-B≤3q+y-9`. Therefore

`19=Σ_Rδ+e_L≤3r+r_μ+1+3q+y-9`.

Substituting (4) and `y=l-q` yields

`3w+10f+v-3q≤12`. (5)

By (3) and (4), `w+2f≥5`. Since `w≤4`, this forces `f≥1`.
If `f=2`, then `w≥1` and the left side of (5) is at least
`10·2+3·1-3·3=14>12`. If `f≥3`, its left side is at least
`10·3-3·3=21>12`. Thus `f=1` and `w≥3`.
If `w=4`, the left side is at least `3·4+10-3·3=13`,
also impossible. Thus `w=3`, and (5) gives
`19+v-3q≤12`. Since `q≤3`, this forces `q=3`.
Also `u+v+w=4` gives `v∈{0,1}`. The remaining counts are

`l=7`, `y=4`, `r=4`, `r_μ=4-v`. (6)

The `R` degree cap now gives `Σ_Rδ≤3·4+(4-v)+1=17-v`,
so `e_L=19-Σ_Rδ≥2+v≥2`. But the total tight count gives
`t₀≤2-b` and hence `σ≤2q+t₀≤8-b`. The four `Y` vertices
have total degree at most `3y+b=12+b`. Equation (2) then gives

`19+e_L=Σ_Lδ=σ+Σ_Yδ≤(8-b)+(12+b)=20`,

so `e_L≤1`. This contradicts `e_L≥2`.

Therefore `|C′|=4` is impossible under this exact degree pattern.
Subject to the earlier one-, two-, and three-compensator paper
exclusions, the remaining necessary branch is `|C′|≥5`. No
other 78-edge degree pattern or full Erdős 23 theorem is claimed.
