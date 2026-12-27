import IntegerMinimum
namespace NumberCube
open Finset
variable {n : ℕ}

/-- A Latin square translates all line sums by the same signed amount. -/
def translate (C : Free.Array3 ℤ n) (a : ℤ) : Free.Array3 ℤ n :=
  fun x y z => C x y z + if z = x+y then a else 0

lemma translate_line [NeZero n] (C : Free.Array3 ℤ n) (a : ℤ) (l : Line n) :
    Free.line (translate C a) l = Free.line C l + a := by
  unfold Free.line translate
  split_ifs <;> rw [sum_add_distrib]
  · have eq (x : Fin n) : l.2.2 = x+l.2.1 ↔ l.2.2-l.2.1 = x := sub_eq_iff_eq_add.symm
    simp [eq]
  · have eq (y : Fin n) : l.2.2 = l.2.1+y ↔ l.2.2-l.2.1 = y := by
      rw [sub_eq_iff_eq_add,add_comm y]
    simp [eq]
  · simp

lemma translate_cost (C : Free.Array3 ℤ n) (a : ℤ) :
    Free.support (translate C a) ≤ Free.support C + n^2 := by
  have local_le (x y z : Fin n) :
      Free.live (translate C a x y z) ≤ Free.live (C x y z) + if z = x+y then 1 else 0 := by
    unfold translate Free.live
    split_ifs <;> omega
  apply le_trans (sum_le_sum fun x _ => sum_le_sum fun y _ => sum_le_sum fun z _ =>
    local_le x y z)
  simp [sum_add_distrib,Free.support,pow_two]

/-- Every starting integer is achievable at a cost of at most n² extra cells. -/
theorem any_start (n : ℕ) (hn : 2 ≤ n) (a : ℤ) :
    ∃ C : Free.Array3 ℤ n, Free.Distinct C ∧
      univ.image (Free.line C) = Icc a (a+3*(n : ℤ)^2-1) ∧
      Free.support C ≤ (if n=3 then 14 else 3*n^2/2)+n^2 ∧
      (0 ≤ a → ∀ i j k, 0 ≤ C i j k) := by
  have : NeZero n := ⟨by omega⟩
  obtain ⟨⟨C,hpos,hi,hr,hs⟩,_⟩ := integer_optimum n hn
  refine ⟨translate C a,?_,?_,(translate_cost C a).trans_eq (congrArg (· + n^2) hs),?_⟩
  · intro i j h
    rw [translate_line,translate_line] at h
    exact hi (add_right_cancel h)
  · ext z
    have h : z-a ∈ univ.image (Free.line C) ↔ z-a ∈ Icc (0:ℤ) (3*(n:ℤ)^2-1) := by rw [hr]
    rw [mem_Icc] at h
    rw [mem_image,mem_Icc]
    constructor
    · rintro ⟨i,_,rfl⟩
      rw [translate_line]
      have ht : Free.line C i ∈ Icc (0:ℤ) (3*(n:ℤ)^2-1) := hr ▸ mem_image_of_mem _ (mem_univ i)
      rw [mem_Icc] at ht
      omega
    · intro hz
      obtain ⟨i,hi,hv⟩ := mem_image.mp (h.mpr (by omega))
      exact ⟨i,hi,by rw [translate_line,hv]; omega⟩
  · intro ha i j k
    have := hpos i j k
    unfold translate
    split <;> omega

/-- At any odd order, avoiding a zero line sum rules out the rounded-down
support value. At order three the layer argument also works when zero occurs. -/
theorem odd_avoids_zero (n : ℕ) (ho : n%2 = 1) (C : Free.Array3 ℤ n)
    (hi : Free.Distinct C) (hz : ¬∃ l, Free.line C l = 0) :
    3*n^2/2 + 1 ≤ Free.support C := by
  have h := Free.charged C hi
  rw [Free.nozero hz] at h
  have hsq : n^2 % 2 = 1 := by rw [pow_two,Nat.mul_mod,ho]
  omega

end NumberCube
