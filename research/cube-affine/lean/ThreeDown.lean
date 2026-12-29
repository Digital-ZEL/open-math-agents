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
  [⟨4*m+25, 4, 3*m+16, 3, 4*m+23, 5⟩,
   ⟨4*m+21, 8*m+30, 3*m+17, 8*m+29, 3*m+14, 8*m+31⟩,
   ⟨6, 3*m+15, m+12, 3*m+20, 3*m+18, 11*m+35⟩]

private def moving0 (m i : ℤ) : Row :=
  ⟨7 + i, 9*m+34 + i, 6*m+20 - 2*i, 8*m+32 + i, m+14 + i, 6*m+25 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-3*m+(-19)) := by
  apply fillBoundary q m _ (fixed0 m) (moving0 m) hm (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (-3*m+(-19))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-3*m+(-19)) (moving0 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed0, moving0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+7 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f1 := hf.2.1
    have f5 := hf.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(7)) (h : x-(7) < m) := (hv (x-(7)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+14 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(m+14)) (h : x-(m+14) < m) := (hv (x-(m+14)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 3*m+14 ≤ x := by
    have v11 (l : 0 ≤ (3*m+13)-x) (h : (3*m+13)-x < m) := (hv ((3*m+13)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b1
  have b3 : 4*m+21 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (4*m+20)-x) (h : (4*m+20)-x < m) := (hv ((4*m+20)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 8*m+26 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have f0 := hf.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v2 (l : 0 ≤ ((6*m+20)-x)/2) (h : ((6*m+20)-x)/2 < m) := (hv (((6*m+20)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((6*m+25)-x)/2) (h : ((6*m+25)-x)/2 < m) := (hv (((6*m+25)-x)/2) l h).2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(6*m+22))/2) (h : (x-(6*m+22))/2 < m) := (hv ((x-(6*m+22))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(6*m+27))/2) (h : (x-(6*m+27))/2 < m) := (hv ((x-(6*m+27))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 9*m+32 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(8*m+32)) (h : x-(8*m+32) < m) := (hv (x-(8*m+32)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 10*m+34 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(9*m+34)) (h : x-(9*m+34) < m) := (hv (x-(9*m+34)) l h).2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 11*m+34 ≤ x := by
    have v8 (l : 0 ≤ (11*m+33)-x) (h : (11*m+33)-x < m) := (hv ((11*m+33)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 12*m+36 ≤ x := by
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+35)-x) (h : (12*m+35)-x < m) := (hv ((12*m+35)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+36 ≤ x := by
    clear hf hv hy
    omega
  clear b8
  clear hf hv
  omega

private def fixed1 (m : ℤ) : List Row :=
  [⟨4*m+24, 6, 3*m+20, 3*m+16, m+15, 10*m+29⟩,
   ⟨m+14, 10*m+31, 3*m+17, 11*m+34, 9, 11*m+32⟩,
   ⟨0, 3*m+19, 2, 3*m+21, 7, 3*m+22⟩]

private def moving1 (m i : ℤ) : Row :=
  ⟨12 + i, 9*m+29 + i, 6*m+24 - 2*i, m+16 + i, 8*m+28 + i, 6*m+21 - 2*i⟩

private theorem cover1 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-3*m+(-18)) := by
  apply fillBoundary q m _ (fixed1 m) (moving1 m) hm (by simpa [fixed1] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed1 m).flatMap (marks (-3*m+(-18))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-3*m+(-18)) (moving1 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed1, moving1, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+12 ≤ x := by
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(12)) (h : x-(12) < m) := (hv (x-(12)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+16 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v3 (l : 0 ≤ x-(m+16)) (h : x-(m+16) < m) := (hv (x-(m+16)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 3*m+16 ≤ x := by
    have v11 (l : 0 ≤ (3*m+15)-x) (h : (3*m+15)-x < m) := (hv ((3*m+15)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b1
  have b3 : 4*m+23 ≤ x := by
    have f3 := hf.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (4*m+22)-x) (h : (4*m+22)-x < m) := (hv ((4*m+22)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 8*m+25 ≤ x := by
    have f0 := hf.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((6*m+21)-x)/2) (h : ((6*m+21)-x)/2 < m) := (hv (((6*m+21)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((6*m+24)-x)/2) (h : ((6*m+24)-x)/2 < m) := (hv (((6*m+24)-x)/2) l h).2.2.1
    have v6 (l : 0 ≤ (x-(6*m+23))/2) (h : (x-(6*m+23))/2 < m) := (hv ((x-(6*m+23))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(6*m+26))/2) (h : (x-(6*m+26))/2 < m) := (hv ((x-(6*m+26))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 9*m+28 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(8*m+28)) (h : x-(8*m+28) < m) := (hv (x-(8*m+28)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 10*m+29 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(9*m+29)) (h : x-(9*m+29) < m) := (hv (x-(9*m+29)) l h).2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 11*m+32 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (11*m+31)-x) (h : (11*m+31)-x < m) := (hv ((11*m+31)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 12*m+36 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+35)-x) (h : (12*m+35)-x < m) := (hv ((12*m+35)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+36 ≤ x := by
    clear hf hv hy
    omega
  clear b8
  clear hf hv
  omega

private def fixed2 (m : ℤ) : List Row :=
  [⟨8*m+27, 3*m+14, 4, 3*m+13, 9, 4*m+18⟩,
   ⟨3*m+12, 7, 11*m+32, 4*m+19, 3*m+15, 8⟩,
   ⟨4*m+21, 10*m+29, m+11, 8*m+26, 3*m+16, 11*m+31⟩]

private def moving2 (m i : ℤ) : Row :=
  ⟨10 + i, 9*m+29 + i, 6*m+21 - 2*i, m+12 + i, 8*m+28 + i, 6*m+18 - 2*i⟩

private theorem cover2 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-3*m+(-17)) := by
  apply fillBoundary q m _ (fixed2 m) (moving2 m) hm (by simpa [fixed2] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed2 m).flatMap (marks (-3*m+(-17))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-3*m+(-17)) (moving2 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed2, moving2, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+10 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v0 (l : 0 ≤ x-(10)) (h : x-(10) < m) := (hv (x-(10)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+12 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(m+12)) (h : x-(m+12) < m) := (hv (x-(m+12)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 3*m+12 ≤ x := by
    have v11 (l : 0 ≤ (3*m+11)-x) (h : (3*m+11)-x < m) := (hv ((3*m+11)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b1
  have b3 : 4*m+17 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f1 := hf.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (4*m+16)-x) (h : (4*m+16)-x < m) := (hv ((4*m+16)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+22 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((6*m+18)-x)/2) (h : ((6*m+18)-x)/2 < m) := (hv (((6*m+18)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((6*m+21)-x)/2) (h : ((6*m+21)-x)/2 < m) := (hv (((6*m+21)-x)/2) l h).2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 8*m+22 ≤ x := by
    have v6 (l : 0 ≤ (x-(6*m+22))/2) (h : (x-(6*m+22))/2 < m) := (hv ((x-(6*m+22))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(6*m+23))/2) (h : (x-(6*m+23))/2 < m) := (hv ((x-(6*m+23))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 9*m+28 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have v4 (l : 0 ≤ x-(8*m+28)) (h : x-(8*m+28) < m) := (hv (x-(8*m+28)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+29 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(9*m+29)) (h : x-(9*m+29) < m) := (hv (x-(9*m+29)) l h).2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+30 ≤ x := by
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (11*m+29)-x) (h : (11*m+29)-x < m) := (hv ((11*m+29)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+34 ≤ x := by
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+33)-x) (h : (12*m+33)-x < m) := (hv ((12*m+33)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed3 (m : ℤ) : List Row :=
  [⟨m+11, 3*m+12, 4*m+20, 8*m+25, 4*m+19, 11*m+31⟩,
   ⟨10*m+30, m+9, 3*m+15, 4*m+18, 11*m+33, m+10⟩,
   ⟨11*m+32, 5, 3*m+13, 3, 3*m+14, 6⟩]

private def moving3 (m i : ℤ) : Row :=
  ⟨7 + i, 9*m+30 + i, 6*m+19 - 2*i, m+12 + i, 8*m+26 + i, 6*m+20 - 2*i⟩

private theorem cover3 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-3*m+(-16)) := by
  apply fillBoundary q m _ (fixed3 m) (moving3 m) hm (by simpa [fixed3] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed3 m).flatMap (marks (-3*m+(-16))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-3*m+(-16)) (moving3 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed3, moving3, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+7 ≤ x := by
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(7)) (h : x-(7) < m) := (hv (x-(7)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+12 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have v3 (l : 0 ≤ x-(m+12)) (h : x-(m+12) < m) := (hv (x-(m+12)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 3*m+12 ≤ x := by
    have v11 (l : 0 ≤ (3*m+11)-x) (h : (3*m+11)-x < m) := (hv ((3*m+11)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b1
  have b3 : 4*m+16 ≤ x := by
    have f1 := hf.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (4*m+15)-x) (h : (4*m+15)-x < m) := (hv ((4*m+15)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+21 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have f2 := hf.2.2.1
    have v2 (l : 0 ≤ ((6*m+19)-x)/2) (h : ((6*m+19)-x)/2 < m) := (hv (((6*m+19)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((6*m+20)-x)/2) (h : ((6*m+20)-x)/2 < m) := (hv (((6*m+20)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 8*m+21 ≤ x := by
    have v6 (l : 0 ≤ (x-(6*m+21))/2) (h : (x-(6*m+21))/2 < m) := (hv ((x-(6*m+21))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(6*m+22))/2) (h : (x-(6*m+22))/2 < m) := (hv ((x-(6*m+22))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 9*m+26 ≤ x := by
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v4 (l : 0 ≤ x-(8*m+26)) (h : x-(8*m+26) < m) := (hv (x-(8*m+26)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+30 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(9*m+30)) (h : x-(9*m+30) < m) := (hv (x-(9*m+30)) l h).2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+31 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (11*m+30)-x) (h : (11*m+30)-x < m) := (hv ((11*m+30)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+34 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+33)-x) (h : (12*m+33)-x < m) := (hv ((12*m+33)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_ThreeDown (k q h : ℕ) (a b : ℤ) (hq : 3 ≤ q)
    (size : k*k = q*(2*h+1)) (lo : (-10 : ℤ) ≤ b) (hi : b ≤ (-7 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*(-3*(q:ℤ)+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have cases : b = (-10) ∨ b = (-9) ∨ b = (-8) ∨ b = (-7) := by omega
  rcases cases with rfl | rfl | rfl | rfl
  · rw [show -3*(q:ℤ)+(-10) = -3*((q:ℤ)-3)+(-19) by omega]
    exact cover0 q _ (by omega) (by omega)
  · rw [show -3*(q:ℤ)+(-9) = -3*((q:ℤ)-3)+(-18) by omega]
    exact cover1 q _ (by omega) (by omega)
  · rw [show -3*(q:ℤ)+(-8) = -3*((q:ℤ)-3)+(-17) by omega]
    exact cover2 q _ (by omega) (by omega)
  · rw [show -3*(q:ℤ)+(-7) = -3*((q:ℤ)-3)+(-16) by omega]
    exact cover3 q _ (by omega) (by omega)

end NumberCube.Half
