import Shifts

namespace NumberCube
open Finset
variable {n : ℕ}

/-- The cyclic Latin squares indexed by the offset partition the whole cube. -/
def offset (C : Free.Array3 ℤ n) (a : ℤ) (b : Fin n) : Free.Array3 ℤ n :=
  fun x y z => C x y z + if z = x+y+b then a else 0

lemma offset_line [NeZero n] (C : Free.Array3 ℤ n) (a : ℤ) (b : Fin n) (l : Line n) :
    Free.line (offset C a b) l = Free.line C l + a := by
  unfold Free.line offset
  split_ifs <;> rw [sum_add_distrib]
  · have eq (x : Fin n) : l.2.2 = x+l.2.1+b ↔ l.2.2-b-l.2.1 = x := by
      rw [sub_eq_iff_eq_add, sub_eq_iff_eq_add]
    simp [eq]
  · have eq (y : Fin n) : l.2.2 = l.2.1+y+b ↔ l.2.2-b-l.2.1 = y := by
      rw [sub_eq_iff_eq_add, sub_eq_iff_eq_add, add_comm y]
    simp [eq]
  · simp

/-- A zero can become occupied for at most one offset. An occupied cell
contributes at most once per offset, with cancellation allowed. -/
private lemma offset_cell [NeZero n] (C : Free.Array3 ℤ n) (a : ℤ) (x y z : Fin n) :
    (∑ b, Free.live (offset C a b x y z)) + Free.live (C x y z) ≤
      n * Free.live (C x y z) + 1 := by
  by_cases h : C x y z = 0
  · have eq (b : Fin n) : z = x+y+b ↔ z-(x+y) = b := by
      rw [sub_eq_iff_eq_add, add_comm b]
    have hb (b : Fin n) : Free.live (offset C a b x y z) ≤ if z-(x+y) = b then 1 else 0 := by
      unfold Free.live offset
      simp only [eq,h]
      split_ifs <;> omega
    apply Nat.add_le_add_right (sum_le_sum (fun b _ => hb b)) _ |>.trans
    simp [Free.live,h]
  · have hb (b : Fin n) : Free.live (offset C a b x y z) ≤ 1 := by
      unfold Free.live
      split <;> omega
    apply Nat.add_le_add_right (sum_le_sum (fun b _ => hb b)) _ |>.trans
    simp [Free.live,h]

private lemma transpose_offsets (f : Fin n → Fin n → Fin n → Fin n → ℕ) :
    (∑ b, ∑ x, ∑ y, ∑ z, f b x y z) = ∑ x, ∑ y, ∑ z, ∑ b, f b x y z := by
  rw [sum_comm]
  refine sum_congr rfl fun x _ => ?_
  rw [sum_comm]
  exact sum_congr rfl fun y _ => sum_comm

lemma offset_total [NeZero n] (C : Free.Array3 ℤ n) (a : ℤ) :
    (∑ b, Free.support (offset C a b)) + Free.support C ≤ n * (Free.support C + n^2) := by
  have h := sum_le_sum (s := univ) (fun x _ => sum_le_sum (s := univ) (fun y _ =>
    sum_le_sum (s := univ) (fun z _ => offset_cell C a x y z)))
  unfold Free.support
  rw [transpose_offsets, Nat.mul_add]
  simpa only [sum_add_distrib,← mul_sum,sum_const,card_univ,Fintype.card_fin,
    smul_eq_mul,mul_one,pow_two] using h

lemma offset_cost [NeZero n] (C : Free.Array3 ℤ n) (a : ℤ) :
    ∃ b, n * Free.support (offset C a b) + Free.support C ≤ n * (Free.support C + n^2) := by
  obtain ⟨b,_,hb⟩ := exists_min_image univ (fun t => Free.support (offset C a t)) univ_nonempty
  refine ⟨b,le_trans (Nat.add_le_add_right ?_ _) (offset_total C a)⟩
  simpa only [sum_const,card_univ,Fintype.card_fin,smul_eq_mul] using sum_le_sum hb

/-- Translating an optimum by a suitable cyclic Latin square saves at least
the average overlap. The support inequality is cleared of denominators. -/
theorem overlap_start (n : ℕ) (hn : 2 ≤ n) (a : ℤ) :
    ∃ C : Free.Array3 ℤ n, Free.Distinct C ∧
      univ.image (Free.line C) = Icc a (a+3*(n : ℤ)^2-1) ∧
      n * Free.support C + (if n=3 then 14 else 3*n^2/2) ≤
        n * ((if n=3 then 14 else 3*n^2/2)+n^2) ∧
      (0 ≤ a → ∀ i j k, 0 ≤ C i j k) := by
  have : NeZero n := ⟨by omega⟩
  obtain ⟨⟨C,hpos,hi,hr,hs⟩,_⟩ := integer_optimum n hn
  obtain ⟨b,hb⟩ := offset_cost C a
  rw [hs] at hb
  refine ⟨offset C a b,?_,?_,hb,?_⟩
  · intro i j h
    rw [offset_line,offset_line] at h
    exact hi (add_right_cancel h)
  · ext z
    have h : z-a ∈ univ.image (Free.line C) ↔ z-a ∈ Icc (0:ℤ) (3*(n:ℤ)^2-1) := by rw [hr]
    rw [mem_image,mem_Icc] at h ⊢
    simp only [offset_line, ← eq_sub_iff_add_eq]
    exact h.trans (by omega)
  · intro ha i j k
    have := hpos i j k
    unfold offset
    split <;> omega

end NumberCube
