import OMAReductions.R_Erdos23_erdos_23_variants_n5_R2_H2_R3_H1_R2_H2_R3
import Mathlib

/-! If some vertex has a sparse non-neighborhood, coloring a vertex by whether
it is adjacent to that vertex puts every remaining monochromatic edge inside
the non-neighborhood. This leaves the dense-remainder case of the degree-eleven
residual. -/

namespace Erdos23RemainderColoring

open Finset SimpleGraph
open scoped Classical BigOperators

theorem mono_neighbor_le_remainder (G : SimpleGraph (Fin 22)) [DecidableRel G.Adj]
    (hG : G.CliqueFree 3) (w : Fin 22) :
    (∑ i, ∑ j, if G.Adj i j ∧
        decide (G.Adj w i) = decide (G.Adj w j) then (1 : ℕ) else 0)
      ≤ (∑ i, ∑ j, if i ∈ (insert w (G.neighborFinset w))ᶜ ∧
        j ∈ (insert w (G.neighborFinset w))ᶜ ∧ G.Adj i j then (1 : ℕ) else 0) := by
  classical
  refine Finset.sum_le_sum fun i _ => ?_
  refine Finset.sum_le_sum fun j _ => ?_
  by_cases h : G.Adj i j ∧ decide (G.Adj w i) = decide (G.Adj w j)
  · have hij := h.1
    have same : G.Adj w i ↔ G.Adj w j := decide_eq_decide.mp h.2
    have hiw : i ≠ w := by
      intro hi
      subst i
      exact G.irrefl (same.mpr hij)
    have hjw : j ≠ w := by
      intro hj
      subst j
      exact G.irrefl (same.mp hij.symm)
    have hni : ¬ G.Adj w i := by
      intro hwi
      exact hG {w, i, j} (is3Clique_triple_iff.mpr ⟨hwi, same.mp hwi, hij⟩)
    have hnj : ¬ G.Adj w j := by
      intro hwj
      exact hG {w, i, j} (is3Clique_triple_iff.mpr ⟨same.mpr hwj, hwj, hij⟩)
    have memi : i ∈ (insert w (G.neighborFinset w))ᶜ := by
      simp only [mem_compl, mem_insert, mem_neighborFinset, not_or]
      exact ⟨hiw, hni⟩
    have memj : j ∈ (insert w (G.neighborFinset w))ᶜ := by
      simp only [mem_compl, mem_insert, mem_neighborFinset, not_or]
      exact ⟨hjw, hnj⟩
    rw [if_pos h, if_pos ⟨memi, memj, hij⟩]
  · rw [if_neg h]
    exact Nat.zero_le _

end Erdos23RemainderColoring

namespace OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R3_H1_R2_H2_R3_H2_R1

open Finset SimpleGraph
open scoped Classical BigOperators

def H1 : Prop := ∀ G : SimpleGraph (Fin 22),
  Maximal (fun K : SimpleGraph (Fin 22) => K.CliqueFree 3) G →
  let loss (K : SimpleGraph (Fin 22)) (c : Fin 22 → Bool) :=
    ∑ i, ∑ j, if K.Adj i j ∧ c i = c j then (1 : ℕ) else 0
  let best (K : SimpleGraph (Fin 22)) := (univ.image (loss K)).min' (univ_nonempty.image _)
  (∀ K : SimpleGraph (Fin 22), K.CliqueFree 3 → best K ≤ best G) →
  11 ≤ (univ.image (fun i => G.neighborFinset i)).card →
  (∀ v, 3 ≤ ((G.neighborFinset v).image fun i => G.neighborFinset i).card) →
  43 ≤ G.edgeFinset.card → G.edgeFinset.card ≤ 99 →
  (∀ v, G.degree v ≤ 11) → (∃ v, G.degree v = 11) →
  (∀ (v : Fin 22), G.degree v = 11 →
    ∀ (f : ↥(↑((insert v (G.neighborFinset v))ᶜ : Finset (Fin 22)) : Set (Fin 22)) → Bool),
      (∀ i j, (G.induce (↑((insert v (G.neighborFinset v))ᶜ :
        Finset (Fin 22)) : Set (Fin 22))).Adj i j → f i ≠ f j) →
      ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧
        G.Adj p.1.val p.2.val)).card ≤ 20) →
  (∀ w : Fin 22,
    34 < ∑ i, ∑ j, if i ∈ (insert w (G.neighborFinset w))ᶜ ∧
      j ∈ (insert w (G.neighborFinset w))ᶜ ∧ G.Adj i j then (1 : ℕ) else 0) →
  (∃ (v : Fin 22) (f : ↥(↑((insert v (G.neighborFinset v))ᶜ :
      Finset (Fin 22)) : Set (Fin 22)) → Bool),
    G.degree v = 11 ∧
    (∀ i j, (G.induce (↑((insert v (G.neighborFinset v))ᶜ :
      Finset (Fin 22)) : Set (Fin 22))).Adj i j → f i ≠ f j)) →
  ∃ c : Fin 22 → Bool, (∑ i,∑ j,if G.Adj i j ∧ c i=c j then (1:ℕ) else 0) ≤ 34

def H2 : Prop := ∀ G : SimpleGraph (Fin 22),
  Maximal (fun K : SimpleGraph (Fin 22) => K.CliqueFree 3) G →
  let loss (K : SimpleGraph (Fin 22)) (c : Fin 22 → Bool) :=
    ∑ i, ∑ j, if K.Adj i j ∧ c i = c j then (1 : ℕ) else 0
  let best (K : SimpleGraph (Fin 22)) := (univ.image (loss K)).min' (univ_nonempty.image _)
  (∀ K : SimpleGraph (Fin 22), K.CliqueFree 3 → best K ≤ best G) →
  11 ≤ (univ.image (fun i => G.neighborFinset i)).card →
  (∀ v, 3 ≤ ((G.neighborFinset v).image fun i => G.neighborFinset i).card) →
  43 ≤ G.edgeFinset.card → G.edgeFinset.card ≤ 99 →
  (∀ v, G.degree v ≤ 11) → (∃ v, G.degree v = 11) →
  (∀ (v : Fin 22), G.degree v = 11 →
    ∀ (f : ↥(↑((insert v (G.neighborFinset v))ᶜ : Finset (Fin 22)) : Set (Fin 22)) → Bool),
      (∀ i j, (G.induce (↑((insert v (G.neighborFinset v))ᶜ :
        Finset (Fin 22)) : Set (Fin 22))).Adj i j → f i ≠ f j) →
      ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧
        G.Adj p.1.val p.2.val)).card ≤ 20) →
  (∀ w : Fin 22,
    34 < ∑ i, ∑ j, if i ∈ (insert w (G.neighborFinset w))ᶜ ∧
      j ∈ (insert w (G.neighborFinset w))ᶜ ∧ G.Adj i j then (1 : ℕ) else 0) →
  (¬ ∃ (v : Fin 22) (f : ↥(↑((insert v (G.neighborFinset v))ᶜ :
      Finset (Fin 22)) : Set (Fin 22)) → Bool),
    G.degree v = 11 ∧
    (∀ i j, (G.induce (↑((insert v (G.neighborFinset v))ᶜ :
      Finset (Fin 22)) : Set (Fin 22))).Adj i j → f i ≠ f j)) →
  ∃ c : Fin 22 → Bool, (∑ i,∑ j,if G.Adj i j ∧ c i=c j then (1:ℕ) else 0) ≤ 34

theorem main : H1 → H2 →
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R3_H1_R2_H2_R3.H2 := by
  intro bipartiteResidual nonbipartiteResidual G maximal loss best extremal classes minimum sparse dense maximum eleven low
  by_cases allDense : ∀ w : Fin 22,
      34 < ∑ i, ∑ j, if i ∈ (insert w (G.neighborFinset w))ᶜ ∧
        j ∈ (insert w (G.neighborFinset w))ᶜ ∧ G.Adj i j then (1 : ℕ) else 0
  · by_cases bipartite : ∃ (v : Fin 22) (f : ↥(↑((insert v (G.neighborFinset v))ᶜ :
        Finset (Fin 22)) : Set (Fin 22)) → Bool),
      G.degree v = 11 ∧
      (∀ i j, (G.induce (↑((insert v (G.neighborFinset v))ᶜ :
        Finset (Fin 22)) : Set (Fin 22))).Adj i j → f i ≠ f j)
    · exact bipartiteResidual G maximal extremal classes minimum sparse dense maximum eleven low allDense bipartite
    · exact nonbipartiteResidual G maximal extremal classes minimum sparse dense maximum eleven low allDense bipartite
  · push Not at allDense
    obtain ⟨w, hw⟩ := allDense
    refine ⟨fun x => decide (G.Adj w x), ?_⟩
    exact (Erdos23RemainderColoring.mono_neighbor_le_remainder G maximal.1 w).trans (by omega)

end OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R3_H1_R2_H2_R3_H2_R1
