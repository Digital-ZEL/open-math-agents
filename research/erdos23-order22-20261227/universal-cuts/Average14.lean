import Mathlib
import Cert14
/-! Soundness of the finite weighted cut test. -/
namespace Core14
open Finset

lemma code {n : ℕ} (f : Fin n → Bool) :
    ∃ m : ℕ, m < 2^n ∧ ∀ i, m.testBit i.val = f i := by
  induction n with
  | zero => exact ⟨0,by decide,fun i => Fin.elim0 i⟩
  | succ n ih =>
    obtain ⟨m,hm,h⟩ := ih (fun i => f i.succ)
    refine ⟨Nat.bit (f 0) m, ?_, ?_⟩
    · rw [Nat.bit_val,pow_succ]
      cases f 0 <;> simp <;> omega
    · refine Fin.cases ?_ (fun i => ?_)
      · exact Nat.testBit_bit_zero _ _
      · exact (Nat.testBit_bit_succ i.val _ _).trans (h i)

lemma noEdge (g j : ℕ) (hj : j < 16384)
    (ind : ∀ x y, bit j x → bit j y → edge g x y = false) :
    containsEdge g j = false := by
  apply Bool.eq_false_iff.mpr
  intro h
  obtain ⟨i,_,hi⟩ := List.any_eq_true.mp h
  obtain ⟨b,nz⟩ := Bool.and_eq_true_iff.mp hi
  have z : (g >>> (14 * i.val)) &&& j = 0 := by
    apply Nat.eq_of_testBit_eq
    intro k
    rw [Nat.testBit_and, Nat.testBit_shiftRight]
    by_cases hk : k < 14
    · cases hy : j.testBit k
      · simp
      · have e := ind i ⟨k,hk⟩ b hy
        change g.testBit (14 * i.val + k) = false at e
        simp [e]
    · have lt : j < 2 ^ k := lt_of_lt_of_le (show j < 2^14 from hj)
        (Nat.pow_le_pow_right (by decide) (by omega))
      simp [Nat.testBit_lt_two_pow lt]
  simp [z] at nz

lemma cntMonotone {j m : ℕ} (h : j &&& m = j) (s : ℕ) :
    cnt (j &&& s) ≤ cnt (m &&& s) := by
  apply List.sum_le_sum
  intro i _
  have hi := congrArg (fun t : ℕ => t.testBit i.val) h
  simp only [bit,Nat.testBit_and] at hi ⊢
  cases a : j.testBit i.val <;> cases b : m.testBit i.val <;>
    simp [a,b] at hi ⊢

lemma forOne (r : Row) (ok : cert r = true) (j : ℕ) (hj : j < 16384)
    (ind : ∀ x y, bit j x → bit j y → edge r.g x y = false) :
    (r.cuts.map fun c => c.2 * (base r.g c.1 + 14 * fee j c.1)).sum < 36 * wt r := by
  obtain ⟨hc,he⟩ := Bool.and_eq_true_iff.mp ok
  have cov : covers r = true := (Bool.and_eq_true_iff.mp hc).2
  have sub := List.all_eq_true.mp cov j (List.mem_range.mpr hj)
  rw [noEdge _ _ hj ind, Bool.false_or] at sub
  obtain ⟨m,hm,h⟩ := List.any_eq_true.mp sub
  have hit := of_decide_eq_true (List.all_eq_true.mp he m hm)
  refine lt_of_le_of_lt (List.sum_le_sum ?_) hit
  intro c _
  have eq := eq_of_beq h
  exact Nat.mul_le_mul_left _ (Nat.add_le_add_left
    (Nat.mul_le_mul_left _ (min_le_min (cntMonotone eq _)
      (Nat.add_le_add_left (cntMonotone eq _) _))) _)

lemma swapSums {α : Type} (N : Finset α) (L : List (ℕ × ℕ))
    (f : α → ℕ × ℕ → ℕ) :
    (∑ i ∈ N, (L.map (f i)).sum) = (L.map fun c => ∑ i ∈ N, f i c).sum := by
  induction L with
  | nil => simp
  | cons c cs ih => simp only [List.map_cons,List.sum_cons,sum_add_distrib,ih]

lemma average {α : Type} (N : Finset α) (n : N.card = 7) (r : Row) (ok : cert r = true)
    (m : α → ℕ) (bound : ∀ i ∈ N, m i < 16384)
    (ind : ∀ i ∈ N, ∀ x y, bit (m i) x → bit (m i) y → edge r.g x y = false) :
    ∃ s : ℕ, base r.g s + 2 * ∑ i ∈ N, fee (m i) s < 36 := by
  have strict := sum_lt_sum_of_nonempty (show N.Nonempty from card_pos.mp (by omega))
    (fun i hi => forOne r ok (m i) (bound i hi) (ind i hi))
  rw [sum_const, smul_eq_mul, n] at strict
  let f (i : α) (c : ℕ × ℕ) := c.2 * (base r.g c.1 + 14 * fee (m i) c.1)
  change (∑ i ∈ N, (r.cuts.map (f i)).sum) < _ at strict
  rw [swapSums N r.cuts f] at strict
  by_contra! bad
  have lower : (r.cuts.map fun c => 7 * 36 * c.2).sum ≤
      (r.cuts.map fun c => ∑ i ∈ N, f i c).sum := by
    apply List.sum_le_sum
    intro c _
    unfold f
    rw [← mul_sum, sum_add_distrib, sum_const, smul_eq_mul, n, ← mul_sum]
    calc
      _ ≤ 7 * (base r.g c.1 + 2 * ∑ i ∈ N, fee (m i) c.1) * c.2 :=
        Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (bad c.1))
      _ = _ := by ring
  rw [List.sum_map_mul_left, mul_assoc] at lower
  exact (not_lt_of_ge lower) strict
end Core14
