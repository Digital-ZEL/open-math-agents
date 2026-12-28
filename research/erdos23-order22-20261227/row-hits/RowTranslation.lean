import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.IntervalCases
/-! Translate a graph to multiplicities of rows at a fixed vertex. -/
namespace ChargeFlip
open Finset SimpleGraph
open scoped Classical
variable {V : Type} [DecidableEq V]
set_option maxHeartbeats 2000000

noncomputable def dn (G : SimpleGraph V) (S : Finset V) (i : V) := (S.filter (G.Adj i)).card
noncomputable def crossing (G : SimpleGraph V) (W A : Finset V) := ∑ i ∈ W \ A, dn G A i

omit [DecidableEq V] in
lemma swapDN (G : SimpleGraph V) (A B : Finset V) :
    (∑ i ∈ A, dn G B i) = ∑ i ∈ B, dn G A i := by
  simp only [dn,card_filter]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by simp only [G.adj_comm j i]

lemma addDN (G : SimpleGraph V) (A B : Finset V) (dis : Disjoint A B) (i : V) :
    dn G (A ∪ B) i = dn G A i + dn G B i := by
  unfold dn
  rw [filter_union,card_union_of_disjoint (Disjoint.mono (filter_subset _ _) (filter_subset _ _) dis)]

lemma soloInd (G : SimpleGraph V) (tri : G.CliqueFree 3) (Z : Finset V) (x : V) :
    ∀ i ∈ Z.filter (G.Adj x), ∀ j ∈ Z.filter (G.Adj x), ¬ G.Adj i j :=
  fun _ hi _ hj ij => tri _ (is3Clique_triple_iff.mpr ⟨(mem_filter.mp hi).2,(mem_filter.mp hj).2,ij⟩)


lemma volUnion (G : SimpleGraph V) (A C : Finset V) (dis : Disjoint A C) :
    (∑ i ∈ A ∪ C, dn G (A ∪ C) i) =
    (∑ i ∈ A, dn G A i)+(∑ i ∈ C, dn G C i)+2*∑ i ∈ C, dn G A i := by
  rw [sum_union dis]
  simp_rw [addDN G A C dis,sum_add_distrib,swapDN G A C]
  omega

noncomputable def residual (G : SimpleGraph V) (S : Finset V) (u v : V) :=
  S \ (S.filter (G.Adj u) ∪ S.filter (G.Adj v))

noncomputable def rowCost (U : Finset V) (u v : V) (M : Finset V) :=
  if u ∈ M ∨ v ∈ M then 0 else 1 + (M ∩ U).card

theorem rowBridge (G : SimpleGraph V) (W : Finset V) (tri : G.CliqueFree 3)
    (y : V) (hy : y ∈ W) (m : ℕ)
    (range : ∀ u ∈ W, ∀ v ∈ W, G.Adj u v →
      let D := residual G W u v
      10 ≤ (∑ i ∈ D, dn G D i) ∧ (∑ i ∈ D, dn G D i) ≤ 2*m) :
    let B := W.filter (G.Adj y)
    let T := (W \ B).erase y
    let row := fun q => T.filter (G.Adj q)
    ∀ x ∈ B, ∀ P : Finset (Finset V), (∀ q ∈ B.erase x, row q ∈ P) →
      ∃ z : Finset V → ℕ,
        (∑ M ∈ P, z M) + 1 = B.card ∧
        (∀ i ∈ T, dn G T i + (if i ∈ row x then 1 else 0) +
          (∑ M ∈ P, (if i ∈ M then 1 else 0) * z M) = dn G W i) ∧
        (∀ u ∈ T, ∀ v ∈ T, G.Adj u v →
          let U := residual G T u v
          let r := (∑ i ∈ U, dn G U i) + 2*(rowCost U u v (row x) +
            ∑ M ∈ P, rowCost U u v M * z M)
          10 ≤ r ∧ r ≤ 2*m) := by
  intro B T row x xb P cover
  let z := fun M => ((B.erase x).filter fun q => row q = M).card
  have group (f : Finset V → ℕ) :
      f (row x) + (∑ M ∈ P, f M * z M) = ∑ q ∈ B, f (row q) := by
    have a := sum_fiberwise_of_maps_to' (g := row) cover f
    simp only [sum_const,smul_eq_mul] at a
    simp_rw [mul_comm (f _) (z _)]
    rw [show (∑ M ∈ P, z M * f M) = _ from a,add_comm]
    exact sum_erase_add B (fun q => f (row q)) xb
  have bw : B ⊆ W := filter_subset _ _
  have tw : T ⊆ W := (erase_subset _ _).trans sdiff_subset
  have tb : Disjoint T B := Disjoint.mono_left (erase_subset _ _) sdiff_disjoint
  have ty : y ∉ T := notMem_erase _ _
  have byy : y ∉ B := fun h => G.loopless.irrefl y (mem_filter.mp h).2
  have part : (T ∪ {y}) ∪ B = W := by
    rw [union_singleton,show insert y T = W \ B from insert_erase (mem_sdiff.mpr ⟨hy,byy⟩),
        sdiff_union_of_subset bw]
  have sep : Disjoint (T ∪ {y}) B := disjoint_union_left.mpr ⟨tb,disjoint_singleton_left.mpr byy⟩
  have noty (i : V) (hi : i ∈ T) : ¬G.Adj i y :=
    fun h => disjoint_left.mp tb hi (mem_filter.mpr ⟨tw hi,h.symm⟩)
  refine ⟨z,?_,?_,?_⟩
  · have h := group (fun _ => 1)
    simpa [add_comm] using h
  · intro i hi
    have a := group (fun M => if i ∈ M then 1 else 0)
    have b : (∑ q ∈ B, if i ∈ row q then 1 else 0) = dn G B i := by
      unfold dn
      rw [card_filter]
      exact sum_congr rfl fun q _ => by simp [row,hi,G.adj_comm q i]
    have d := addDN G (T ∪ {y}) B sep i
    rw [part,addDN G T {y} (disjoint_singleton_right.mpr ty),
      show dn G {y} i = 0 by simp [dn,noty i hi]] at d
    omega
  · intro u hu v hv uv U r
    let C := B.filter fun q => ¬ (u ∈ row q ∨ v ∈ row q)
    have cb : C ⊆ B := filter_subset _ _
    have ut : U ⊆ T := sdiff_subset
    have yu : y ∉ U := fun h => ty (ut h)
    have split : residual G W u v = (U ∪ {y}) ∪ C := by
      ext i
      have h : i ∈ W ↔ (i ∈ T ∨ i = y) ∨ i ∈ B := by
        rw [← part]; simp only [mem_union,mem_singleton]
      simp only [U,residual,C,row,mem_union,mem_singleton,mem_sdiff,mem_filter,hu,hv,
        true_and,G.adj_comm i u,G.adj_comm i v]
      by_cases e : i = y
      · subst i; simp [hy,noty u hu,noty v hv]
      · simp only [h,e]; tauto
    have a := volUnion G (U ∪ {y}) C (Disjoint.mono
      (union_subset_union ut (Subset.refl _)) cb sep)
    have b := volUnion G U {y} (disjoint_singleton_right.mpr yu)
    have zy : dn G U y = 0 := card_eq_zero.mpr (filter_eq_empty_iff.mpr
      fun j hj e => noty j (ut hj) e.symm)
    simp only [sum_singleton,add_zero,mul_zero,zy,show dn G {y} y = 0 by simp [dn]] at b
    have zc : (∑ i ∈ C, dn G C i) = 0 := sum_eq_zero fun i hi =>
      card_eq_zero.mpr (filter_eq_empty_iff.mpr fun j hj => soloInd G tri W y i (cb hi) j (cb hj))
    have cost : (∑ q ∈ B, rowCost U u v (row q)) = ∑ q ∈ C, dn G (U ∪ {y}) q := by
      unfold C
      rw [sum_filter (s := B)]
      refine sum_congr rfl fun q hq => ?_
      have yy : dn G {y} q = 1 := by
        unfold dn
        rw [card_filter,sum_singleton,if_pos (mem_filter.mp hq).2.symm]
      have eq : row q ∩ U = U.filter (G.Adj q) := by
        unfold row
        rw [filter_inter,inter_eq_right.mpr ut]
      rw [addDN G U {y} (disjoint_singleton_right.mpr yu),yy]
      by_cases hit : u ∈ row q ∨ v ∈ row q <;> simp only [rowCost,hit,if_true,not_true_eq_false,if_false,not_false_eq_true,eq,dn,add_comm]
    have rr := range u (tw hu) v (tw hv) uv
    dsimp only at rr
    rw [split,a,b,zc,add_zero,← cost,← group (rowCost U u v)] at rr
    exact rr
end ChargeFlip
