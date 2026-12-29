import SafePoolTransfer
import SweepCertificate
import Front13B075
import Front13B076
/-! Certified prefix cuts join the prior skip lists, including both supplemental exclusions. -/
namespace SweepSkip
open PrefixTree SweepRows PrefixSweep
set_option maxRecDepth 120000
set_option maxHeartbeats 50000000

def extra := [Joint.unpack 2392675282125899, Joint.unpack 9148074721051723]
def small := (Relay13Coverage.covered ++ extra) ++ rows13.map Row.edges
def large := Relay14Union.large ++ rows14.map Row.edges

theorem sub {n : ℕ} (H : BaseCut.Matrix n) : PrefixTree.slice H 11 ⊆ PrefixTree.slice H n := by
  classical
  intro e he
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,e.1.isLt,(Finset.mem_filter.mp he).2.2⟩

theorem left : ∀ P ∈ small, ∀ H : BaseCut.Matrix 13,
    RangeTree.Peak H 8 36 54 → PrefixTree.slice H 11 = P →
    TwoTrees.Row13 H ∨ BaseCut.Weights H 8 := by
  intro P hp H h eq
  rcases List.mem_append.mp hp with prev|fresh
  · rcases List.mem_append.mp prev with old|more
    · exact Or.inl (Relay13Coverage.valid P old H h eq)
    simp only [extra,List.mem_cons,List.not_mem_nil,or_false] at more
    rcases more with a|a
    · exact (Front13B075.e0 ⟨H,h,eq.trans a⟩).elim
    · exact (Front13B076.e0 ⟨H,h,eq.trans a⟩).elim
  obtain ⟨r,hr,em⟩ := List.mem_map.mp fresh
  apply Or.inr
  apply SweepTransfer.solve r 8 27 2 (List.all_eq_true.mp ok13.2 r hr) H h.1
  rw [em,← eq]
  exact sub H

theorem right : ∀ P ∈ large, ∀ H : BaseCut.Matrix 14,
    RangeTree.Peak H 7 36 56 → PrefixTree.slice H 11 = P → BaseCut.Weights H 7 := by
  intro P hp H h eq
  rcases List.mem_append.mp hp with old|fresh
  · exact (Relay14Union.exclusions.2.2.2 P old ⟨H,h,eq⟩).elim
  obtain ⟨r,hr,em⟩ := List.mem_map.mp fresh
  apply SweepTransfer.solve r 7 28 3 (List.all_eq_true.mp ok14.2 r hr) H h.1
  rw [em,← eq]
  exact sub H
end SweepSkip
namespace SweepCut22
open Relay13Coverage
open BranchCut TwoBooleans
open Nine Finset SimpleGraph Gain Support Complement22 BaseCut ProofLeaves TwoTrees
open scoped Classical
set_option maxHeartbeats 6000000
theorem eight (leftPick : DuoWalk.Selector 13) (s : Adaptive.Hints 13)
    (small : DuoWalk.Ready leftPick SweepSkip.small 0 8 36 54 11 s Finish64.hit) : Down28.Eight := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 13 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 13 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := DuoWalk.cover leftPick 0 rfl 11 (by decide) s _ (fun g hg => Or.inl (Finish64.sound g hg)) SweepSkip.small SweepSkip.left small _ (band c top e)
  let f := p.trans e
  rcases hp with (⟨r,ok,eq⟩ | cert) | cert
  · refine Core13.fromRow G T I A arr.1 ?_ r (Quick13.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  all_goals exact BaseCut.transfer G T f I A arr (by decide) cert

theorem seven (rightPick : DuoWalk.Selector 14) (t : Adaptive.Hints 14) (right : Graph 14 → Option Core14.Row)
    (large : DuoWalk.Ready rightPick SweepSkip.large 0 7 36 56 11 t (packed14 right)) : Band28.Outside 7 Core14.Listed := by
  intro G T c top _ I A arr _
  have card : Fintype.card ↥T = 14 := by
    rw [Fintype.card_coe]
    have := c.size
    omega
  let e : Fin 14 ≃ ↥(T : Set V) := (Fintype.equivFinOfCardEq card).symm
  obtain ⟨p,hp⟩ := DuoWalk.cover rightPick 0 rfl 11 (by decide) t _ (fun g hg => Or.inl (sound14 right g hg)) SweepSkip.large (fun P m H h e => Or.inr (SweepSkip.right P m H h e)) large _ (band c top e)
  let f := p.trans e
  rcases hp with (⟨r,ok,eq⟩ | cert) | cert
  · refine Core14.fromRow G T I A arr.1 ?_ r (Quick14.justify r ok) f eq
    intro i h
    exact ⟨(arr.2.1 i h).1.1,(arr.2.1 i h).1.2.1⟩
  all_goals exact BaseCut.transfer G T f I A arr (by decide) cert

theorem remaining (s : Adaptive.Hints 13)
    (t : Adaptive.Hints 14) (right : Graph 14 → Option Core14.Row)
    (small : PoolWalk.Ready SweepSkip.small 0 8 36 54 11 s Finish64.hit) (large : PoolWalk.Ready SweepSkip.large 0 7 36 56 11 t (packed14 right)) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  obtain ⟨leftPick,ls⟩ := (PoolWalk.equivalent _ _ _ _ _ _ _ _).mp small
  obtain ⟨rightPick,rs⟩ := (PoolWalk.equivalent _ _ _ _ _ _ _ _).mp large
  apply Peak.remaining FinalSix30.six (Band28.seven (seven rightPick t right rs))
  apply Advance28.eight Advance28.exactTwo
  intro G T c bound out _ I A arr screen
  by_cases exactSize : vol G T = 56
  · refine Down28.exactEight G T c exactSize I A arr.1 ?_
    intro i hi
    have p := (arr.2.1 i hi).1
    exact ⟨p.1,p.2.1⟩
  obtain ⟨z,hz⟩ := Scan12.evenVol G T
  change vol G T = 2*z at hz
  exact eight leftPick s ls G T c (by omega) out I A arr screen


end SweepCut22
namespace SweepCutRows
open PrefixTree PoolLeaves PoolTable
theorem remaining (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (left : Finset (Edges 13)) (right : Finset (Edges 14))
    (cover13 : Represents (frontier SweepSkip.small 0 8 36 54 11 s) left)
    (cover14 : Represents (frontier SweepSkip.large 0 7 36 56 11 t) right)
    (small : Solved 8 Finish64.hit left) (large : Local14 right) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  obtain ⟨rows,ok⟩ := (PoolTable.lookup right).mp large
  exact SweepCut22.remaining s t rows
    (PoolTable.sufficient _ _ _ _ _ _ _ _ _ cover13 small)
    (PoolTable.sufficient _ _ _ _ _ _ _ _ _ cover14 ok)
end SweepCutRows

namespace SweepReduction
open PrefixTree PoolLeaves PoolLinks SafePool ProofLeaves WalkLeaves TwoBooleans
set_option maxRecDepth 120000
set_option maxHeartbeats 50000000
theorem checked (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (l : Edges 13 → Option (Link 13)) (r : Edges 14 → Option (Link 14))
    (u : Edges 13 → Proposal 13) (v : Edges 14 → Proposal 14)
    (row : Edges 14 → Option Core14.Row)
    (small : every (pool (frontier SweepSkip.small 0 8 36 54 11 s) l)
      (fun F => accept Finish64.hit 8 F (u F)) = true)
    (large : every (pool (frontier SweepSkip.large 0 7 36 56 11 t) r)
      (fun F => accept (packed14 (fun _ => row F)) 7 F (v F)) = true) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  exact SweepCutRows.remaining s t _ _ (covers (frontier SweepSkip.small 0 8 36 54 11 s) l) (covers (frontier SweepSkip.large 0 7 36 56 11 t) r)
    (fun F h => ⟨u F,(every_iff _ _).mp small F h⟩)
    (fun F h => ⟨v F,row F,(every_iff _ _).mp large F h⟩)
end SweepReduction
