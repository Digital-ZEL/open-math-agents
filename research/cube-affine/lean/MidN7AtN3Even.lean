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
  [⟨16*m+18, 3, 7*m+8, 2, 20*m+22, 7*m+9⟩,
   ⟨m+5, 10*m+12, m+4, 14*m+16, 10*m+13, 20*m+20⟩]

private def left0 (m i : ℤ) : Row :=
  ⟨4 + i, 9*m+12 + i, 6*m+7 - 2*i, 16*m+19 + i, 11*m+14 + i, 20*m+19 - 2*i⟩

private def right0 (m i : ℤ) : Row :=
  ⟨m+6 + i, 8*m+11 + i, 6*m+6 - 2*i, 17*m+20 + i, 10*m+14 + i, 20*m+18 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+2) :
    Covers q (-7*m+(-10)) := by
  let V := fun i : ℤ => if i < m then left0 m i else right0 m (i-m)
  apply fillBoundary q (2*m) _ (fixed0 m) V (by omega) (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (-7*m+(-10))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-7*m+(-10)) (left0 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-7*m+(-10)) (right0 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed0, left0, right0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : m+4 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f1 := hf.2.1
    have v0 (l : 0 ≤ x-(4)) (h : x-(4) < m) := (hl (x-(4)) l h).1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 2*m+6 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(m+6)) (h : x-(m+6) < m) := (hr (x-(m+6)) l h).1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+6 ≤ x := by
    have v6 (l : 0 ≤ (x-(2*m+6))/2) (h : (x-(2*m+6))/2 < m) := (hl ((x-(2*m+6))/2) l h).2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(2*m+7))/2) (h : (x-(2*m+7))/2 < m) := (hr ((x-(2*m+7))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 6*m+8 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v14 (l : 0 ≤ ((6*m+6)-x)/2) (h : ((6*m+6)-x)/2 < m) := (hr (((6*m+6)-x)/2) l h).2.2.1
    have v2 (l : 0 ≤ ((6*m+7)-x)/2) (h : ((6*m+7)-x)/2 < m) := (hl (((6*m+7)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 7*m+8 ≤ x := by
    have v19 (l : 0 ≤ (7*m+7)-x) (h : (7*m+7)-x < m) := (hr ((7*m+7)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 8*m+10 ≤ x := by
    have f2 := hf.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have v7 (l : 0 ≤ (8*m+9)-x) (h : (8*m+9)-x < m) := (hl ((8*m+9)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 9*m+11 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(8*m+11)) (h : x-(8*m+11) < m) := (hr (x-(8*m+11)) l h).2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 10*m+12 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(9*m+12)) (h : x-(9*m+12) < m) := (hl (x-(9*m+12)) l h).2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+14 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v16 (l : 0 ≤ x-(10*m+14)) (h : x-(10*m+14) < m) := (hr (x-(10*m+14)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+14 ≤ x := by
    have v4 (l : 0 ≤ x-(11*m+14)) (h : x-(11*m+14) < m) := (hl (x-(11*m+14)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+14 ≤ x := by
    have v11 (l : 0 ≤ (13*m+13)-x) (h : (13*m+13)-x < m) := (hl ((13*m+13)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 14*m+15 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v23 (l : 0 ≤ (14*m+14)-x) (h : (14*m+14)-x < m) := (hr ((14*m+14)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 15*m+17 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (15*m+16)-x) (h : (15*m+16)-x < m) := (hl ((15*m+16)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 16*m+17 ≤ x := by
    have v20 (l : 0 ≤ (16*m+16)-x) (h : (16*m+16)-x < m) := (hr ((16*m+16)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 17*m+19 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have v3 (l : 0 ≤ x-(16*m+19)) (h : x-(16*m+19) < m) := (hl (x-(16*m+19)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 18*m+20 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v15 (l : 0 ≤ x-(17*m+20)) (h : x-(17*m+20) < m) := (hr (x-(17*m+20)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+20 ≤ x := by
    have v17 (l : 0 ≤ ((20*m+18)-x)/2) (h : ((20*m+18)-x)/2 < m) := (hr (((20*m+18)-x)/2) l h).2.2.2.2.2.1
    have v5 (l : 0 ≤ ((20*m+19)-x)/2) (h : ((20*m+19)-x)/2 < m) := (hl (((20*m+19)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+23 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(20*m+23))/2) (h : (x-(20*m+23))/2 < m) := (hl ((x-(20*m+23))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(20*m+24))/2) (h : (x-(20*m+24))/2 < m) := (hr ((x-(20*m+24))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+23 ≤ x := by
    have v22 (l : 0 ≤ (23*m+22)-x) (h : (23*m+22)-x < m) := (hr ((23*m+22)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+24 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (24*m+23)-x) (h : (24*m+23)-x < m) := (hl ((24*m+23)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+24 ≤ x := by
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega

private def fixed1 (m : ℤ) : List Row :=
  [⟨m+4, 16*m+16, 2, 7*m+7, 3, 20*m+20⟩,
   ⟨4*m+6, 7*m+8, 16*m+18, 11*m+12, 18*m+19, 12*m+13⟩]

private def left1 (m i : ℤ) : Row :=
  ⟨4 + i, 9*m+11 + i, 6*m+6 - 2*i, 8*m+9 + i, m+5 + i, 20*m+18 - 2*i⟩

private def right1 (m i : ℤ) : Row :=
  ⟨10*m+12 + i, 17*m+19 + i, 6*m+5 - 2*i, 16*m+19 + i, 11*m+13 + i, 20*m+19 - 2*i⟩

private theorem cover1 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+2) :
    Covers q (-7*m+(-9)) := by
  let V := fun i : ℤ => if i < m then left1 m i else right1 m (i-m)
  apply fillBoundary q (2*m) _ (fixed1 m) V (by omega) (by simpa [fixed1] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed1 m).flatMap (marks (-7*m+(-9))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-7*m+(-9)) (left1 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-7*m+(-9)) (right1 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed1, left1, right1, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : m+4 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f4 := hf.2.2.2.2.1
    have v0 (l : 0 ≤ x-(4)) (h : x-(4) < m) := (hl (x-(4)) l h).1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 2*m+5 ≤ x := by
    have f0 := hf.1
    have v4 (l : 0 ≤ x-(m+5)) (h : x-(m+5) < m) := (hl (x-(m+5)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+5 ≤ x := by
    have v9 (l : 0 ≤ (x-(2*m+5))/2) (h : (x-(2*m+5))/2 < m) := (hl ((x-(2*m+5))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(2*m+6))/2) (h : (x-(2*m+6))/2 < m) := (hl ((x-(2*m+6))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 6*m+7 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v14 (l : 0 ≤ ((6*m+5)-x)/2) (h : ((6*m+5)-x)/2 < m) := (hr (((6*m+5)-x)/2) l h).2.2.1
    have v2 (l : 0 ≤ ((6*m+6)-x)/2) (h : ((6*m+6)-x)/2 < m) := (hl (((6*m+6)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 7*m+7 ≤ x := by
    have v8 (l : 0 ≤ (7*m+6)-x) (h : (7*m+6)-x < m) := (hl ((7*m+6)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 8*m+9 ≤ x := by
    have f3 := hf.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (8*m+8)-x) (h : (8*m+8)-x < m) := (hl ((8*m+8)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 9*m+9 ≤ x := by
    have v3 (l : 0 ≤ x-(8*m+9)) (h : x-(8*m+9) < m) := (hl (x-(8*m+9)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 10*m+11 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v1 (l : 0 ≤ x-(9*m+11)) (h : x-(9*m+11) < m) := (hl (x-(9*m+11)) l h).2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+12 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(10*m+12)) (h : x-(10*m+12) < m) := (hr (x-(10*m+12)) l h).1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+13 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v16 (l : 0 ≤ x-(11*m+13)) (h : x-(11*m+13) < m) := (hr (x-(11*m+13)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+14 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (13*m+13)-x) (h : (13*m+13)-x < m) := (hl ((13*m+13)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 14*m+15 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (14*m+14)-x) (h : (14*m+14)-x < m) := (hl ((14*m+14)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 15*m+16 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v20 (l : 0 ≤ (15*m+15)-x) (h : (15*m+15)-x < m) := (hr ((15*m+15)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 16*m+16 ≤ x := by
    have v19 (l : 0 ≤ (16*m+15)-x) (h : (16*m+15)-x < m) := (hr ((16*m+15)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 17*m+19 ≤ x := by
    have f1 := hf.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v15 (l : 0 ≤ x-(16*m+19)) (h : x-(16*m+19) < m) := (hr (x-(16*m+19)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 18*m+19 ≤ x := by
    have v13 (l : 0 ≤ x-(17*m+19)) (h : x-(17*m+19) < m) := (hr (x-(17*m+19)) l h).2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+20 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((20*m+18)-x)/2) (h : ((20*m+18)-x)/2 < m) := (hl (((20*m+18)-x)/2) l h).2.2.2.2.2.1
    have v17 (l : 0 ≤ ((20*m+19)-x)/2) (h : ((20*m+19)-x)/2 < m) := (hr (((20*m+19)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+22 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(20*m+22))/2) (h : (x-(20*m+22))/2 < m) := (hr ((x-(20*m+22))/2) l h).2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(20*m+23))/2) (h : (x-(20*m+23))/2 < m) := (hr ((x-(20*m+23))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+23 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v23 (l : 0 ≤ (23*m+22)-x) (h : (23*m+22)-x < m) := (hr ((23*m+22)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+24 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (24*m+23)-x) (h : (24*m+23)-x < m) := (hr ((24*m+23)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+24 ≤ x := by
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_MidN7AtN3Even (k q h : ℕ) (a b : ℤ) (hq : 2 ≤ q)
    (par : q % 2 = 0) (size : k*k = q*(2*h+1)) (lo : (-3 : ℤ) ≤ b) (hi : b ≤ (-2 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*((-7*(q:ℤ)+0)/2+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have cases : b = (-3) ∨ b = (-2) := by omega
  rcases cases with rfl | rfl
  · rw [show (-7*(q:ℤ)+0)/2+(-3) = -7*(((q:ℤ)-2)/2)+(-10) by omega]
    exact cover0 q _ (by omega) (by omega)
  · rw [show (-7*(q:ℤ)+0)/2+(-2) = -7*(((q:ℤ)-2)/2)+(-9) by omega]
    exact cover1 q _ (by omega) (by omega)

end NumberCube.Half
