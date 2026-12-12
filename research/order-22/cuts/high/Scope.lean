import High
import Low
/-! Combine the proved degree regimes directly. Neither open hypothesis
of the submitted reduction is an assumption in this statement. -/
namespace Scope
open SimpleGraph Finset
open scoped Classical
open CutExtension

theorem bothEnds (K : SimpleGraph (Fin 25)) (W : Finset (Fin 25))
    (tri : K.CliqueFree 3) (size : W.card = 22)
    (cases : (∀ i ∈ W, (W.filter (K.Adj i)).card ≤ 5) ∨
      ∃ v ∈ W, 11 ≤ (W.filter (K.Adj v)).card) :
    ∃ c : Fin 25 → Bool, (∑ i ∈ W, ∑ j ∈ W,
      if K.Adj i j ∧ c i = c j then (1 : ℕ) else 0) ≤ 34 := by
  rcases cases with small | ⟨v,hv,high⟩
  · exact Low.five K tri W size small
  let N := W.filter (K.Adj v)
  let R := W \ N
  have ind : ∀ i ∈ N, ∀ j ∈ N, ¬ K.Adj i j := by
    intro i hi j hj ij
    exact tri _ (is3Clique_triple_iff.mpr
      ⟨(mem_filter.mp hi).2, (mem_filter.mp hj).2, ij⟩)
  suffices h : ∃ S ⊆ R, Nine.score K N R S ≤ 34 by
    obtain ⟨S,_,hs⟩ := h
    obtain ⟨c,hc⟩ := extendCut W N K (filter_subset _ _) ind S
    exact ⟨c,hc.trans_le hs⟩
  by_cases big : 13 ≤ N.card
  · refine ⟨∅,empty_subset _,?_⟩
    have h := largePivot W size K tri v hv big
    change (∑ i ∈ R, ∑ j ∈ R, if K.Adj i j then (1 : ℕ) else 0) ≤ 32 at h
    simpa [Nine.score] using h.trans (show 32 ≤ 34 by decide)
  · exact Scan.highCut K tri W size v hv high (show N.card ≤ 12 by omega)
end Scope
