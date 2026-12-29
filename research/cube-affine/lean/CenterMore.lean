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
  [⟨m, 8*m+15, m+1, 11*m+21, m+2, 9*m+17⟩,
   ⟨4*m+7, 11*m+23, 6*m+10, 12*m+26, 3*m+3, 11*m+24⟩,
   ⟨6*m+14, 12*m+30, 6*m+9, 12*m+29, 6*m+13, 12*m+32⟩]

private def moving0 (m i : ℤ) : Row :=
  ⟨0 + i, 10*m+21 + i, 8*m+14 - 2*i, 8*m+17 + i, 2*m+3 + i, 8*m+13 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-6*m+(-11)) := by
  apply fillBoundary q m _ (fixed0 m) (moving0 m) hm (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (-6*m+(-11))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-6*m+(-11)) (moving0 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed0, moving0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m ≤ x := by
    have v0 (l : 0 ≤ x-(0)) (h : x-(0) < m) := (hv (x-(0)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+3 ≤ x := by
    have f0 := hf.1
    have f2 := hf.2.2.1
    have f4 := hf.2.2.2.2.1
    have v11 (l : 0 ≤ (2*m+2)-x) (h : (2*m+2)-x < m) := (hv ((2*m+2)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b0
  have b2 : 3*m+3 ≤ x := by
    have v4 (l : 0 ≤ x-(2*m+3)) (h : x-(2*m+3) < m) := (hv (x-(2*m+3)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 4*m+6 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (4*m+5)-x) (h : (4*m+5)-x < m) := (hv ((4*m+5)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+9 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(4*m+9))/2) (h : (x-(4*m+9))/2 < m) := (hv ((x-(4*m+9))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(4*m+10))/2) (h : (x-(4*m+10))/2 < m) := (hv ((x-(4*m+10))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 8*m+15 ≤ x := by
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((8*m+13)-x)/2) (h : ((8*m+13)-x)/2 < m) := (hv (((8*m+13)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((8*m+14)-x)/2) (h : ((8*m+14)-x)/2 < m) := (hv (((8*m+14)-x)/2) l h).2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 9*m+17 ≤ x := by
    have f1 := hf.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(8*m+17)) (h : x-(8*m+17) < m) := (hv (x-(8*m+17)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+21 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (10*m+20)-x) (h : (10*m+20)-x < m) := (hv ((10*m+20)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+21 ≤ x := by
    have v1 (l : 0 ≤ x-(10*m+21)) (h : x-(10*m+21) < m) := (hv (x-(10*m+21)) l h).2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+25 ≤ x := by
    have f3 := hf.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+24)-x) (h : (12*m+24)-x < m) := (hv ((12*m+24)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed1 (m : ℤ) : List Row :=
  [⟨6*m+7, 6*m+13, 3*m+1, 9*m+21, 3*m+3, 11*m+26⟩,
   ⟨4*m+8, 3*m+2, 11*m+25, 6*m+9, 4*m+6, 10*m+22⟩,
   ⟨12*m+27, 6*m+15, 12*m+30, 6*m+11, 12*m+28, 6*m+16⟩]

private def moving1 (m i : ℤ) : Row :=
  ⟨m+1 + i, 11*m+27 + i, 6*m+5 - 2*i, 3*m+5 + i, 9*m+22 + i, 6*m+8 - 2*i⟩

private theorem cover1 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-6*m+(-10)) := by
  apply fillBoundary q m _ (fixed1 m) (moving1 m) hm (by simpa [fixed1] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed1 m).flatMap (marks (-6*m+(-10))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-6*m+(-10)) (moving1 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed1, moving1, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m ≤ x := by
    have v11 (l : 0 ≤ (m-1)-x) (h : (m-1)-x < m) := (hv ((m-1)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+1 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(m+1)) (h : x-(m+1) < m) := (hv (x-(m+1)) l h).1
    clear hf hv hy
    omega
  clear b0
  have b2 : 3*m+1 ≤ x := by
    have v8 (l : 0 ≤ (3*m)-x) (h : (3*m)-x < m) := (hv ((3*m)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 4*m+5 ≤ x := by
    have f2 := hf.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(3*m+5)) (h : x-(3*m+5) < m) := (hv (x-(3*m+5)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+9 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have v2 (l : 0 ≤ ((6*m+5)-x)/2) (h : ((6*m+5)-x)/2 < m) := (hv (((6*m+5)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((6*m+8)-x)/2) (h : ((6*m+8)-x)/2 < m) := (hv (((6*m+8)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 8*m+17 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(6*m+17))/2) (h : (x-(6*m+17))/2 < m) := (hv ((x-(6*m+17))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(6*m+18))/2) (h : (x-(6*m+18))/2 < m) := (hv ((x-(6*m+18))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 9*m+21 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (9*m+20)-x) (h : (9*m+20)-x < m) := (hv ((9*m+20)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+22 ≤ x := by
    have f3 := hf.2.2.2.1
    have v4 (l : 0 ≤ x-(9*m+22)) (h : x-(9*m+22) < m) := (hv (x-(9*m+22)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+23 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (11*m+22)-x) (h : (11*m+22)-x < m) := (hv ((11*m+22)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+27 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(11*m+27)) (h : x-(11*m+27) < m) := (hv (x-(11*m+27)) l h).2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed2 (m : ℤ) : List Row :=
  [⟨6*m+8, 3*m+2, 4*m+7, 8*m+18, 4*m+4, 11*m+25⟩,
   ⟨12*m+26, 6*m+12, 12*m+32, 6*m+11, 12*m+28, 6*m+14⟩,
   ⟨4*m+3, 8*m+15, 10*m+21, 6*m+10, 4*m+5, 10*m+23⟩]

private def moving2 (m i : ℤ) : Row :=
  ⟨m+1 + i, 11*m+26 + i, 6*m+6 - 2*i, 3*m+3 + i, 9*m+21 + i, 6*m+7 - 2*i⟩

private theorem cover2 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-6*m+(-9)) := by
  apply fillBoundary q m _ (fixed2 m) (moving2 m) hm (by simpa [fixed2] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed2 m).flatMap (marks (-6*m+(-9))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-6*m+(-9)) (moving2 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed2, moving2, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m ≤ x := by
    have v11 (l : 0 ≤ (m-1)-x) (h : (m-1)-x < m) := (hv ((m-1)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+1 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(m+1)) (h : x-(m+1) < m) := (hv (x-(m+1)) l h).1
    clear hf hv hy
    omega
  clear b0
  have b2 : 3*m+1 ≤ x := by
    have v8 (l : 0 ≤ (3*m)-x) (h : (3*m)-x < m) := (hv ((3*m)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 4*m+3 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have v3 (l : 0 ≤ x-(3*m+3)) (h : x-(3*m+3) < m) := (hv (x-(3*m+3)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+8 ≤ x := by
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have v2 (l : 0 ≤ ((6*m+6)-x)/2) (h : ((6*m+6)-x)/2 < m) := (hv (((6*m+6)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((6*m+7)-x)/2) (h : ((6*m+7)-x)/2 < m) := (hv (((6*m+7)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 8*m+17 ≤ x := by
    have f0 := hf.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(6*m+15))/2) (h : (x-(6*m+15))/2 < m) := (hv ((x-(6*m+15))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(6*m+18))/2) (h : (x-(6*m+18))/2 < m) := (hv ((x-(6*m+18))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 9*m+20 ≤ x := by
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f3 := hf.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (9*m+19)-x) (h : (9*m+19)-x < m) := (hv ((9*m+19)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+21 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(9*m+21)) (h : x-(9*m+21) < m) := (hv (x-(9*m+21)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+24 ≤ x := by
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (11*m+23)-x) (h : (11*m+23)-x < m) := (hv ((11*m+23)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+26 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(11*m+26)) (h : x-(11*m+26) < m) := (hv (x-(11*m+26)) l h).2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed3 (m : ℤ) : List Row :=
  [⟨11*m+24, 4*m+4, 8*m+18, 4*m+6, 3*m+3, 4*m+5⟩,
   ⟨2*m+2, 10*m+23, 6*m+7, 6*m+9, 6*m+11, 12*m+25⟩,
   ⟨12*m+30, 6*m+10, 12*m+27, 6*m+15, 12*m+26, 6*m+13⟩]

private def moving3 (m i : ℤ) : Row :=
  ⟨m+2 + i, 11*m+25 + i, 6*m+6 - 2*i, 3*m+4 + i, 9*m+22 + i, 6*m+5 - 2*i⟩

private theorem cover3 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-6*m+(-8)) := by
  apply fillBoundary q m _ (fixed3 m) (moving3 m) hm (by simpa [fixed3] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed3 m).flatMap (marks (-6*m+(-8))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-6*m+(-8)) (moving3 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed3, moving3, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m ≤ x := by
    have v11 (l : 0 ≤ (m-1)-x) (h : (m-1)-x < m) := (hv ((m-1)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+2 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(m+2)) (h : x-(m+2) < m) := (hv (x-(m+2)) l h).1
    clear hf hv hy
    omega
  clear b0
  have b2 : 3*m+3 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (3*m+2)-x) (h : (3*m+2)-x < m) := (hv ((3*m+2)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 4*m+4 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have v3 (l : 0 ≤ x-(3*m+4)) (h : x-(3*m+4) < m) := (hv (x-(3*m+4)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+7 ≤ x := by
    have f1 := hf.2.1
    have f5 := hf.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v5 (l : 0 ≤ ((6*m+5)-x)/2) (h : ((6*m+5)-x)/2 < m) := (hv (((6*m+5)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((6*m+6)-x)/2) (h : ((6*m+6)-x)/2 < m) := (hv (((6*m+6)-x)/2) l h).2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 8*m+18 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(6*m+18))/2) (h : (x-(6*m+18))/2 < m) := (hv ((x-(6*m+18))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(6*m+19))/2) (h : (x-(6*m+19))/2 < m) := (hv ((x-(6*m+19))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 9*m+20 ≤ x := by
    have f2 := hf.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (9*m+19)-x) (h : (9*m+19)-x < m) := (hv ((9*m+19)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+22 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(9*m+22)) (h : x-(9*m+22) < m) := (hv (x-(9*m+22)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+24 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (11*m+23)-x) (h : (11*m+23)-x < m) := (hv ((11*m+23)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+25 ≤ x := by
    have f0 := hf.1
    have v1 (l : 0 ≤ x-(11*m+25)) (h : x-(11*m+25) < m) := (hv (x-(11*m+25)) l h).2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed4 (m : ℤ) : List Row :=
  [⟨6*m+5, 4*m+3, 8*m+14, 4*m, 6*m+9, 12*m+26⟩,
   ⟨4*m+6, 8*m+16, 6*m+8, 11*m+22, 4*m+4, 11*m+21⟩,
   ⟨6*m+13, 12*m+25, 6*m+11, 12*m+30, 6*m+12, 12*m+27⟩]

private def moving4 (m i : ℤ) : Row :=
  ⟨m + i, 11*m+24 + i, 6*m+3 - 2*i, 9*m+21 + i, 3*m + i, 6*m+6 - 2*i⟩

private theorem cover4 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-6*m+(-7)) := by
  apply fillBoundary q m _ (fixed4 m) (moving4 m) hm (by simpa [fixed4] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed4 m).flatMap (marks (-6*m+(-7))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-6*m+(-7)) (moving4 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed4, moving4, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m ≤ x := by
    have v11 (l : 0 ≤ (m-1)-x) (h : (m-1)-x < m) := (hv ((m-1)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m ≤ x := by
    have v0 (l : 0 ≤ x-(m)) (h : x-(m) < m) := (hv (x-(m)) l h).1
    clear hf hv hy
    omega
  clear b0
  have b2 : 3*m ≤ x := by
    have v10 (l : 0 ≤ (3*m-1)-x) (h : (3*m-1)-x < m) := (hv ((3*m-1)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 4*m ≤ x := by
    have v4 (l : 0 ≤ x-(3*m)) (h : x-(3*m) < m) := (hv (x-(3*m)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+7 ≤ x := by
    have f3 := hf.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have v2 (l : 0 ≤ ((6*m+3)-x)/2) (h : ((6*m+3)-x)/2 < m) := (hv (((6*m+3)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((6*m+6)-x)/2) (h : ((6*m+6)-x)/2 < m) := (hv (((6*m+6)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 8*m+16 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have v9 (l : 0 ≤ (x-(6*m+14))/2) (h : (x-(6*m+14))/2 < m) := (hv ((x-(6*m+14))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(6*m+17))/2) (h : (x-(6*m+17))/2 < m) := (hv ((x-(6*m+17))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 9*m+18 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (9*m+17)-x) (h : (9*m+17)-x < m) := (hv ((9*m+17)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+21 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(9*m+21)) (h : x-(9*m+21) < m) := (hv (x-(9*m+21)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+21 ≤ x := by
    have v7 (l : 0 ≤ (11*m+20)-x) (h : (11*m+20)-x < m) := (hv ((11*m+20)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+24 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(11*m+24)) (h : x-(11*m+24) < m) := (hv (x-(11*m+24)) l h).2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed5 (m : ℤ) : List Row :=
  [⟨2*m+1, 4*m+5, 11*m+18, 4*m+3, 11*m+19, 6*m+7⟩,
   ⟨6*m+4, 6*m+8, 6*m+9, 12*m+23, 6*m+13, 12*m+24⟩,
   ⟨12*m+28, 6*m+10, 12*m+21, 6*m+14, 12*m+27, 6*m+12⟩]

private def moving5 (m i : ℤ) : Row :=
  ⟨m+1 + i, 11*m+21 + i, 6*m+2 - 2*i, 9*m+18 + i, 3*m+3 + i, 6*m+5 - 2*i⟩

private theorem cover5 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-6*m+(-6)) := by
  apply fillBoundary q m _ (fixed5 m) (moving5 m) hm (by simpa [fixed5] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed5 m).flatMap (marks (-6*m+(-6))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-6*m+(-6)) (moving5 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed5, moving5, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+1 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (m)-x) (h : (m)-x < m) := (hv ((m)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+1 ≤ x := by
    have v0 (l : 0 ≤ x-(m+1)) (h : x-(m+1) < m) := (hv (x-(m+1)) l h).1
    clear hf hv hy
    omega
  clear b0
  have b2 : 3*m+3 ≤ x := by
    have f0 := hf.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (3*m+2)-x) (h : (3*m+2)-x < m) := (hv ((3*m+2)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 4*m+3 ≤ x := by
    have v4 (l : 0 ≤ x-(3*m+3)) (h : x-(3*m+3) < m) := (hv (x-(3*m+3)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+6 ≤ x := by
    have f3 := hf.2.2.2.1
    have f1 := hf.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v2 (l : 0 ≤ ((6*m+2)-x)/2) (h : ((6*m+2)-x)/2 < m) := (hv (((6*m+2)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((6*m+5)-x)/2) (h : ((6*m+5)-x)/2 < m) := (hv (((6*m+5)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 8*m+15 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(6*m+15))/2) (h : (x-(6*m+15))/2 < m) := (hv ((x-(6*m+15))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(6*m+16))/2) (h : (x-(6*m+16))/2 < m) := (hv ((x-(6*m+16))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 9*m+15 ≤ x := by
    have v8 (l : 0 ≤ (9*m+14)-x) (h : (9*m+14)-x < m) := (hv ((9*m+14)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+18 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(9*m+18)) (h : x-(9*m+18) < m) := (hv (x-(9*m+18)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+18 ≤ x := by
    have v7 (l : 0 ≤ (11*m+17)-x) (h : (11*m+17)-x < m) := (hv ((11*m+17)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+21 ≤ x := by
    have f2 := hf.2.2.1
    have f4 := hf.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(11*m+21)) (h : x-(11*m+21) < m) := (hv (x-(11*m+21)) l h).2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_CenterMore (k q h : ℕ) (a b : ℤ) (hq : 3 ≤ q)
    (size : k*k = q*(2*h+1)) (lo : (7 : ℤ) ≤ b) (hi : b ≤ (12 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*(-6*(q:ℤ)+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have cases : b = (7) ∨ b = (8) ∨ b = (9) ∨ b = (10) ∨ b = (11) ∨ b = (12) := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl
  · rw [show -6*(q:ℤ)+(7) = -6*((q:ℤ)-3)+(-11) by omega]
    exact cover0 q _ (by omega) (by omega)
  · rw [show -6*(q:ℤ)+(8) = -6*((q:ℤ)-3)+(-10) by omega]
    exact cover1 q _ (by omega) (by omega)
  · rw [show -6*(q:ℤ)+(9) = -6*((q:ℤ)-3)+(-9) by omega]
    exact cover2 q _ (by omega) (by omega)
  · rw [show -6*(q:ℤ)+(10) = -6*((q:ℤ)-3)+(-8) by omega]
    exact cover3 q _ (by omega) (by omega)
  · rw [show -6*(q:ℤ)+(11) = -6*((q:ℤ)-3)+(-7) by omega]
    exact cover4 q _ (by omega) (by omega)
  · rw [show -6*(q:ℤ)+(12) = -6*((q:ℤ)-3)+(-6) by omega]
    exact cover5 q _ (by omega) (by omega)

end NumberCube.Half
