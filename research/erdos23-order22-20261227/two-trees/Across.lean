import OpenPivot
import TwoTrees
/-! These conditional pivot bounds use no degree restriction on the other
vertices. In particular they do not assume a saturated graph. -/
namespace Across
open Nine Finset SimpleGraph Gain
open scoped Classical
variable {s : ℕ → List (Equiv.Perm (Fin 13))} {t : ℕ → List (Equiv.Perm (Fin 14))}

theorem seven (large : OpenPivot.Leaves TwoTrees.Row14 7 t)
    (G : SimpleGraph V) (W : Finset V) (tri : G.CliqueFree 3) (size : W.card = 22)
    (v : V) (hv : v ∈ W) (dv : d G W v = 7) : Good G W := by
  refine OpenPivot.pivot rfl (by decide) large ?_ G W tri size v hv dv
  rintro G T N A hN fr f ⟨r,ok,eq⟩
  exact Core14.fromRow G T N A hN fr r (Quick14.justify r ok) f eq

theorem eight (small : OpenPivot.Leaves TwoTrees.Row13 8 s)
    (G : SimpleGraph V) (W : Finset V) (tri : G.CliqueFree 3) (size : W.card = 22)
    (v : V) (hv : v ∈ W) (dv : d G W v = 8) : Good G W := by
  refine OpenPivot.pivot rfl (by decide) small ?_ G W tri size v hv dv
  rintro G T N A hN fr f ⟨r,ok,eq⟩
  exact Core13.fromRow G T N A hN fr r (Quick13.justify r ok) f eq

theorem anyPivot (small : OpenPivot.Leaves TwoTrees.Row13 8 s)
    (large : OpenPivot.Leaves TwoTrees.Row14 7 t)
    (G : SimpleGraph V) (W : Finset V) (tri : G.CliqueFree 3) (size : W.card = 22)
    (v : V) (hv : v ∈ W) (dv : d G W v = 7 ∨ d G W v = 8) : Good G W :=
  dv.elim (seven large G W tri size v hv) (eight small G W tri size v hv)

theorem remaining (small : OpenPivot.Leaves TwoTrees.Row13 8 s)
    (large : OpenPivot.Leaves TwoTrees.Row14 7 t) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  apply Peak.remaining FinalSix30.six
  · intro G W tri size _ _ high _ _ _ _
    obtain ⟨v,hv,dv⟩ := high
    exact seven large G W tri size v hv dv
  · intro G W tri size _ _ high _ _ _ _
    obtain ⟨v,hv,dv⟩ := high
    exact eight small G W tri size v hv dv
end Across
