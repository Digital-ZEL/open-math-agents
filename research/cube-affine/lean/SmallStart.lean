import HalfFifteen

namespace NumberCube.Half

private theorem fillBoundary (q : ℕ) (m T : ℤ) (F : List Row) (V : ℤ → Row)
    (hm : 0 ≤ m) (hq : (q:ℤ) = m + F.length)
    (hc : ∀ x : ℤ, 0 ≤ x → x < 12*(q:ℤ) → x ∈ F.flatMap (marks T) ∨
      ∃ i : ℤ, (0 ≤ i ∧ i < m) ∧ x ∈ marks T (V i)) : Covers q T := by
  let R := fun j : Fin q => if h : j.val < F.length then F[j.val] else V (j.val - (F.length:ℤ))
  refine ⟨R, ?_⟩
  intro x hx hy
  rcases hc x hx hy with h|⟨i,⟨hi,hj⟩,h⟩
  · obtain ⟨v,hv,hw⟩ := List.mem_flatMap.mp h
    obtain ⟨j,hj,rfl⟩ := List.mem_iff_getElem.mp hv
    refine ⟨⟨j,by omega⟩,?_⟩
    simpa only [R,dif_pos hj] using hw
  · refine ⟨⟨F.length+i.toNat,by omega⟩,?_⟩
    have hs : ¬ F.length+i.toNat < F.length := by omega
    simp only [R,dif_neg hs,show ((F.length+i.toNat:ℕ):ℤ) - F.length = i by omega]
    exact h

set_option maxHeartbeats 12000000

private def fixed0 (m : ℤ) : List Row :=
  [⟨8*m+8, 2*m+1, 3*m+3, 0, 7*m+6, 2*m+2⟩]

private def moving0 (m i : ℤ) : Row :=
  ⟨2*m+3 + i, 8*m+9 + i, 2*m-1 - 2*i, 4*m+5 + i, 6*m+6 + i, 2*m - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+1) :
    Covers q (0*m+(1)) := by
  apply fillBoundary q m _ (fixed0 m) (moving0 m) hm (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (0*m+(1))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (0*m+(1)) (moving0 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed0, moving0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : 2*m+1 ≤ x := by
    have f3 := hf.2.2.2.1
    have v2 (l : 0 ≤ ((2*m-1)-x)/2) (h : ((2*m-1)-x)/2 < m) := (hv (((2*m-1)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((2*m)-x)/2) (h : ((2*m)-x)/2 < m) := (hv (((2*m)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear hx
  have b1 : 3*m+3 ≤ x := by
    have f1 := hf.2.1
    have f5 := hf.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(2*m+3)) (h : x-(2*m+3) < m) := (hv (x-(2*m+3)) l h).1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+5 ≤ x := by
    have f2 := hf.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (4*m+4)-x) (h : (4*m+4)-x < m) := (hv ((4*m+4)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+5 ≤ x := by
    have v3 (l : 0 ≤ x-(4*m+5)) (h : x-(4*m+5) < m) := (hv (x-(4*m+5)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+6 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (6*m+5)-x) (h : (6*m+5)-x < m) := (hv ((6*m+5)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+6 ≤ x := by
    have v4 (l : 0 ≤ x-(6*m+6)) (h : x-(6*m+6) < m) := (hv (x-(6*m+6)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+8 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (8*m+7)-x) (h : (8*m+7)-x < m) := (hv ((8*m+7)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 9*m+9 ≤ x := by
    have f0 := hf.1
    have v1 (l : 0 ≤ x-(8*m+9)) (h : x-(8*m+9) < m) := (hv (x-(8*m+9)) l h).2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 10*m+10 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (10*m+9)-x) (h : (10*m+9)-x < m) := (hv ((10*m+9)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+12 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2
    have v9 (l : 0 ≤ (x-(10*m+12))/2) (h : (x-(10*m+12))/2 < m) := (hv ((x-(10*m+12))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(10*m+13))/2) (h : (x-(10*m+13))/2 < m) := (hv ((x-(10*m+13))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+12 ≤ x := by
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed1 (m : ℤ) : List Row :=
  [⟨2*m, 4*m+6, 2*m+1, 8*m+14, 2*m+2, 10*m+19⟩,
   ⟨2*m+3, 5*m+7, 7*m+13, 3*m+5, 3*m+4, 6*m+10⟩]

private def moving1 (m i : ℤ) : Row :=
  ⟨2*m+4 + i, 8*m+16 + i, 2*m-2 - 2*i, 4*m+7 + i, 6*m+12 + i, 2*m-1 - 2*i⟩

private theorem cover1 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+2) :
    Covers q (0*m+(2)) := by
  apply fillBoundary q m _ (fixed1 m) (moving1 m) hm (by simpa [fixed1] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed1 m).flatMap (marks (0*m+(2))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (0*m+(2)) (moving1 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed1, moving1, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : 2*m ≤ x := by
    have v2 (l : 0 ≤ ((2*m-2)-x)/2) (h : ((2*m-2)-x)/2 < m) := (hv (((2*m-2)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((2*m-1)-x)/2) (h : ((2*m-1)-x)/2 < m) := (hv (((2*m-1)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear hx
  have b1 : 3*m+4 ≤ x := by
    have f0 := hf.1
    have f2 := hf.2.2.1
    have f4 := hf.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(2*m+4)) (h : x-(2*m+4) < m) := (hv (x-(2*m+4)) l h).1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+6 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (4*m+5)-x) (h : (4*m+5)-x < m) := (hv ((4*m+5)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+7 ≤ x := by
    have f1 := hf.2.1
    have v3 (l : 0 ≤ x-(4*m+7)) (h : x-(4*m+7) < m) := (hv (x-(4*m+7)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+8 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (6*m+7)-x) (h : (6*m+7)-x < m) := (hv ((6*m+7)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+12 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(6*m+12)) (h : x-(6*m+12) < m) := (hv (x-(6*m+12)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+14 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (8*m+13)-x) (h : (8*m+13)-x < m) := (hv ((8*m+13)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 9*m+16 ≤ x := by
    have f3 := hf.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v1 (l : 0 ≤ x-(8*m+16)) (h : x-(8*m+16) < m) := (hv (x-(8*m+16)) l h).2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 10*m+17 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (10*m+16)-x) (h : (10*m+16)-x < m) := (hv ((10*m+16)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+21 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(10*m+21))/2) (h : (x-(10*m+21))/2 < m) := (hv ((x-(10*m+21))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(10*m+22))/2) (h : (x-(10*m+22))/2 < m) := (hv ((x-(10*m+22))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+24 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed2 (m : ℤ) : List Row :=
  [⟨3*m+5, 5*m+7, 7*m+11, 2*m+2, 3*m+3, 7*m+12⟩,
   ⟨2*m, 4*m+6, 3*m+4, 6*m+10, 2*m+1, 10*m+19⟩]

private def moving2 (m i : ℤ) : Row :=
  ⟨2*m+3 + i, 8*m+16 + i, 2*m-2 - 2*i, 4*m+7 + i, 6*m+11 + i, 2*m-1 - 2*i⟩

private theorem cover2 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+2) :
    Covers q (0*m+(3)) := by
  apply fillBoundary q m _ (fixed2 m) (moving2 m) hm (by simpa [fixed2] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed2 m).flatMap (marks (0*m+(3))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (0*m+(3)) (moving2 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed2, moving2, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : 2*m ≤ x := by
    have v2 (l : 0 ≤ ((2*m-2)-x)/2) (h : ((2*m-2)-x)/2 < m) := (hv (((2*m-2)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((2*m-1)-x)/2) (h : ((2*m-1)-x)/2 < m) := (hv (((2*m-1)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear hx
  have b1 : 3*m+3 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v0 (l : 0 ≤ x-(2*m+3)) (h : x-(2*m+3) < m) := (hv (x-(2*m+3)) l h).1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+6 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have v11 (l : 0 ≤ (4*m+5)-x) (h : (4*m+5)-x < m) := (hv ((4*m+5)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+7 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(4*m+7)) (h : x-(4*m+7) < m) := (hv (x-(4*m+7)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+9 ≤ x := by
    have f1 := hf.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (6*m+8)-x) (h : (6*m+8)-x < m) := (hv ((6*m+8)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+11 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(6*m+11)) (h : x-(6*m+11) < m) := (hv (x-(6*m+11)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+14 ≤ x := by
    have f2 := hf.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (8*m+13)-x) (h : (8*m+13)-x < m) := (hv ((8*m+13)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 9*m+16 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(8*m+16)) (h : x-(8*m+16) < m) := (hv (x-(8*m+16)) l h).2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 10*m+18 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (10*m+17)-x) (h : (10*m+17)-x < m) := (hv ((10*m+17)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+21 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(10*m+21))/2) (h : (x-(10*m+21))/2 < m) := (hv ((x-(10*m+21))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(10*m+22))/2) (h : (x-(10*m+22))/2 < m) := (hv ((x-(10*m+22))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+24 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed3 (m : ℤ) : List Row :=
  [⟨3*m, 4*m+5, 3*m+3, 9*m+15, 3*m+1, 9*m+14⟩,
   ⟨5*m+8, 4*m+4, 3*m+2, 5*m+7, 5*m+6, 7*m+11⟩]

private def moving3 (m i : ℤ) : Row :=
  ⟨2*m + i, 8*m+14 + i, 2*m-2 - 2*i, 4*m+6 + i, 6*m+9 + i, 2*m-1 - 2*i⟩

private theorem cover3 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+2) :
    Covers q (0*m+(4)) := by
  apply fillBoundary q m _ (fixed3 m) (moving3 m) hm (by simpa [fixed3] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed3 m).flatMap (marks (0*m+(4))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (0*m+(4)) (moving3 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed3, moving3, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : 2*m ≤ x := by
    have v2 (l : 0 ≤ ((2*m-2)-x)/2) (h : ((2*m-2)-x)/2 < m) := (hv (((2*m-2)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((2*m-1)-x)/2) (h : ((2*m-1)-x)/2 < m) := (hv (((2*m-1)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear hx
  have b1 : 3*m ≤ x := by
    have v0 (l : 0 ≤ x-(2*m)) (h : x-(2*m) < m) := (hv (x-(2*m)) l h).1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+4 ≤ x := by
    have f0 := hf.1
    have f4 := hf.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have v11 (l : 0 ≤ (4*m+3)-x) (h : (4*m+3)-x < m) := (hv ((4*m+3)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+6 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have v3 (l : 0 ≤ x-(4*m+6)) (h : x-(4*m+6) < m) := (hv (x-(4*m+6)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+9 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (6*m+8)-x) (h : (6*m+8)-x < m) := (hv ((6*m+8)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+9 ≤ x := by
    have v4 (l : 0 ≤ x-(6*m+9)) (h : x-(6*m+9) < m) := (hv (x-(6*m+9)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+13 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (8*m+12)-x) (h : (8*m+12)-x < m) := (hv ((8*m+12)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 9*m+14 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(8*m+14)) (h : x-(8*m+14) < m) := (hv (x-(8*m+14)) l h).2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 10*m+17 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (10*m+16)-x) (h : (10*m+16)-x < m) := (hv ((10*m+16)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+18 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(10*m+18))/2) (h : (x-(10*m+18))/2 < m) := (hv ((x-(10*m+18))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(10*m+19))/2) (h : (x-(10*m+19))/2 < m) := (hv ((x-(10*m+19))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+24 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed4 (m : ℤ) : List Row :=
  [⟨3*m+1, 9*m+23, 3*m+2, 5*m+11, 3*m+5, 9*m+25⟩,
   ⟨7*m+13, 5*m+9, 5*m+12, 7*m+17, 2*m, 5*m+10⟩,
   ⟨9*m+24, 3*m+3, 4*m+6, 4*m+8, 4*m+7, 3*m+4⟩]

private def moving4 (m i : ℤ) : Row :=
  ⟨2*m+1 + i, 8*m+22 + i, 2*m-2 - 2*i, 4*m+9 + i, 6*m+13 + i, 2*m-1 - 2*i⟩

private theorem cover4 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (0*m+(5)) := by
  apply fillBoundary q m _ (fixed4 m) (moving4 m) hm (by simpa [fixed4] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed4 m).flatMap (marks (0*m+(5))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (0*m+(5)) (moving4 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed4, moving4, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : 2*m ≤ x := by
    have v2 (l : 0 ≤ ((2*m-2)-x)/2) (h : ((2*m-2)-x)/2 < m) := (hv (((2*m-2)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((2*m-1)-x)/2) (h : ((2*m-1)-x)/2 < m) := (hv (((2*m-1)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear hx
  have b1 : 3*m+1 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(2*m+1)) (h : x-(2*m+1) < m) := (hv (x-(2*m+1)) l h).1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+6 ≤ x := by
    have f0 := hf.1
    have f2 := hf.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v11 (l : 0 ≤ (4*m+5)-x) (h : (4*m+5)-x < m) := (hv ((4*m+5)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+9 ≤ x := by
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(4*m+9)) (h : x-(4*m+9) < m) := (hv (x-(4*m+9)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+13 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (6*m+12)-x) (h : (6*m+12)-x < m) := (hv ((6*m+12)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+13 ≤ x := by
    have v4 (l : 0 ≤ x-(6*m+13)) (h : x-(6*m+13) < m) := (hv (x-(6*m+13)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+18 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (8*m+17)-x) (h : (8*m+17)-x < m) := (hv ((8*m+17)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 9*m+22 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(8*m+22)) (h : x-(8*m+22) < m) := (hv (x-(8*m+22)) l h).2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 10*m+26 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have v7 (l : 0 ≤ (10*m+25)-x) (h : (10*m+25)-x < m) := (hv ((10*m+25)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+27 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(10*m+27))/2) (h : (x-(10*m+27))/2 < m) := (hv ((x-(10*m+27))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(10*m+28))/2) (h : (x-(10*m+28))/2 < m) := (hv ((x-(10*m+28))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed5 (m : ℤ) : List Row :=
  [⟨7*m+20, 5*m+8, 7*m+15, 5*m+11, 7*m+16, 5*m+9⟩,
   ⟨3*m+1, 7*m+19, 3*m+2, 6*m+14, 3*m+3, 9*m+21⟩,
   ⟨3*m+4, 2*m, 3*m+6, 6*m+13, 3*m+5, 4*m+7⟩]

private def moving5 (m i : ℤ) : Row :=
  ⟨2*m+1 + i, 8*m+21 + i, 2*m-2 - 2*i, 4*m+8 + i, 6*m+15 + i, 2*m-1 - 2*i⟩

private theorem cover5 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (0*m+(6)) := by
  apply fillBoundary q m _ (fixed5 m) (moving5 m) hm (by simpa [fixed5] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed5 m).flatMap (marks (0*m+(6))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (0*m+(6)) (moving5 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed5, moving5, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : 2*m ≤ x := by
    have v2 (l : 0 ≤ ((2*m-2)-x)/2) (h : ((2*m-2)-x)/2 < m) := (hv (((2*m-2)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((2*m-1)-x)/2) (h : ((2*m-1)-x)/2 < m) := (hv (((2*m-1)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear hx
  have b1 : 3*m+1 ≤ x := by
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(2*m+1)) (h : x-(2*m+1) < m) := (hv (x-(2*m+1)) l h).1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+7 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (4*m+6)-x) (h : (4*m+6)-x < m) := (hv ((4*m+6)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+8 ≤ x := by
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(4*m+8)) (h : x-(4*m+8) < m) := (hv (x-(4*m+8)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+13 ≤ x := by
    have f1 := hf.2.1
    have f5 := hf.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (6*m+12)-x) (h : (6*m+12)-x < m) := (hv ((6*m+12)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+15 ≤ x := by
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(6*m+15)) (h : x-(6*m+15) < m) := (hv (x-(6*m+15)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+21 ≤ x := by
    have f2 := hf.2.2.1
    have f4 := hf.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have v10 (l : 0 ≤ (8*m+20)-x) (h : (8*m+20)-x < m) := (hv ((8*m+20)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 9*m+21 ≤ x := by
    have v1 (l : 0 ≤ x-(8*m+21)) (h : x-(8*m+21) < m) := (hv (x-(8*m+21)) l h).2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 10*m+26 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (10*m+25)-x) (h : (10*m+25)-x < m) := (hv ((10*m+25)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+28 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(10*m+28))/2) (h : (x-(10*m+28))/2 < m) := (hv ((x-(10*m+28))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(10*m+29))/2) (h : (x-(10*m+29))/2 < m) := (hv ((x-(10*m+29))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_SmallStart (k q h : ℕ) (a b : ℤ) (hq : 3 ≤ q)
    (size : k*k = q*(2*h+1)) (lo : (1 : ℤ) ≤ b) (hi : b ≤ (6 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*(0*(q:ℤ)+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have cases : b = (1) ∨ b = (2) ∨ b = (3) ∨ b = (4) ∨ b = (5) ∨ b = (6) := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl
  · rw [show 0*(q:ℤ)+(1) = 0*((q:ℤ)-1)+(1) by omega]
    exact cover0 q _ (by omega) (by omega)
  · rw [show 0*(q:ℤ)+(2) = 0*((q:ℤ)-2)+(2) by omega]
    exact cover1 q _ (by omega) (by omega)
  · rw [show 0*(q:ℤ)+(3) = 0*((q:ℤ)-2)+(3) by omega]
    exact cover2 q _ (by omega) (by omega)
  · rw [show 0*(q:ℤ)+(4) = 0*((q:ℤ)-2)+(4) by omega]
    exact cover3 q _ (by omega) (by omega)
  · rw [show 0*(q:ℤ)+(5) = 0*((q:ℤ)-3)+(5) by omega]
    exact cover4 q _ (by omega) (by omega)
  · rw [show 0*(q:ℤ)+(6) = 0*((q:ℤ)-3)+(6) by omega]
    exact cover5 q _ (by omega) (by omega)

end NumberCube.Half
