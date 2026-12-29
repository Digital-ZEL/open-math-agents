import LaurelRows
import PoolLinks
/-! Four explicit checks. An extra representative is harmless if its
certificate is valid. No external enumeration is used as a Lean premise. -/
namespace LaurelCheck
open PrefixTree ProofLeaves WalkLeaves TwoBooleans
theorem checked (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (left : Finset (Edges 13)) (right : Finset (Edges 14))
    (map13 : Edges 13 → PoolLinks.Link 13) (map14 : Edges 14 → PoolLinks.Link 14)
    (u : Edges 13 → Proposal 13) (v : Edges 14 → Proposal 14)
    (row : Edges 14 → Option Core14.Row)
    (links13 : PoolLinks.check JuniperCoverage.covered 0 8 36 54 11 s left map13 = true)
    (links14 : PoolLinks.check LaurelUnion.large 0 7 36 56 11 t right map14 = true)
    (proof13 : every left (fun F => accept Finish64.hit 8 F (u F)) = true)
    (proof14 : every right (fun F => accept (packed14 (fun _ => row F)) 7 F (v F)) = true) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  apply LaurelRows.remaining s t left right
  · exact (PoolLinks.complete _ _ _ _ _ _ _ _).mpr ⟨map13,links13⟩
  · exact (PoolLinks.complete _ _ _ _ _ _ _ _).mpr ⟨map14,links14⟩
  · exact fun F h => ⟨u F,(every_iff _ _).mp proof13 F h⟩
  · exact fun F h => ⟨v F,row F,(every_iff _ _).mp proof14 F h⟩
end LaurelCheck
