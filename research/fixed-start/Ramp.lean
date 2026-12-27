import Shifts

namespace NumberCube
open Finset

private lemma reindex_interval (a : ℤ) (s : ℕ) (f : ℤ → ℤ) :
    (∑ x ∈ Icc a (a + 2*(s : ℤ) - 1), f x) = ∑ i ∈ range (2*s), f (a + (i:ℤ)) := by
  symm
  refine sum_bij (fun i _ => a + (i:ℤ)) ?_ ?_ ?_ (fun _ _ => rfl)
  · intro i hi
    rw [mem_range] at hi
    rw [mem_Icc]
    omega
  · intro i _ j _ he
    omega
  · intro x hx
    rw [mem_Icc] at hx
    exact ⟨(x-a).toNat,mem_range.mpr (by omega),by omega⟩

private lemma twice_range (s : ℕ) :
    2 * (∑ i ∈ range s, (i : ℤ)) = (s:ℤ) * ((s:ℤ)-1) := by
  induction s with
  | zero => simp
  | succ s ih =>
    rw [sum_range_succ,mul_add,ih,Nat.cast_succ]
    ring

theorem interval_sum (a : ℤ) (s : ℕ) :
    (∑ x ∈ Icc a (a + 2*(s : ℤ) - 1), x) = (s:ℤ) * (2*a + 2*(s : ℤ) - 1) := by
  rw [reindex_interval a s (fun x => x),sum_add_distrib,sum_const,card_range,Int.nsmul_eq_mul]
  have h := twice_range (2*s)
  push_cast at h ⊢
  apply mul_left_cancel₀ (by decide : (2:ℤ) ≠ 0)
  rw [mul_add,h]
  ring

theorem ramp_sum (a : ℤ) (s : ℕ) :
    2 * (∑ x ∈ Icc a (a + 2*(s : ℤ) - 1), max (a + (s:ℤ) - x) 0) =
      (s:ℤ) * ((s:ℤ)+1) := by
  let f (x : ℤ) := max (a + (s:ℤ) - x) 0
  have lo : (∑ i ∈ range s, f (a + (i:ℤ))) = ∑ i ∈ range s, ((s:ℤ) - i) := by
    refine sum_congr rfl fun i hi => ?_
    rw [mem_range] at hi
    unfold f
    rw [max_eq_left (by omega)]
    omega
  have hi : (∑ i ∈ range s, f (a + ((s+i:ℕ):ℤ))) = 0 := by
    refine sum_eq_zero fun i _ => ?_
    exact max_eq_right (by omega)
  rw [reindex_interval a s f,two_mul s,sum_range_add,lo,hi,add_zero,
    sum_sub_distrib,sum_const,card_range,Int.nsmul_eq_mul,mul_sub,twice_range]
  ring

end NumberCube
