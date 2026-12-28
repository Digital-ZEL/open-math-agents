import GraphCost
import Just14
/-! Relabeling and conversion to unordered edges. -/
namespace Core14.Universal
open Finset SimpleGraph
open scoped Classical
variable {V : Type} [LinearOrder V]
set_option maxHeartbeats 4000000
lemma transfer (T : Finset V) (e : I ≃ ↥(T : Set V)) (f : V → ℕ) :
    (∑ i ∈ T, f i) = ((List.finRange 14).map fun i => f (e i).val).sum := by
  rw [Finset.sum_subtype T (fun _ => Iff.rfl),← List.sum_toFinset _ (List.nodup_finRange 14),
    List.toFinset_finRange]
  exact (Fintype.sum_equiv e _ _ (fun _ => rfl)).symm

lemma fee_eq (T S J : Finset V) (e : I ≃ ↥(T : Set V)) (sub : J ⊆ T) (m s : ℕ)
    (inc : ∀ x, bit m x = decide ((e x).val ∈ J))
    (mem : ∀ x, (e x).val ∈ S ↔ bit s x = true) :
    GraphCost.fee J S = fee m s := by
  have left : (J ∩ S).card = cnt (m &&& s) := by
    have eq : J ∩ S = T.filter (fun x => x ∈ J ∧ x ∈ S) := by
      ext x
      simp only [mem_inter,mem_filter]
      exact ⟨fun z => ⟨sub z.1,z⟩,fun z => z.2⟩
    rw [eq,card_filter,transfer T e]
    unfold cnt
    apply congrArg List.sum
    apply List.map_congr_left
    intro x _
    have h := inc x
    unfold bit at h ⊢
    simp only [Nat.testBit_and,h,Bool.and_eq_true,decide_eq_true_eq,mem,bit]
  have right : (J \ S).card = cnt (m &&& (16383 ^^^ s)) := by
    have eq : J \ S = T.filter (fun x => x ∈ J ∧ x ∉ S) := by
      ext x
      simp only [mem_sdiff,mem_filter]
      exact ⟨fun z => ⟨sub z.1,z⟩,fun z => z.2⟩
    rw [eq,card_filter,transfer T e]
    unfold cnt
    apply congrArg List.sum
    apply List.map_congr_left
    intro x _
    have h := inc x
    have mask : Nat.testBit 16383 x.val = true := by
      rw [show (16383:ℕ) = 2^14-1 by decide,Nat.testBit_two_pow_sub_one,decide_eq_true x.isLt]
    unfold bit at h ⊢
    simp only [Nat.testBit_and,Nat.testBit_xor,h,mask,Bool.and_eq_true,decide_eq_true_eq,mem,bit]
    cases s.testBit x.val <;> simp
  unfold GraphCost.fee fee
  rw [left,right]

theorem fromRow (G : SimpleGraph V) (T : Finset V) {α : Type} (N : Finset α) (A : α → Finset V)
    (n : N.card = 7) (fr : ∀ i ∈ N, A i ⊆ T ∧ GraphCost.Free G (A i))
    (r : Row) (ok : Quick14.good r = true) (e : I ≃ ↥(T : Set V))
    (relabel : ∀ x y, G.Adj (e x).val (e y).val ↔ edge r.g x y = true) :
    ∃ S ⊆ T, GraphCost.loss G T S + ∑ i ∈ N, GraphCost.fee (A i) S ≤ 17 := by
  choose m bound inc using fun i : α => code (fun x => decide ((e x).val ∈ A i))
  have ind : ∀ i ∈ N, ∀ x y, bit (m i) x → bit (m i) y → edge r.g x y = false := by
    intro i hi x y a b
    apply Bool.eq_false_iff.mpr
    intro xy
    unfold bit at a b
    rw [inc] at a b
    exact (fr i hi).2 _ (of_decide_eq_true a) _ (of_decide_eq_true b) ((relabel x y).mpr xy)
  obtain ⟨s,hs⟩ := average N n r (Quick14.justify r ok) m (fun i _ => bound i) ind
  let S := (univ.filter (fun x => bit s x = true)).image (fun x => (e x).val)
  have mem (x : I) : (e x).val ∈ S ↔ bit s x = true := by
    constructor
    · intro hx
      obtain ⟨y,hy,eq⟩ := mem_image.mp hx
      have yx := e.injective (Subtype.ext eq)
      exact yx ▸ (mem_filter.mp hy).2
    · intro h
      exact mem_image.mpr ⟨x,mem_filter.mpr ⟨mem_univ _,h⟩,rfl⟩
  have sub : S ⊆ T := by
    intro i hi
    obtain ⟨x,_,rfl⟩ := mem_image.mp hi
    exact (e x).property
  have internal : GraphCost.inside G T S = base r.g s := by
    unfold GraphCost.inside base
    rw [transfer T e]
    congr 1
    apply List.map_congr_left
    intro i _
    rw [transfer T e]
    apply congrArg List.sum
    apply List.map_congr_left
    intro j _
    simp only [mem,relabel,Bool.and_eq_true,beq_iff_eq]
    cases bit s i <;> cases bit s j <;> simp
  have cost : (∑ i ∈ N, GraphCost.fee (A i) S) = ∑ i ∈ N, fee (m i) s :=
    sum_congr rfl fun i hi => fee_eq T S (A i) e (fr i hi).1 (m i) s (inc i) mem
  refine ⟨S,sub,?_⟩
  have eq := GraphCost.twice G T S
  omega
end Core14.Universal
