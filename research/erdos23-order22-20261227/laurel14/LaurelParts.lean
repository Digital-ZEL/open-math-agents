import PoolShards
import LaurelRows
/-! Each group may submit certificates for its own representatives. -/
namespace LaurelParts
open PrefixTree PoolShards PoolLinks Finset PoolTable
theorem remaining {u v : ℕ} (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (L : ℕ → Finset (Edges 13)) (R : ℕ → Finset (Edges 14))
    (roots13 reps13 : Fin u → Finset (Edges 13)) (roots14 reps14 : Fin v → Finset (Edges 14))
    (map13 : Fin u → Edges 13 → Link 13) (map14 : Fin v → Edges 14 → Link 14)
    (steps13 : chain 8 (OpenSetBound.screen 0 36 54 8 s) 11 L = true)
    (steps14 : chain 7 (OpenSetBound.screen 0 36 56 7 t) 11 R = true)
    (placed13 : assigned JuniperCoverage.covered (L 11) roots13 = true)
    (placed14 : assigned LaurelUnion.large (R 11) roots14 = true)
    (walk13 : ∀ i, part 0 8 36 54 11 s (roots13 i) (reps13 i) (map13 i) = true)
    (walk14 : ∀ i, part 0 7 36 56 11 t (roots14 i) (reps14 i) (map14 i) = true)
    (small : ∀ i, Solved 8 Finish64.hit (reps13 i))
    (large : ∀ i, Local14 (reps14 i)) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  apply LaurelRows.remaining s t (univ.biUnion reps13) (univ.biUnion reps14)
  · exact assemble _ _ _ _ _ _ _ L roots13 reps13 map13 steps13 placed13 walk13
  · exact assemble _ _ _ _ _ _ _ R roots14 reps14 map14 steps14 placed14 walk14
  · intro E he
    obtain ⟨i,_,h⟩ := mem_biUnion.mp he
    exact small i E h
  intro E he
  obtain ⟨i,_,h⟩ := mem_biUnion.mp he
  exact large i E h
end LaurelParts
