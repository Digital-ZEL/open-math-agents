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
  [⟨9*m+28, 12, 12*m+34, 14, 5*m+23, 13⟩,
   ⟨4*m+22, 10, 10*m+33, 9, 2*m+18, 10*m+29⟩,
   ⟨2*m+15, 1, 2*m+17, 5, 2*m+19, 4⟩]

private def moving0 (m i : ℤ) : Row :=
  ⟨3*m+22 + i, 9*m+29 + i, 2*m+14 - 2*i, 5*m+24 + i, 7*m+26 + i, 2*m+13 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-2*m+(-16)) := by
  apply fillBoundary q m _ (fixed0 m) (moving0 m) hm (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (-2*m+(-16))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-16)) (moving0 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed0, moving0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : 2*m+15 ≤ x := by
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f5 := hf.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v5 (l : 0 ≤ ((2*m+13)-x)/2) (h : ((2*m+13)-x)/2 < m) := (hv (((2*m+13)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((2*m+14)-x)/2) (h : ((2*m+14)-x)/2 < m) := (hv (((2*m+14)-x)/2) l h).2.2.1
    clear hf hv hy
    omega
  clear hx
  have b1 : 3*m+20 ≤ x := by
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (3*m+19)-x) (h : (3*m+19)-x < m) := (hv ((3*m+19)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+22 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(3*m+22)) (h : x-(3*m+22) < m) := (hv (x-(3*m+22)) l h).1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+23 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (5*m+22)-x) (h : (5*m+22)-x < m) := (hv ((5*m+22)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+24 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have v3 (l : 0 ≤ x-(5*m+24)) (h : x-(5*m+24) < m) := (hv (x-(5*m+24)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+24 ≤ x := by
    have v10 (l : 0 ≤ (7*m+23)-x) (h : (7*m+23)-x < m) := (hv ((7*m+23)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+26 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(7*m+26)) (h : x-(7*m+26) < m) := (hv (x-(7*m+26)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 9*m+28 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (9*m+27)-x) (h : (9*m+27)-x < m) := (hv ((9*m+27)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 10*m+29 ≤ x := by
    have f0 := hf.1
    have v1 (l : 0 ≤ x-(9*m+29)) (h : x-(9*m+29) < m) := (hv (x-(9*m+29)) l h).2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+34 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(10*m+34))/2) (h : (x-(10*m+34))/2 < m) := (hv ((x-(10*m+34))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(10*m+35))/2) (h : (x-(10*m+35))/2 < m) := (hv ((x-(10*m+35))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f2 := hf.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed1 (m : ℤ) : List Row :=
  [⟨2*m+17, 2*m+13, 5*m+23, 8*m+24, 5*m+22, 8*m+26⟩,
   ⟨10*m+30, 2*m+14, 4*m+19, 2*m+12, 5, 4*m+20⟩,
   ⟨7, 2*m+9, 6, 12*m+34, 8, 2*m+11⟩]

private def moving1 (m i : ℤ) : Row :=
  ⟨9 + i, 10*m+31 + i, 4*m+17 - 2*i, 4*m+21 + i, 6*m+24 + i, 4*m+14 - 2*i⟩

private theorem cover1 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-2*m+(-15)) := by
  apply fillBoundary q m _ (fixed1 m) (moving1 m) hm (by simpa [fixed1] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed1 m).flatMap (marks (-2*m+(-15))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-15)) (moving1 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed1, moving1, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+9 ≤ x := by
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(9)) (h : x-(9) < m) := (hv (x-(9)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+9 ≤ x := by
    have v11 (l : 0 ≤ (2*m+8)-x) (h : (2*m+8)-x < m) := (hv ((2*m+8)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+18 ≤ x := by
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f0 := hf.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((4*m+14)-x)/2) (h : ((4*m+14)-x)/2 < m) := (hv (((4*m+14)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((4*m+17)-x)/2) (h : ((4*m+17)-x)/2 < m) := (hv (((4*m+17)-x)/2) l h).2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+21 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(4*m+21)) (h : x-(4*m+21) < m) := (hv (x-(4*m+21)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+24 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have f2 := hf.2.2.1
    have v8 (l : 0 ≤ (6*m+23)-x) (h : (6*m+23)-x < m) := (hv ((6*m+23)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+24 ≤ x := by
    have v4 (l : 0 ≤ x-(6*m+24)) (h : x-(6*m+24) < m) := (hv (x-(6*m+24)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+24 ≤ x := by
    have v10 (l : 0 ≤ (8*m+23)-x) (h : (8*m+23)-x < m) := (hv ((8*m+23)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+29 ≤ x := by
    have f3 := hf.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(8*m+25))/2) (h : (x-(8*m+25))/2 < m) := (hv ((x-(8*m+25))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(8*m+30))/2) (h : (x-(8*m+30))/2 < m) := (hv ((x-(8*m+30))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+31 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(10*m+31)) (h : x-(10*m+31) < m) := (hv (x-(10*m+31)) l h).2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+34 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+33)-x) (h : (12*m+33)-x < m) := (hv ((12*m+33)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed2 (m : ℤ) : List Row :=
  [⟨2*m+15, 2*m+13, 6, 2*m+11, 6*m+21, 6*m+19⟩,
   ⟨4, 2*m+10, 10*m+33, 2*m+9, 10*m+32, 2*m+12⟩,
   ⟨6*m+22, m+8, m+7, 7*m+24, 7*m+25, 6*m+23⟩]

private def moving2 (m i : ℤ) : Row :=
  ⟨7 + i, 10*m+34 + i, 4*m+14 - 2*i, 4*m+16 + i, 6*m+24 + i, 4*m+15 - 2*i⟩

private theorem cover2 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-2*m+(-14)) := by
  apply fillBoundary q m _ (fixed2 m) (moving2 m) hm (by simpa [fixed2] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed2 m).flatMap (marks (-2*m+(-14))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-14)) (moving2 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed2, moving2, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+7 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have v0 (l : 0 ≤ x-(7)) (h : x-(7) < m) := (hv (x-(7)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+9 ≤ x := by
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (2*m+8)-x) (h : (2*m+8)-x < m) := (hv ((2*m+8)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+16 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f0 := hf.1
    have v2 (l : 0 ≤ ((4*m+14)-x)/2) (h : ((4*m+14)-x)/2 < m) := (hv (((4*m+14)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((4*m+15)-x)/2) (h : ((4*m+15)-x)/2 < m) := (hv (((4*m+15)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+16 ≤ x := by
    have v3 (l : 0 ≤ x-(4*m+16)) (h : x-(4*m+16) < m) := (hv (x-(4*m+16)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+17 ≤ x := by
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (6*m+16)-x) (h : (6*m+16)-x < m) := (hv ((6*m+16)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+24 ≤ x := by
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(6*m+24)) (h : x-(6*m+24) < m) := (hv (x-(6*m+24)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+26 ≤ x := by
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (8*m+25)-x) (h : (8*m+25)-x < m) := (hv ((8*m+25)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+26 ≤ x := by
    have v9 (l : 0 ≤ (x-(8*m+26))/2) (h : (x-(8*m+26))/2 < m) := (hv ((x-(8*m+26))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(8*m+27))/2) (h : (x-(8*m+27))/2 < m) := (hv ((x-(8*m+27))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+34 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(10*m+34)) (h : x-(10*m+34) < m) := (hv (x-(10*m+34)) l h).2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+35 ≤ x := by
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+34)-x) (h : (12*m+34)-x < m) := (hv ((12*m+34)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed3 (m : ℤ) : List Row :=
  [⟨2*m+15, 2, 2*m+12, 6*m+22, 5, 2*m+11⟩,
   ⟨2*m+9, 10*m+30, 4*m+16, 10*m+32, 2*m+10, 10*m+31⟩,
   ⟨m+6, m+7, 7*m+23, 7*m+24, m+8, 7*m+25⟩]

private def moving3 (m i : ℤ) : Row :=
  ⟨6 + i, 10*m+33 + i, 4*m+12 - 2*i, 4*m+17 + i, 6*m+23 + i, 4*m+15 - 2*i⟩

private theorem cover3 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-2*m+(-13)) := by
  apply fillBoundary q m _ (fixed3 m) (moving3 m) hm (by simpa [fixed3] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed3 m).flatMap (marks (-2*m+(-13))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-13)) (moving3 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed3, moving3, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+6 ≤ x := by
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v0 (l : 0 ≤ x-(6)) (h : x-(6) < m) := (hv (x-(6)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+9 ≤ x := by
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (2*m+8)-x) (h : (2*m+8)-x < m) := (hv ((2*m+8)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+16 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v2 (l : 0 ≤ ((4*m+12)-x)/2) (h : ((4*m+12)-x)/2 < m) := (hv (((4*m+12)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((4*m+15)-x)/2) (h : ((4*m+15)-x)/2 < m) := (hv (((4*m+15)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+17 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(4*m+17)) (h : x-(4*m+17) < m) := (hv (x-(4*m+17)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+17 ≤ x := by
    have v8 (l : 0 ≤ (6*m+16)-x) (h : (6*m+16)-x < m) := (hv ((6*m+16)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+23 ≤ x := by
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v4 (l : 0 ≤ x-(6*m+23)) (h : x-(6*m+23) < m) := (hv (x-(6*m+23)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+26 ≤ x := by
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (8*m+25)-x) (h : (8*m+25)-x < m) := (hv ((8*m+25)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+26 ≤ x := by
    have v6 (l : 0 ≤ (x-(8*m+26))/2) (h : (x-(8*m+26))/2 < m) := (hv ((x-(8*m+26))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(8*m+27))/2) (h : (x-(8*m+27))/2 < m) := (hv ((x-(8*m+27))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+33 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(10*m+33)) (h : x-(10*m+33) < m) := (hv (x-(10*m+33)) l h).2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+33 ≤ x := by
    have v7 (l : 0 ≤ (12*m+32)-x) (h : (12*m+32)-x < m) := (hv ((12*m+32)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed4 (m : ℤ) : List Row :=
  [⟨2*m+14, 2*m+10, 6*m+20, 6*m+21, 4, 12*m+33⟩,
   ⟨3, 2*m+9, 10*m+30, 2*m+8, 10*m+32, 2*m+11⟩,
   ⟨m+5, 7*m+22, 7*m+24, m+7, m+6, 7*m+23⟩]

private def moving4 (m i : ℤ) : Row :=
  ⟨5 + i, 10*m+33 + i, 4*m+11 - 2*i, 4*m+15 + i, 6*m+22 + i, 4*m+14 - 2*i⟩

private theorem cover4 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (-2*m+(-12)) := by
  apply fillBoundary q m _ (fixed4 m) (moving4 m) hm (by simpa [fixed4] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed4 m).flatMap (marks (-2*m+(-12))) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-12)) (moving4 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed4, moving4, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+5 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v0 (l : 0 ≤ x-(5)) (h : x-(5) < m) := (hv (x-(5)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+8 ≤ x := by
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (2*m+7)-x) (h : (2*m+7)-x < m) := (hv ((2*m+7)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+15 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f0 := hf.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v2 (l : 0 ≤ ((4*m+11)-x)/2) (h : ((4*m+11)-x)/2 < m) := (hv (((4*m+11)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((4*m+14)-x)/2) (h : ((4*m+14)-x)/2 < m) := (hv (((4*m+14)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+15 ≤ x := by
    have v3 (l : 0 ≤ x-(4*m+15)) (h : x-(4*m+15) < m) := (hv (x-(4*m+15)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+15 ≤ x := by
    have v8 (l : 0 ≤ (6*m+14)-x) (h : (6*m+14)-x < m) := (hv ((6*m+14)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+22 ≤ x := by
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f3 := hf.2.2.2.1
    have v4 (l : 0 ≤ x-(6*m+22)) (h : x-(6*m+22) < m) := (hv (x-(6*m+22)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+25 ≤ x := by
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (8*m+24)-x) (h : (8*m+24)-x < m) := (hv ((8*m+24)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+25 ≤ x := by
    have v9 (l : 0 ≤ (x-(8*m+25))/2) (h : (x-(8*m+25))/2 < m) := (hv ((x-(8*m+25))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(8*m+26))/2) (h : (x-(8*m+26))/2 < m) := (hv ((x-(8*m+26))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+33 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(10*m+33)) (h : x-(10*m+33) < m) := (hv (x-(10*m+33)) l h).2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+33 ≤ x := by
    have v7 (l : 0 ≤ (12*m+32)-x) (h : (12*m+32)-x < m) := (hv ((12*m+32)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_TwoDown (k q h : ℕ) (a b : ℤ) (hq : 3 ≤ q)
    (size : k*k = q*(2*h+1)) (lo : (-10 : ℤ) ≤ b) (hi : b ≤ (-6 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*(-2*(q:ℤ)+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have cases : b = (-10) ∨ b = (-9) ∨ b = (-8) ∨ b = (-7) ∨ b = (-6) := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl
  · rw [show -2*(q:ℤ)+(-10) = -2*((q:ℤ)-3)+(-16) by omega]
    exact cover0 q _ (by omega) (by omega)
  · rw [show -2*(q:ℤ)+(-9) = -2*((q:ℤ)-3)+(-15) by omega]
    exact cover1 q _ (by omega) (by omega)
  · rw [show -2*(q:ℤ)+(-8) = -2*((q:ℤ)-3)+(-14) by omega]
    exact cover2 q _ (by omega) (by omega)
  · rw [show -2*(q:ℤ)+(-7) = -2*((q:ℤ)-3)+(-13) by omega]
    exact cover3 q _ (by omega) (by omega)
  · rw [show -2*(q:ℤ)+(-6) = -2*((q:ℤ)-3)+(-12) by omega]
    exact cover4 q _ (by omega) (by omega)

end NumberCube.Half
