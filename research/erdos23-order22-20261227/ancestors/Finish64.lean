import Index64
import Mass64
/-! The two restricted extensions can use a prechecked array of 66,072 rows.
Other leaves retain the branching checker. -/
namespace Finish64
open PrefixTree ProofLeaves WalkLeaves BranchCut TwoBooleans
def array := Mass64.rows.toArray
def positions := Index64.positions Mass64.rows
def hit := Index64.query array positions

theorem sound (g : Graph 13) (h : hit g = true) : TwoTrees.Row13 (rel g) :=
  Index64.sound Mass64.verified.2.2 positions g h

theorem remaining (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (right : Graph 14 → Option Core14.Row)
    (small : ∀ P ∈ enumerate 8 (OpenSetBound.screen 0 36 54 8 s) 11,
      ∃ u : Edges 13 → Proposal 13, Paired64.check s (fun E => accept hit 8 E (u E)) P = true)
    (large : ∀ P ∈ enumerate 7 (OpenSetBound.screen 0 36 56 7 t) 11,
      ∃ v : Edges 14 → Proposal 14,
        walk 7 (OpenSetBound.screen 0 36 56 7 t) (fun E => accept (packed14 right) 7 E (v E)) 3 11 P = true) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 :=
  Index64.reduce (s := s) (t := t) sound small
    (OpenSetBound.split 0 11 (by decide) 7 56 t _ (sound14 right) large)
end Finish64
