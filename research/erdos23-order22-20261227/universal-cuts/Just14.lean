import Columns14
import Average14
/-! Justification of the simultaneous check of all independent attachments. -/
/-! Soundness of the packed cost checker. -/
namespace Quick14
open Core14
set_option maxHeartbeats 2000000
set_option exponentiation.threshold 16384

lemma col_bit (j : Nat) (hj : j < 16384) (i : I) :
    (col i).testBit j = bit j i := by
  have h := List.all_eq_true.mp columns j (List.mem_range.mpr hj)
  exact eq_of_beq (List.all_eq_true.mp h i (by simp))

lemma join_bit {α : Type} (xs : List α) (f : α → Nat) (j : Nat) :
    (joinBits xs f).testBit j = true ↔ ∃ i ∈ xs, (f i).testBit j = true := by
  induction xs with
  | nil => simp [joinBits]
  | cons a l ih =>
    change (f a ||| joinBits l f).testBit j = true ↔ _
    simp [Nat.testBit_or,ih]

lemma full_bit (j : Nat) (hj : j < 16384) : full.testBit j = true := by
  rw [full,Nat.testBit_two_pow_sub_one,decide_eq_true hj]

lemma justifyCover (r : Row) (ok : covered r = true) : covers r = true := by
  refine List.all_eq_true.mpr fun j h => ?_
  have hj := List.mem_range.mp h
  have h1 : (bad r.g ||| joinBits r.maxes down).testBit j = true := by
    rw [show bad r.g ||| joinBits r.maxes down = full from eq_of_beq ok]
    exact full_bit j hj
  rw [Nat.testBit_or,Bool.or_eq_true] at h1
  rw [Bool.or_eq_true]
  rcases h1 with hbad | hgood
  · left
    obtain ⟨x,hx,bx⟩ := (join_bit _ _ _).mp hbad
    rw [Nat.testBit_and,col_bit j hj,Bool.and_eq_true] at bx
    obtain ⟨y,hy,by'⟩ := (join_bit _ _ _).mp bx.2
    have e : edge r.g x y = true := by
      by_contra he
      simp [he] at by'
    simp only [if_pos e,col_bit j hj] at by'
    refine List.any_eq_true.mpr ⟨x,hx,Bool.and_eq_true_iff.mpr ⟨bx.1,?_⟩⟩
    have nonzero : ((r.g >>> (14*x.val)) &&& j) ≠ 0 := by
      intro hz
      have z := congrArg (fun m : Nat => m.testBit y.val) hz
      unfold edge at e
      unfold bit at by'
      simp [Nat.testBit_and,Nat.testBit_shiftRight,e,by'] at z
    simpa using nonzero
  · right
    obtain ⟨m,hm,bm⟩ := (join_bit _ _ _).mp hgood
    unfold down at bm
    rw [Nat.testBit_xor,full_bit j hj] at bm
    refine List.any_eq_true.mpr ⟨m,hm,beq_iff_eq.mpr ?_⟩
    apply Nat.eq_of_testBit_eq
    intro k
    rw [Nat.testBit_and]
    by_cases hk : k < 14
    · cases a : j.testBit k
      · simp
      cases b : m.testBit k
      · let i : I := ⟨k,hk⟩
        have present : (joinBits (List.finRange 14) (fun x => if bit m x then 0 else col x)).testBit j = true := by
          refine (join_bit _ _ _).mpr ⟨i,by simp,?_⟩
          rw [if_neg (show ¬ bit m i = true by simp [bit,i,b]), col_bit j hj]
          exact a
        rw [present] at bm
        exact False.elim (Bool.false_ne_true bm)
      rfl
    · have small : j < 2^k := lt_of_lt_of_le (show j < 2^14 from hj)
        (Nat.pow_le_pow_right (by decide) (by omega))
      simp [Nat.testBit_lt_two_pow small]

lemma pop_eq (m : Nat) : pop m = cnt m := by
  have h : pop (m%16384) = cnt (m%16384) :=
    eq_of_beq (List.all_eq_true.mp population _ (List.mem_range.mpr (Nat.mod_lt m (by decide))))
  have eq : pop m = pop (m%16384) := by simp [pop]
  rw [eq,h]
  unfold cnt
  apply congrArg List.sum
  apply List.map_congr_left
  intro i _
  unfold bit
  rw [show (16384:Nat)=2^14 by decide,Nat.testBit_mod_two_pow]
  simp [i.isLt]

lemma inner_eq (g s : Nat) : inner g s = base g s := by
  unfold inner base
  apply congrArg List.sum
  apply List.map_congr_left
  intro x _
  rw [pop_eq]
  unfold cnt
  apply congrArg List.sum
  apply List.map_congr_left
  intro y _
  have mask : Nat.testBit 16383 y.val = true := by
    rw [show (16383:ℕ) = 2^14-1 by decide,Nat.testBit_two_pow_sub_one,decide_eq_true y.isLt]
  unfold bit edge
  cases a : s.testBit x.val <;> cases b : s.testBit y.val <;>
    simp [Nat.testBit_and,Nat.testBit_shiftRight,Nat.testBit_xor,b,mask]

lemma justify (r : Row) (ok : good r = true) : Core14.cert r = true := by
  obtain ⟨left,hit⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨positive,cv⟩ := Bool.and_eq_true_iff.mp left
  refine Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨positive,justifyCover r cv⟩,?_⟩
  refine List.all_eq_true.mpr fun m hm => decide_eq_true ?_
  have less := of_decide_eq_true (List.all_eq_true.mp hit m hm)
  simp only [inner_eq,price,pop_eq] at less
  exact less
end Quick14
