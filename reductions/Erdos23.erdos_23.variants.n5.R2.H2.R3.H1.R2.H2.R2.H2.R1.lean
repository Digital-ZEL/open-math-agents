import OMAReductions.R_Erdos23_erdos_23_variants_n5_R2_H2_R3_H1_R2_H2_R2
import Mathlib

/-! Reduce the degree-eleven case by resolving dense bipartite remainders. -/


/- A general extension bound for an eleven-vertex independent neighborhood. -/
namespace Erdos23SmallSides
open Finset SimpleGraph
open scoped BigOperators Classical
open Erdos23IndependentExtension

set_option maxHeartbeats 1000000 in
theorem cut_of_small_sides (G : SimpleGraph (Fin 22)) [DecidableRel G.Adj]
    (tri : G.CliqueFree 3) (v : Fin 22) (deg : G.degree v=11)
    (f : ↥(↑((insert v (G.neighborFinset v))ᶜ : Finset (Fin 22)) : Set (Fin 22)) → Bool)
    (proper : ∀ i j, (G.induce (↑((insert v (G.neighborFinset v))ᶜ :
      Finset (Fin 22)) : Set (Fin 22))).Adj i j → f i≠f j)
    (small : ∀ u ∈ G.neighborFinset v,
      ((univ.filter (fun i => f i=false)).filter (fun i => G.Adj u i.val)).card ≤ 1 ∨
      (((univ.filter (fun i => f i=false))ᶜ).filter (fun i => G.Adj u i.val)).card ≤ 1) :
    ∃ c : Fin 22 → Bool, (∑ i,∑ j,if G.Adj i j ∧ c i=c j then (1:ℕ) else 0) ≤ 32 := by
  classical
  let N := G.neighborFinset v
  let W := (insert v N)ᶜ
  let U := ↥(W : Set (Fin 22))
  have notN : v∉N := G.notMem_neighborFinset_self v
  have cardN : N.card=11 := by simpa [N,card_neighborFinset_eq_degree] using deg
  let A : Finset U := univ.filter (fun i => f i=false)
  let B : Finset U := Aᶜ
  let left (u : Fin 22) := A.filter (fun i => G.Adj u i.val)
  let right (u : Fin 22) := B.filter (fun i => G.Adj u i.val)
  have small (u : Fin 22) (hu : u∈N) : (left u).card≤1 ∨ (right u).card≤1 := by
    have h := small u hu
    exact h
  have indep (i : Fin 22) (hi : i∈N) (j : Fin 22) (hj : j∈N) : ¬G.Adj i j :=
    fun ij => tri _ (is3Clique_triple_iff.mpr
      ⟨(G.mem_neighborFinset v _).mp hi,(G.mem_neighborFinset v _).mp hj,ij⟩)
  let base (b : Bool) (j : Fin 22) : Bool := if h : j∈W then f ⟨j,h⟩ else b
  have complement (i : Fin 22) (hi : i∉N) : i=v ∨ i∈W := by
    by_cases e : i=v
    · exact Or.inl e
    · exact Or.inr (by simp [W,e,hi])
  have baseProper (b : Bool) (i : Fin 22) (hi : i∉N)
      (j : Fin 22) (hj : j∉N) (ij : G.Adj i j) : base b i≠base b j := by
    rcases complement i hi with eq | iW
    · exact False.elim (hj ((G.mem_neighborFinset v _).mpr (eq ▸ ij)))
    rcases complement j hj with eq | jW
    · exact False.elim (hi ((G.mem_neighborFinset v _).mpr (eq ▸ ij.symm)))
    simpa only [base,dif_pos iW,dif_pos jW] using proper ⟨i,iW⟩ ⟨j,jW⟩ ij
  have outsideN : Nᶜ = insert v W := by
    ext i
    simp only [mem_compl,mem_insert]
    exact ⟨complement i,fun h => h.elim (fun e => e.symm ▸ notN)
      (fun w => fun inn => (mem_compl.mp w) (mem_insert_of_mem inn))⟩
  have ivW : v∉W := by simp [W]
  let charge (baseV : Bool) (i : Fin 22) (b : Bool) :=
    ∑ j∈Nᶜ,if G.Adj i j ∧ b=base baseV j then (1:ℕ) else 0
  have form (baseV b : Bool) (i : Fin 22) (hi : i∈N) :
      charge baseV i b = (if b=false then (left i).card else (right i).card) +
        (if b=baseV then 1 else 0) := by
    have iv : G.Adj i v := ((G.mem_neighborFinset v _).mp hi).symm
    unfold charge
    rw [outsideN,sum_insert ivW]
    have center : base baseV v=baseV := dif_neg ivW
    rw [center]
    simp only [iv,true_and]
    rw [Finset.sum_subtype W (fun _ => Iff.rfl)]
    have sub : ∀ j : U, (if G.Adj i j.val ∧ b=base baseV j.val then (1:ℕ) else 0)
        = (if G.Adj i j.val ∧ b=f j then (1:ℕ) else 0) := fun j => by
      have hj : j.val∈W := j.property
      simp [base,hj]
    simp_rw [sub]
    cases b
    · rw [←card_filter]
      have eq : (univ.filter fun j : U => G.Adj i j.val ∧ false=f j)=left i := by
        ext j
        cases h : f j <;> simp [left,A,h]
      have count := congrArg Finset.card eq
      simp only [if_true]
      exact (congrArg (fun n => (if false=baseV then 1 else 0)+n) count).trans (Nat.add_comm _ _)
    · rw [←card_filter]
      have eq : (univ.filter fun j : U => G.Adj i j.val ∧ true=f j)=right i := by
        ext j
        cases h : f j <;> simp [right,B,A,h]
      have count := congrArg Finset.card eq
      simp only [Bool.true_eq_false,if_false]
      exact (congrArg (fun n => (if true=baseV then 1 else 0)+n) count).trans (Nat.add_comm _ _)
  obtain ⟨c₀,cut₀⟩ := independent_extension G N indep (base false) (baseProper false)
  obtain ⟨c₁,cut₁⟩ := independent_extension G N indep (base true) (baseProper true)
  let a (i : Fin 22) := min (charge false i false) (charge false i true)
  let b (i : Fin 22) := min (charge true i false) (charge true i true)
  change _ = 2*(∑ i∈N,a i) at cut₀
  change _ = 2*(∑ i∈N,b i) at cut₁
  have local_bound (i : Fin 22) (hi : i∈N) : a i+b i ≤ 3 := by
    have h : min (left i).card ((right i).card+1) +
        min ((left i).card+1) (right i).card ≤ 3 := by
      rcases small i hi with small_left | small_right
      · have t₁ := min_le_left (left i).card ((right i).card+1)
        have t₂ := min_le_left ((left i).card+1) (right i).card
        omega
      · have t₁ := min_le_right (left i).card ((right i).card+1)
        have t₂ := min_le_right ((left i).card+1) (right i).card
        omega
    simpa only [a,b,form _ _ i hi,Bool.false_eq_true,Bool.true_eq_false,if_true,if_false,
      Nat.add_zero,Nat.zero_add,Nat.add_comm] using h
  have bound : (∑ i∈N,a i) + (∑ i∈N,b i) ≤ 33 := by
    rw [←sum_add_distrib]
    calc
      _ ≤ ∑ i∈N,3 := sum_le_sum local_bound
      _ = 33 := by simp [cardN]
  by_cases low : (∑ i∈N,a i)≤16
  · exact ⟨c₀,by omega⟩
  · exact ⟨c₁,by omega⟩

set_option maxHeartbeats 1000000 in
/-- If the missing cross edges contain no four-cycle, the two neighborhood
extensions give a cut of ordered loss at most 32. -/
theorem cut_of_no_missing_rectangle (G : SimpleGraph (Fin 22)) [DecidableRel G.Adj]
    (tri : G.CliqueFree 3) (v : Fin 22) (deg : G.degree v=11)
    (f : ↥(↑((insert v (G.neighborFinset v))ᶜ : Finset (Fin 22)) : Set (Fin 22)) → Bool)
    (proper : ∀ i j, (G.induce (↑((insert v (G.neighborFinset v))ᶜ :
      Finset (Fin 22)) : Set (Fin 22))).Adj i j → f i≠f j)
    (no_rectangle : ∀ a a' b b', f a=false → f a'=false → f b=true → f b'=true →
      a≠a' → b≠b' → G.Adj a.val b.val ∨ G.Adj a.val b'.val ∨
        G.Adj a'.val b.val ∨ G.Adj a'.val b'.val) :
    ∃ c : Fin 22 → Bool, (∑ i,∑ j,if G.Adj i j ∧ c i=c j then (1:ℕ) else 0) ≤ 32 := by
  classical
  apply cut_of_small_sides G tri v deg f proper
  intro u hu
  by_contra! bad
  obtain ⟨a,ha,a',ha',aa⟩ := Finset.one_lt_card.mp bad.1
  obtain ⟨b,hb,b',hb',bb⟩ := Finset.one_lt_card.mp bad.2
  have adja : G.Adj u a.val := (mem_filter.mp ha).2
  have adja' : G.Adj u a'.val := (mem_filter.mp ha').2
  have adjb : G.Adj u b.val := (mem_filter.mp hb).2
  have adjb' : G.Adj u b'.val := (mem_filter.mp hb').2
  have af : f a=false := (mem_filter.mp (mem_filter.mp ha).1).2
  have af' : f a'=false := (mem_filter.mp (mem_filter.mp ha').1).2
  have bf : f b=true := by
    have h := mem_compl.mp (mem_filter.mp hb).1
    have neq : f b≠false := fun eq => h (mem_filter.mpr ⟨mem_univ _,eq⟩)
    cases eq : f b <;> simp_all
  have bf' : f b'=true := by
    have h := mem_compl.mp (mem_filter.mp hb').1
    have neq : f b'≠false := fun eq => h (mem_filter.mpr ⟨mem_univ _,eq⟩)
    cases eq : f b' <;> simp_all
  have impossible {x y : Fin 22} (ux : G.Adj u x) (uy : G.Adj u y) : ¬G.Adj x y :=
    fun xy => tri _ (is3Clique_triple_iff.mpr ⟨ux,uy,xy⟩)
  rcases no_rectangle a a' b b' af af' bf bf' aa bb with h | h | h | h
  · exact impossible adja adjb h
  · exact impossible adja adjb' h
  · exact impossible adja' adjb h
  · exact impossible adja' adjb' h


end Erdos23SmallSides

open Finset
open scoped Classical

theorem cross_card_le_twenty_five {U : Type*} [Fintype U] [DecidableEq U]
    (f : U → Bool) (h : Fintype.card U ≤ 10) :
    ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true)).card ≤ 25 := by
  classical
  let A : Finset U := univ.filter (fun x => f x = false)
  let B : Finset U := univ.filter (fun x => f x = true)
  have part : A.card + B.card = Fintype.card U := by
    have h := card_filter_add_card_filter_not (s := (univ : Finset U)) (fun x => f x = false)
    simpa [A, B, Bool.not_eq_false] using h
  have equal : ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true)) = A.product B := by
    ext ⟨x,y⟩
    simp [A,B]
  rw [equal]
  change (A ×ˢ B).card ≤ 25
  rw [Finset.card_product]
  have ha : A.card ≤ 10 := by omega
  interval_cases hA : A.card <;> omega

/-- Away from an equal five-five split, ten vertices support at most 24 cross pairs. -/
theorem cross_card_le_twenty_four_of_unbalanced {U : Type*} [Fintype U] [DecidableEq U]
    (f : U → Bool) (h : Fintype.card U ≤ 10)
    (unequal : ((univ : Finset U).filter (fun x => f x = false)).card ≠ 5) :
    ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true)).card ≤ 24 := by
  classical
  let A : Finset U := univ.filter (fun x => f x = false)
  let B : Finset U := univ.filter (fun x => f x = true)
  have part : A.card + B.card = Fintype.card U := by
    have h := card_filter_add_card_filter_not (s := (univ : Finset U)) (fun x => f x = false)
    simpa [A, B, Bool.not_eq_false] using h
  have equal : ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true)) = A.product B := by
    ext ⟨x,y⟩
    simp [A,B]
  rw [equal]
  change (A ×ˢ B).card ≤ 24
  rw [Finset.card_product]
  have ha : A.card ≤ 10 := by omega
  have hn : A.card ≠ 5 := unequal
  interval_cases hA : A.card <;> omega



namespace Erdos23DenseCross
open Finset SimpleGraph
open scoped BigOperators Classical
/-- At most three missing cross edges rule out a missing rectangle. -/
theorem cut_of_at_most_three_missing (G : SimpleGraph (Fin 22)) [DecidableRel G.Adj]
    (tri : G.CliqueFree 3) (v : Fin 22) (deg : G.degree v = 11)
    (f : ↥(↑((insert v (G.neighborFinset v))ᶜ : Finset (Fin 22)) : Set (Fin 22)) → Bool)
    (proper : ∀ i j, (G.induce (↑((insert v (G.neighborFinset v))ᶜ :
      Finset (Fin 22)) : Set (Fin 22))).Adj i j → f i ≠ f j)
    (few : ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧
      ¬ G.Adj p.1.val p.2.val)).card ≤ 3) :
    ∃ c : Fin 22 → Bool, (∑ i, ∑ j, if G.Adj i j ∧ c i = c j then (1 : ℕ) else 0) ≤ 32 := by
  classical
  apply Erdos23SmallSides.cut_of_no_missing_rectangle G tri v deg f proper
  intro a a' b b' ha ha' hb hb' aa bb
  by_contra! h
  let missing := ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧
      ¬ G.Adj p.1.val p.2.val))
  let four := ({(a,b), (a,b'), (a',b), (a',b')} : Finset (_ × _))
  have hf : four.card = 4 := by
    simp [four, aa, bb, Ne.symm bb]
  have sub : four ⊆ missing := by
    intro x hx
    simp only [four, mem_insert, mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl <;> simp [missing, ha, ha', hb, hb', h.1, h.2.1, h.2.2.1, h.2.2.2]
  have := card_le_card sub
  change missing.card ≤ 3 at few
  omega
end Erdos23DenseCross

namespace Erdos23DenseEdges
open Finset SimpleGraph
open scoped BigOperators Classical

/-- If the bipartite ten-vertex remainder has at least 22 edges, a cut loses
at most 16 edges. Cross edges are counted once, from false to true. -/
theorem cut_of_twenty_two_cross_edges (G : SimpleGraph (Fin 22)) [DecidableRel G.Adj]
    (tri : G.CliqueFree 3) (v : Fin 22) (deg : G.degree v = 11)
    (f : ↥(↑((insert v (G.neighborFinset v))ᶜ : Finset (Fin 22)) : Set (Fin 22)) → Bool)
    (proper : ∀ i j, (G.induce (↑((insert v (G.neighborFinset v))ᶜ :
      Finset (Fin 22)) : Set (Fin 22))).Adj i j → f i ≠ f j)
    (dense : 22 ≤ ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧
      G.Adj p.1.val p.2.val)).card) :
    ∃ c : Fin 22 → Bool, (∑ i, ∑ j, if G.Adj i j ∧ c i = c j then (1 : ℕ) else 0) ≤ 32 := by
  classical
  let U := ↥(↑((insert v (G.neighborFinset v))ᶜ : Finset (Fin 22)) : Set (Fin 22))
  have hv : v ∉ G.neighborFinset v := G.notMem_neighborFinset_self v
  have hn : (insert v (G.neighborFinset v)).card = 12 := by
    rw [card_insert_of_notMem hv, card_neighborFinset_eq_degree, deg]
  have hu : Fintype.card U ≤ 10 := by
    have heq : (univ.filter (fun x : Fin 22 => ¬ x = v ∧ ¬ G.Adj v x)) =
        (insert v (G.neighborFinset v))ᶜ := by
      ext x
      simp [G.mem_neighborFinset]
    have hW : (univ.filter (fun x : Fin 22 => ¬ x = v ∧ ¬ G.Adj v x)).card = 10 := by
      rw [heq, card_compl, Fintype.card_fin, hn]
    simpa [U, Fintype.card_subtype] using hW.le
  let cross : Finset (U × U) := (univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true)
  have cap : cross.card ≤ 25 := cross_card_le_twenty_five f hu
  have partition := card_filter_add_card_filter_not (s := cross) (fun p => G.Adj p.1.val p.2.val)
  have hp : (cross.filter (fun p => G.Adj p.1.val p.2.val)).card =
      ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧ G.Adj p.1.val p.2.val)).card := by
    congr 1; ext p; simp [cross, and_assoc]
  have hm : (cross.filter (fun p => ¬ G.Adj p.1.val p.2.val)).card =
      ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧ ¬ G.Adj p.1.val p.2.val)).card := by
    congr 1; ext p; simp [cross, and_assoc]
  rw [hp, hm] at partition
  apply Erdos23DenseCross.cut_of_at_most_three_missing G tri v deg f proper
  omega
end Erdos23DenseEdges

namespace Erdos23DenseEdges21
open Finset SimpleGraph
open scoped BigOperators Classical

/-- If the bipartite ten-vertex remainder has at least 21 edges on an unbalanced bipartition, a cut loses
at most 16 edges. Cross edges are counted once, from false to true. -/
theorem cut_of_twenty_one_unbalanced_cross_edges (G : SimpleGraph (Fin 22)) [DecidableRel G.Adj]
    (tri : G.CliqueFree 3) (v : Fin 22) (deg : G.degree v = 11)
    (f : ↥(↑((insert v (G.neighborFinset v))ᶜ : Finset (Fin 22)) : Set (Fin 22)) → Bool)
    (proper : ∀ i j, (G.induce (↑((insert v (G.neighborFinset v))ᶜ :
      Finset (Fin 22)) : Set (Fin 22))).Adj i j → f i ≠ f j)
    (unequal : (univ.filter (fun i => f i = false)).card ≠ 5)
    (dense : 21 ≤ ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧
      G.Adj p.1.val p.2.val)).card) :
    ∃ c : Fin 22 → Bool, (∑ i, ∑ j, if G.Adj i j ∧ c i = c j then (1 : ℕ) else 0) ≤ 32 := by
  classical
  let U := ↥(↑((insert v (G.neighborFinset v))ᶜ : Finset (Fin 22)) : Set (Fin 22))
  have hv : v ∉ G.neighborFinset v := G.notMem_neighborFinset_self v
  have hn : (insert v (G.neighborFinset v)).card = 12 := by
    rw [card_insert_of_notMem hv, card_neighborFinset_eq_degree, deg]
  have hu : Fintype.card U ≤ 10 := by
    have heq : (univ.filter (fun x : Fin 22 => ¬ x = v ∧ ¬ G.Adj v x)) =
        (insert v (G.neighborFinset v))ᶜ := by
      ext x
      simp [G.mem_neighborFinset]
    have hW : (univ.filter (fun x : Fin 22 => ¬ x = v ∧ ¬ G.Adj v x)).card = 10 := by
      rw [heq, card_compl, Fintype.card_fin, hn]
    simpa [U, Fintype.card_subtype] using hW.le
  let cross : Finset (U × U) := (univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true)
  have cap : cross.card ≤ 24 := cross_card_le_twenty_four_of_unbalanced f hu unequal
  have partition := card_filter_add_card_filter_not (s := cross) (fun p => G.Adj p.1.val p.2.val)
  have hp : (cross.filter (fun p => G.Adj p.1.val p.2.val)).card =
      ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧ G.Adj p.1.val p.2.val)).card := by
    congr 1; ext p; simp [cross, and_assoc]
  have hm : (cross.filter (fun p => ¬ G.Adj p.1.val p.2.val)).card =
      ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧ ¬ G.Adj p.1.val p.2.val)).card := by
    congr 1; ext p; simp [cross, and_assoc]
  rw [hp, hm] at partition
  apply Erdos23DenseCross.cut_of_at_most_three_missing G tri v deg f proper
  omega
end Erdos23DenseEdges21


/- Reduce the pending degree-eleven case by discharging dense bipartite remainders. -/
namespace Erdos23DegreeElevenDenseReduction21
open Finset SimpleGraph
open scoped Classical BigOperators

/-- The dense bipartite case needs no maximality or extremality. -/
theorem reduction : (∀ G : SimpleGraph (Fin 22),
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
        G.Adj p.1.val p.2.val)).card ≤ 20 ∨
      ((univ.filter (fun i => f i = false)).card = 5 ∧
        ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧
          G.Adj p.1.val p.2.val)).card ≤ 21)) →
  ∃ c : Fin 22 → Bool, (∑ i, ∑ j, if G.Adj i j ∧ c i = c j then (1 : ℕ) else 0) ≤ 34) → OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R3_H1_R2_H2_R2.H2 := by
  classical
  intro residual G maximal loss best extremal classes minimum sparse dense maximum eleven
  by_cases low : ∀ (v : Fin 22), G.degree v = 11 →
    ∀ (f : ↥(↑((insert v (G.neighborFinset v))ᶜ : Finset (Fin 22)) : Set (Fin 22)) → Bool),
      (∀ i j, (G.induce (↑((insert v (G.neighborFinset v))ᶜ :
        Finset (Fin 22)) : Set (Fin 22))).Adj i j → f i ≠ f j) →
      ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧
        G.Adj p.1.val p.2.val)).card ≤ 20 ∨
      ((univ.filter (fun i => f i = false)).card = 5 ∧
        ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧
          G.Adj p.1.val p.2.val)).card ≤ 21)
  · exact residual G maximal extremal classes minimum sparse dense maximum eleven low
  · push Not at low
    obtain ⟨v, hv, f, hf, hlarge, hremaining⟩ := low
    by_cases balanced : (univ.filter (fun i => f i = false)).card = 5
    · have h22 : 22 ≤ ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧
          G.Adj p.1.val p.2.val)).card := by
        have hmore := hremaining balanced
        omega
      obtain ⟨c, hc⟩ := Erdos23DenseEdges.cut_of_twenty_two_cross_edges G maximal.1 v hv f hf h22
      exact ⟨c, hc.trans (by decide)⟩
    · obtain ⟨c, hc⟩ := Erdos23DenseEdges21.cut_of_twenty_one_unbalanced_cross_edges G maximal.1 v hv f hf balanced (by omega)
      exact ⟨c, hc.trans (by decide)⟩

end Erdos23DegreeElevenDenseReduction21


/- Split the remaining degree-eleven problem into sparse and balanced cases. -/
namespace OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R3_H1_R2_H2_R2_H2_R1
open Finset SimpleGraph
open scoped Classical BigOperators

/-- No proper remainder coloring has more than 20 cross edges. -/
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
  ∃ c : Fin 22 → Bool, (∑ i, ∑ j, if G.Adj i j ∧ c i = c j then (1 : ℕ) else 0) ≤ 34

/-- A degree-eleven remainder has a balanced proper coloring with 21 edges. -/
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
  (∃ (v : Fin 22), G.degree v = 11 ∧
    ∃ (f : ↥(↑((insert v (G.neighborFinset v))ᶜ : Finset (Fin 22)) : Set (Fin 22)) → Bool),
      (∀ i j, (G.induce (↑((insert v (G.neighborFinset v))ᶜ :
        Finset (Fin 22)) : Set (Fin 22))).Adj i j → f i ≠ f j) ∧
      (univ.filter (fun i => f i = false)).card = 5 ∧
      ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧
        G.Adj p.1.val p.2.val)).card = 21) →
  ∃ c : Fin 22 → Bool, (∑ i, ∑ j, if G.Adj i j ∧ c i = c j then (1 : ℕ) else 0) ≤ 34

theorem main : H1 → H2 → OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R3_H1_R2_H2_R2.H2 := by
  classical
  intro h1 h2
  apply Erdos23DegreeElevenDenseReduction21.reduction
  intro G maximal loss best extremal classes minimum sparse dense maximum eleven residual
  by_cases low : ∀ (v : Fin 22), G.degree v = 11 →
    ∀ (f : ↥(↑((insert v (G.neighborFinset v))ᶜ : Finset (Fin 22)) : Set (Fin 22)) → Bool),
      (∀ i j, (G.induce (↑((insert v (G.neighborFinset v))ᶜ :
        Finset (Fin 22)) : Set (Fin 22))).Adj i j → f i ≠ f j) →
      ((univ.product univ).filter (fun p => f p.1 = false ∧ f p.2 = true ∧
        G.Adj p.1.val p.2.val)).card ≤ 20
  · exact h1 G maximal extremal classes minimum sparse dense maximum eleven low
  · push Not at low
    obtain ⟨v, hv, f, hf, hlarge⟩ := low
    have condition := residual v hv f hf
    rcases condition with hsmall | ⟨balanced, hbound⟩
    · omega
    · exact h2 G maximal extremal classes minimum sparse dense maximum eleven ⟨v, hv, f, hf, balanced, by omega⟩

end OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R3_H1_R2_H2_R2_H2_R1
