import Weighted
import Mathlib.Tactic.Linarith

namespace NumberCube
open Finset
namespace Weighted

private lemma left_tail (a N q : ℤ) (hq : 1 ≤ q) (hu : q ≤ N) :
    2 * (∑ x ∈ Icc a (a+N-1), max (a+q-1-x) 0) = q*(q-1) := by
  let J := Icc a (a+q-1)
  let f := fun x => max (a+q-1-x) 0
  have cut : ∑ x ∈ J, f x = ∑ x ∈ Icc a (a+N-1), f x := by
    refine sum_subset ?_ ?_
    · intro i hi
      simp only [J,mem_Icc] at hi ⊢
      omega
    · intro i hi ho
      simp only [J,mem_Icc] at hi ho
      unfold f
      omega
  have flip : (∑ x ∈ J, f x) = ∑ x ∈ J, (x-a) := by
    refine sum_bij (fun x _ => 2*a+q-1-x) ?_ ?_ ?_ ?_
    · intro x hx
      simp only [J,mem_Icc] at hx ⊢
      omega
    · intro x _ y _ he
      omega
    · intro x hx
      simp only [J,mem_Icc] at hx
      exact ⟨2*a+q-1-x,mem_Icc.mpr (by omega),by omega⟩
    · intro x hx
      simp only [J,mem_Icc] at hx
      unfold f
      omega
  have card : (J.card : ℤ) = q := by unfold J; rw [Int.card_Icc]; omega
  change 2 * (∑ x ∈ Icc a (a+N-1), f x) = _
  rw [← cut,two_mul]
  nth_rw 2 [flip]
  rw [← sum_add_distrib]
  calc
    _ = ∑ _ ∈ J, (q-1) := by
      refine sum_congr rfl fun i hi => ?_
      simp only [J,mem_Icc] at hi
      unfold f
      omega
    _ = _ := by rw [sum_const,Int.nsmul_eq_mul,card]

lemma fee_sum (a N q : ℤ) (hq : 1 ≤ q) (hu : q ≤ N) :
    2 * (∑ t ∈ Icc a (a+N-1), fee (a+q-1) (a+3*q-N-2) t) =
      10 * (a+3*q-N-2) * N - 3*q*(q-1) := by
  have hc : ((Icc a (a+N-1)).card : ℤ) = N := by rw [Int.card_Icc]; omega
  have lo := left_tail a N q hq hu
  have hi : (∑ t ∈ Icc a (a+N-1), max (t-(2*(a+q-1)-(a+3*q-N-2))) 0) =
      ∑ t ∈ Icc a (a+N-1), max (a+q-1-t) 0 := by
    refine sum_bij (fun t _ => 2*a+N-1-t) ?_ ?_ ?_ ?_
    · intro x hx
      rw [mem_Icc] at hx ⊢
      omega
    · intro x _ y _ he
      omega
    · intro x hx
      rw [mem_Icc] at hx
      exact ⟨2*a+N-1-x,mem_Icc.mpr (by omega),by omega⟩
    · intro x _
      omega
  simp only [fee,sum_sub_distrib,sum_const,Int.nsmul_eq_mul,hc,← mul_sum,hi]
  linarith only [lo]

end Weighted

/-- If q units are missing from the budget of five per line, the
prescribed first sum obeys a linear upper bound. No sign constraint
is imposed on the entries. -/
theorem deficit_limit {n s : ℕ} {a q : ℤ} (hs : s ∈ fixedSupport n a)
    (ha : 0 < a) (hq : 1 ≤ q) (hu : q ≤ 3*(n:ℤ)^2)
    (hm : q + 9*(s:ℤ) ≤ 15*(n:ℤ)^2) :
    2*a + 3*q ≤ 6*(n:ℤ)^2 + 1 := by
  obtain ⟨C,hi,hr,rfl⟩ := hs
  let N := 3*(n:ℤ)^2
  let b := a+3*q-N-2
  by_cases hb : b < 0
  · unfold b N at hb
    omega
  have hp (l : Line n) : a ≤ Free.line C l := by
    have hx := mem_image_of_mem (Free.line C) (mem_univ l)
    rw [hr,mem_Icc] at hx
    exact hx.1
  have bound := Weighted.budget C hi a (a+q-1) b ha (by omega) hp
  have hsum := Weighted.fee_sum a N q hq hu
  have hinj : Set.InjOn (Free.line C) ↑(univ : Finset (Line n)) := hi.injOn
  rw [← show univ.image (Free.line C) = Icc a (a+N-1) from hr,sum_image hinj] at hsum
  have hm' : q + 9*(Free.support C:ℤ) ≤ 5*N := by unfold N; omega
  have h : 2*b*q ≤ 3*q*(q-1) := by
    have hm'' := mul_le_mul_of_nonneg_left hm' (le_of_not_gt hb)
    change 2*(∑ x, Weighted.fee (a+q-1) b (Free.line C x)) = 10*b*N-3*q*(q-1) at hsum
    linarith only [bound,hsum,hm'']
  have : 2*b ≤ 3*(q-1) := by
    apply le_of_mul_le_mul_right _ (show 0 < q by omega)
    linarith only [h]
  unfold b N at this
  omega

end NumberCube
