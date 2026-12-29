import Live22
import SixteenRoots
/-! Discharge all sixteen selected prefixes before the remaining walks. -/
namespace Sixteen22
open BranchCut TwoBooleans
open Nine Finset SimpleGraph Gain Support Complement22 BaseCut ProofLeaves TwoTrees
open scoped Classical
set_option maxHeartbeats 6000000
def covered := AllRows.small ++ SixteenRoots.roots.map LiveBranch.unpack
theorem valid : ∀ P ∈ covered, ∀ H : Matrix 13, RangeTree.Peak H 8 36 54 →
    PrefixTree.slice H 11 = P → TwoTrees.Row13 H := by
  intro P mem H peak eq
  rcases List.mem_append.mp mem with old | fresh
  · exact (AllRows.exclusions.2.2.2.2.1 P old ⟨H,peak,eq⟩).elim
  obtain ⟨v,h,rfl⟩ := List.mem_map.mp fresh
  exact SixteenRoots.sound H peak v h eq

theorem eight (s : Adaptive.Hints 13)
    (small : Outside.Ready covered 0 8 36 54 11 s Finish64.hit) : Down28.Eight := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 13 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 13 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := Outside.cover 0 rfl 11 (by decide) s _ Finish64.sound covered valid small _ (band c top e)
  let f := p.trans e
  rcases hp with ⟨r,ok,eq⟩ | cert
  · refine Core13.fromRow G T I A arr.1 ?_ r (Quick13.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  exact BaseCut.transfer G T f I A arr (by decide) cert

theorem remaining (s : Adaptive.Hints 13)
    (t : Adaptive.Hints 14) (right : Graph 14 → Option Core14.Row)
    (small : Outside.Ready covered 0 8 36 54 11 s Finish64.hit) (large : Outside.Ready AllRows.large 0 7 36 56 11 t (packed14 right)) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  apply Peak.remaining FinalSix30.six (Band28.seven (PivotRows22.seven t right large))
  apply Advance28.eight Advance28.exactTwo
  intro G T c bound out _ I A arr screen
  by_cases exactSize : vol G T = 56
  · refine Down28.exactEight G T c exactSize I A arr.1 ?_
    intro i hi
    have p := (arr.2.1 i hi).1
    exact ⟨p.1,p.2.1⟩
  obtain ⟨z,hz⟩ := Scan12.evenVol G T
  change vol G T = 2*z at hz
  exact eight s small G T c (by omega) out I A arr screen


end Sixteen22
