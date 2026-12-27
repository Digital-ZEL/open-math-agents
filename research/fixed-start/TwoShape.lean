import Shifts

namespace NumberCube
open Finset

variable (C : Free.Array3 ℤ 2)

private lemma pair_sum {i j : Fin 2} (h : i ≠ j) (f : Fin 2 → ℤ) :
    ∑ r, f r = f i + f j := by
  fin_cases i <;> fin_cases j <;> simp_all [Fin.sum_univ_two, add_comm]

private lemma alongX {x X : Fin 2} (hx : x ≠ X) (y z : Fin 2) :
    Free.line C (0,y,z) = C x y z + C X y z :=
  pair_sum hx (fun i => C i y z)

private lemma alongY {y Y : Fin 2} (hy : y ≠ Y) (x z : Fin 2) :
    Free.line C (1,x,z) = C x y z + C x Y z :=
  pair_sum hy (fun i => C x i z)

private lemma alongZ {z Z : Fin 2} (hz : z ≠ Z) (x y : Fin 2) :
    Free.line C (2,x,y) = C x y z + C x y Z :=
  pair_sum hz (fun i => C x y i)

/-- Two zero entries cannot share a line, and on the same face opposite
zeros would make the sums on two incident lines coincide. -/
private lemma opposite_zeros (hi : Free.Distinct C) (hn : ∀ l, Free.line C l ≠ 0)
    (hs : Free.support C = 6) :
    ∃ x y z X Y Z, C x y z = 0 ∧ C X Y Z = 0 ∧ x ≠ X ∧ y ≠ Y ∧ z ≠ Z := by
  let P := fun p : Fin 2 × Fin 2 × Fin 2 => C p.1 p.2.1 p.2.2 = 0
  have hcard : 1 < #(univ.filter P) := by
    have h := card_filter_add_card_filter_not (s := univ) P
    have hh : #(univ.filter (fun p => ¬ P p)) = Free.support C := by
      simp only [card_filter, Fintype.sum_prod_type, Free.support, Free.live, P, ite_not]
    rw [hh, hs] at h
    simp at h
    omega
  obtain ⟨⟨x,y,z⟩,ha,⟨X,Y,Z⟩,hb,hne⟩ := one_lt_card.mp hcard
  have a : C x y z = 0 := (mem_filter.mp ha).2
  have b : C X Y Z = 0 := (mem_filter.mp hb).2
  by_cases hx : x = X
  · subst X
    by_cases hy : y = Y
    · subst Y
      have hz : z ≠ Z := by simpa using hne
      exact False.elim (hn (2,x,y) (by rw [alongZ C hz,a,b,add_zero]))
    by_cases hz : z = Z
    · subst Z
      exact False.elim (hn (1,x,z) (by rw [alongY C hy,a,b,add_zero]))
    have eq : Free.line C (1,x,z) = Free.line C (2,x,Y) := by
      rw [alongY C hy,alongZ C hz,a,b,zero_add,add_zero]
    have := hi eq
    simp at this
  by_cases hy : y = Y
  · subst Y
    by_cases hz : z = Z
    · subst Z
      exact False.elim (hn (0,y,z) (by rw [alongX C hx,a,b,add_zero]))
    have eq : Free.line C (0,y,z) = Free.line C (2,X,y) := by
      rw [alongX C hx,alongZ C hz,a,b,zero_add,add_zero]
    have := hi eq
    simp at this
  by_cases hz : z = Z
  · subst Z
    have eq : Free.line C (0,y,z) = Free.line C (1,X,z) := by
      rw [alongX C hx,alongY C hy,a,b,zero_add,add_zero]
    have := hi eq
    simp at this
  exact ⟨x,y,z,X,Y,Z,a,b,hx,hy,hz⟩

private def ringLines (x y z X Y Z : Fin 2) : List (Line 2) :=
  [(0,y,z),(2,X,Y),(1,x,z),(0,Y,Z),(2,x,y),(1,X,Z),
   (1,X,z),(0,Y,z),(2,x,Y),(1,x,Z),(0,y,Z),(2,X,y)]

private lemma perm_lines {x y z X Y Z : Fin 2} (hx : x ≠ X) (hy : y ≠ Y) (hz : z ≠ Z) :
    (ringLines x y z X Y Z).Perm (univ : Finset (Line 2)).toList := by
  have h : ∀ i j k I J K : Fin 2, i ≠ I → j ≠ J → k ≠ K →
      (ringLines i j k I J K).Nodup ∧ ∀ l : Line 2, l ∈ ringLines i j k I J K := by
    decide +kernel
  obtain ⟨nd,mem⟩ := h x y z X Y Z hx hy hz
  exact (List.perm_ext_iff_of_nodup nd (nodup_toList _)).mpr
    (fun l => iff_of_true (mem l) (mem_toList.mpr (mem_univ _)))

/-- When all twelve sums are distinct and nonzero, the six occupied cells
form a hexagon. Its vertex labels and adjacent sums give all twelve sums. -/
lemma two_shape (hi : Free.Distinct C) (hn : ∀ l, Free.line C l ≠ 0)
    (hs : Free.support C = 6) :
    ∃ a b c d e f : ℤ, [a,b,c,d,e,f,a+b,b+c,c+d,d+e,e+f,f+a].Perm
      ((univ : Finset (Line 2)).toList.map (Free.line C)) := by
  obtain ⟨x,y,z,X,Y,Z,a,b,hx,hy,hz⟩ := opposite_zeros C hi hn hs
  refine ⟨C X y z, C X Y z, C x Y z, C x Y Z, C x y Z, C X y Z, ?_⟩
  have h := (perm_lines hx hy hz).map (Free.line C)
  simpa only [ringLines, List.map_cons, List.map_nil, alongX C hx, alongY C hy,
    alongZ C hz, a, b, zero_add, add_zero, add_comm] using h

end NumberCube
