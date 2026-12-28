import OpenSplit
import TwoBooleans
/-! Eleven-vertex split with independent-neighborhood pruning. -/
namespace OpenEnd
open Nine Finset SimpleGraph Gain Support Complement22 BaseCut ProofLeaves TwoTrees
open scoped Classical
set_option maxHeartbeats 6000000
theorem eight {s : Adaptive.Hints 13}
    (small : OpenSetBound.Prepared Row13 8 36 54 0 s) : Down28.Eight := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 13 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 13 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := OpenSetBound.reach rfl small _ (band c top e)
  let f := p.trans e
  rcases hp with ⟨r,ok,eq⟩ | cert
  · refine Core13.fromRow G T I A arr.1 ?_ r (Quick13.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  exact BaseCut.transfer G T f I A arr (by decide) cert

theorem seven {t : Adaptive.Hints 14}
    (large : OpenSetBound.Prepared Row14 7 36 56 0 t) : Band28.Outside 7 Core14.Listed := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 14 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 14 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := OpenSetBound.reach rfl large _ (band c top e)
  let f := p.trans e
  rcases hp with ⟨r,ok,eq⟩ | cert
  · refine Core14.fromRow G T I A arr.1 ?_ r (Quick14.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  exact BaseCut.transfer G T f I A arr (by decide) cert

theorem reduce {s : Adaptive.Hints 13}
    {t : Adaptive.Hints 14}
    (small : OpenSetBound.Prepared Row13 8 36 54 0 s) (large : OpenSetBound.Prepared Row14 7 36 56 0 t) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  apply Peak.remaining FinalSix30.six (Band28.seven (seven large))
  apply Advance28.eight Advance28.exactTwo
  intro G T c bound out _ I A arr screen
  by_cases exactSize : vol G T = 56
  · refine Down28.exactEight G T c exactSize I A arr.1 ?_
    intro i hi
    have p := (arr.2.1 i hi).1
    exact ⟨p.1,p.2.1⟩
  obtain ⟨z,hz⟩ := Scan12.evenVol G T
  change vol G T = 2*z at hz
  exact eight small G T c (by omega) out I A arr screen


open BranchCut PrefixTree WalkLeaves TwoBooleans

theorem remaining (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (left : Graph 13 → Option Core13.Row) (right : Graph 14 → Option Core14.Row)
    (small : ∀ P ∈ enumerate 8 (OpenSetBound.screen 0 36 54 8 s) 11,
      ∃ u : Edges 13 → Proposal 13,
        walk 8 (OpenSetBound.screen 0 36 54 8 s) (fun E => accept (packed13 left) 8 E (u E)) 2 11 P = true)
    (large : ∀ P ∈ enumerate 7 (OpenSetBound.screen 0 36 56 7 t) 11,
      ∃ v : Edges 14 → Proposal 14,
        walk 7 (OpenSetBound.screen 0 36 56 7 t) (fun E => accept (packed14 right) 7 E (v E)) 3 11 P = true) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 :=
  reduce (s := s) (t := t)
    (OpenSetBound.split 0 11 (by decide) 8 54 s _ (sound13 left) small)
    (OpenSetBound.split 0 11 (by decide) 7 56 t _ (sound14 right) large)
end OpenEnd
