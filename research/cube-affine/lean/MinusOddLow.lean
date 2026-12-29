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
  [⟨m+5, 24*m+34, 2, 2*m+6, 3, 24*m+35⟩,
   ⟨4*m+10, 11*m+19, 4, 11*m+18, 9*m+16, 17*m+25⟩,
   ⟨2*m+7, 2*m+9, 6*m+11, 11*m+17, 7*m+13, 17*m+24⟩]

private def left0 (m i : ℤ) : Row :=
  ⟨5 + i, 22*m+31 + i, 4*m+9 - 2*i, 5*m+11 + i, 17*m+26 + i, 4*m+8 - 2*i⟩

private def right0 (m i : ℤ) : Row :=
  ⟨4*m+11 + i, 11*m+20 + i, 11*m+15 - 2*i, 7*m+14 + i, 8*m+14 + i, 11*m+16 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+3) :
    Covers q (-2*m+(-8)) := by
  let V := fun i : ℤ => if i < m then left0 m i else right0 m (i-m)
  apply fillBoundary q (2*m) _ (fixed0 m) V (by omega) (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (-2*m+(-8))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-8)) (left0 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-8)) (right0 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed0, left0, right0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : m+5 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f4 := hf.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(5)) (h : x-(5) < m) := (hl (x-(5)) l h).1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 2*m+6 ≤ x := by
    have f0 := hf.1
    have v11 (l : 0 ≤ (2*m+5)-x) (h : (2*m+5)-x < m) := (hl ((2*m+5)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+10 ≤ x := by
    have f3 := hf.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((4*m+8)-x)/2) (h : ((4*m+8)-x)/2 < m) := (hl (((4*m+8)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((4*m+9)-x)/2) (h : ((4*m+9)-x)/2 < m) := (hl (((4*m+9)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 5*m+11 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(4*m+11)) (h : x-(4*m+11) < m) := (hr (x-(4*m+11)) l h).1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 6*m+11 ≤ x := by
    have v3 (l : 0 ≤ x-(5*m+11)) (h : x-(5*m+11) < m) := (hl (x-(5*m+11)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 7*m+13 ≤ x := by
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (7*m+12)-x) (h : (7*m+12)-x < m) := (hl ((7*m+12)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 8*m+14 ≤ x := by
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v15 (l : 0 ≤ x-(7*m+14)) (h : x-(7*m+14) < m) := (hr (x-(7*m+14)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+14 ≤ x := by
    have v16 (l : 0 ≤ x-(8*m+14)) (h : x-(8*m+14) < m) := (hr (x-(8*m+14)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+17 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v14 (l : 0 ≤ ((11*m+15)-x)/2) (h : ((11*m+15)-x)/2 < m) := (hr (((11*m+15)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((11*m+16)-x)/2) (h : ((11*m+16)-x)/2 < m) := (hr (((11*m+16)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+20 ≤ x := by
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(11*m+20)) (h : x-(11*m+20) < m) := (hr (x-(11*m+20)) l h).2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+20 ≤ x := by
    have v23 (l : 0 ≤ (13*m+19)-x) (h : (13*m+19)-x < m) := (hr ((13*m+19)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+22 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(13*m+20))/2) (h : (x-(13*m+20))/2 < m) := (hr ((x-(13*m+20))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(13*m+23))/2) (h : (x-(13*m+23))/2 < m) := (hr ((x-(13*m+23))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 16*m+22 ≤ x := by
    have v20 (l : 0 ≤ (16*m+21)-x) (h : (16*m+21)-x < m) := (hr ((16*m+21)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 17*m+23 ≤ x := by
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (17*m+22)-x) (h : (17*m+22)-x < m) := (hr ((17*m+22)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 18*m+26 ≤ x := by
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(17*m+26)) (h : x-(17*m+26) < m) := (hl (x-(17*m+26)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 19*m+27 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (19*m+26)-x) (h : (19*m+26)-x < m) := (hl ((19*m+26)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+28 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (20*m+27)-x) (h : (20*m+27)-x < m) := (hr ((20*m+27)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+28 ≤ x := by
    have v6 (l : 0 ≤ (x-(20*m+28))/2) (h : (x-(20*m+28))/2 < m) := (hl ((x-(20*m+28))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(20*m+29))/2) (h : (x-(20*m+29))/2 < m) := (hl ((x-(20*m+29))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+31 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(22*m+31)) (h : x-(22*m+31) < m) := (hl (x-(22*m+31)) l h).2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+33 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (24*m+32)-x) (h : (24*m+32)-x < m) := (hl ((24*m+32)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+36 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f5 := hf.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega

private def fixed1 (m : ℤ) : List Row :=
  [⟨2*m+5, 2*m+9, 0, 2*m+8, 18*m+22, 6*m+13⟩,
   ⟨24*m+35, m+3, 23*m+29, m+4, 24*m+33, 2*m+6⟩,
   ⟨5*m+10, 9*m+14, 6*m+12, 11*m+15, 11*m+16, 13*m+18⟩]

private def left1 (m i : ℤ) : Row :=
  ⟨3 + i, 22*m+29 + i, 4*m+9 - 2*i, 5*m+11 + i, 17*m+22 + i, 4*m+8 - 2*i⟩

private def right1 (m i : ℤ) : Row :=
  ⟨4*m+10 + i, 11*m+17 + i, 11*m+13 - 2*i, 7*m+14 + i, 8*m+14 + i, 11*m+14 - 2*i⟩

private theorem cover1 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+3) :
    Covers q (-2*m+(-7)) := by
  let V := fun i : ℤ => if i < m then left1 m i else right1 m (i-m)
  apply fillBoundary q (2*m) _ (fixed1 m) V (by omega) (by simpa [fixed1] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed1 m).flatMap (marks (-2*m+(-7))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-7)) (left1 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-7)) (right1 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed1, left1, right1, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : m+3 ≤ x := by
    have f2 := hf.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(3)) (h : x-(3) < m) := (hl (x-(3)) l h).1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 2*m+5 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (2*m+4)-x) (h : (2*m+4)-x < m) := (hl ((2*m+4)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+10 ≤ x := by
    have f0 := hf.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f1 := hf.2.1
    have v5 (l : 0 ≤ ((4*m+8)-x)/2) (h : ((4*m+8)-x)/2 < m) := (hl (((4*m+8)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((4*m+9)-x)/2) (h : ((4*m+9)-x)/2 < m) := (hl (((4*m+9)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 5*m+10 ≤ x := by
    have v12 (l : 0 ≤ x-(4*m+10)) (h : x-(4*m+10) < m) := (hr (x-(4*m+10)) l h).1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 6*m+11 ≤ x := by
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(5*m+11)) (h : x-(5*m+11) < m) := (hl (x-(5*m+11)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 7*m+14 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have v8 (l : 0 ≤ (7*m+13)-x) (h : (7*m+13)-x < m) := (hl ((7*m+13)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 8*m+14 ≤ x := by
    have v15 (l : 0 ≤ x-(7*m+14)) (h : x-(7*m+14) < m) := (hr (x-(7*m+14)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+14 ≤ x := by
    have v16 (l : 0 ≤ x-(8*m+14)) (h : x-(8*m+14) < m) := (hr (x-(8*m+14)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+15 ≤ x := by
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v14 (l : 0 ≤ ((11*m+13)-x)/2) (h : ((11*m+13)-x)/2 < m) := (hr (((11*m+13)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((11*m+14)-x)/2) (h : ((11*m+14)-x)/2 < m) := (hr (((11*m+14)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+17 ≤ x := by
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(11*m+17)) (h : x-(11*m+17) < m) := (hr (x-(11*m+17)) l h).2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+18 ≤ x := by
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v23 (l : 0 ≤ (13*m+17)-x) (h : (13*m+17)-x < m) := (hr ((13*m+17)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+20 ≤ x := by
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(13*m+20))/2) (h : (x-(13*m+20))/2 < m) := (hr ((x-(13*m+20))/2) l h).2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(13*m+21))/2) (h : (x-(13*m+21))/2 < m) := (hr ((x-(13*m+21))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 16*m+21 ≤ x := by
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v20 (l : 0 ≤ (16*m+20)-x) (h : (16*m+20)-x < m) := (hr ((16*m+20)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 17*m+22 ≤ x := by
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v22 (l : 0 ≤ (17*m+21)-x) (h : (17*m+21)-x < m) := (hr ((17*m+21)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 18*m+22 ≤ x := by
    have v4 (l : 0 ≤ x-(17*m+22)) (h : x-(17*m+22) < m) := (hl (x-(17*m+22)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 19*m+24 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (19*m+23)-x) (h : (19*m+23)-x < m) := (hl ((19*m+23)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+24 ≤ x := by
    have v19 (l : 0 ≤ (20*m+23)-x) (h : (20*m+23)-x < m) := (hr ((20*m+23)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+25 ≤ x := by
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(20*m+25))/2) (h : (x-(20*m+25))/2 < m) := (hl ((x-(20*m+25))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(20*m+26))/2) (h : (x-(20*m+26))/2 < m) := (hl ((x-(20*m+26))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+29 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(22*m+29)) (h : x-(22*m+29) < m) := (hl (x-(22*m+29)) l h).2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+32 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (24*m+31)-x) (h : (24*m+31)-x < m) := (hl ((24*m+31)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+36 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega

private def fixed2 (m : ℤ) : List Row :=
  [⟨3*m+7, 17*m+27, 2, 6*m+13, 2*m+3, 21*m+33⟩,
   ⟨1, 2*m+5, 17*m+26, 6*m+11, 11*m+19, 13*m+22⟩,
   ⟨4, 4*m+8, 6*m+12, 9*m+15, 12*m+20, 11*m+18⟩]

private def left2 (m i : ℤ) : Row :=
  ⟨3*m+8 + i, 21*m+34 + i, 2*m+1 - 2*i, 6*m+14 + i, 18*m+29 + i, 2*m+4 - 2*i⟩

private def right2 (m i : ℤ) : Row :=
  ⟨4*m+10 + i, 11*m+20 + i, 11*m+15 - 2*i, 8*m+15 + i, 7*m+14 + i, 11*m+16 - 2*i⟩

private theorem cover2 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+3) :
    Covers q (-2*m+(-6)) := by
  let V := fun i : ℤ => if i < m then left2 m i else right2 m (i-m)
  apply fillBoundary q (2*m) _ (fixed2 m) V (by omega) (by simpa [fixed2] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed2 m).flatMap (marks (-2*m+(-6))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-6)) (left2 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-6)) (right2 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed2, left2, right2, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : 2*m+5 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v2 (l : 0 ≤ ((2*m+1)-x)/2) (h : ((2*m+1)-x)/2 < m) := (hl (((2*m+1)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((2*m+4)-x)/2) (h : ((2*m+4)-x)/2 < m) := (hl (((2*m+4)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 3*m+7 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (3*m+6)-x) (h : (3*m+6)-x < m) := (hl ((3*m+6)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+8 ≤ x := by
    have f0 := hf.1
    have v0 (l : 0 ≤ x-(3*m+8)) (h : x-(3*m+8) < m) := (hl (x-(3*m+8)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 5*m+10 ≤ x := by
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(4*m+10)) (h : x-(4*m+10) < m) := (hr (x-(4*m+10)) l h).1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 6*m+10 ≤ x := by
    have v8 (l : 0 ≤ (6*m+9)-x) (h : (6*m+9)-x < m) := (hl ((6*m+9)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 7*m+14 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v3 (l : 0 ≤ x-(6*m+14)) (h : x-(6*m+14) < m) := (hl (x-(6*m+14)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 8*m+14 ≤ x := by
    have v16 (l : 0 ≤ x-(7*m+14)) (h : x-(7*m+14) < m) := (hr (x-(7*m+14)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+15 ≤ x := by
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v15 (l : 0 ≤ x-(8*m+15)) (h : x-(8*m+15) < m) := (hr (x-(8*m+15)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+17 ≤ x := by
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v14 (l : 0 ≤ ((11*m+15)-x)/2) (h : ((11*m+15)-x)/2 < m) := (hr (((11*m+15)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((11*m+16)-x)/2) (h : ((11*m+16)-x)/2 < m) := (hr (((11*m+16)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+20 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(11*m+20)) (h : x-(11*m+20) < m) := (hr (x-(11*m+20)) l h).2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+21 ≤ x := by
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v23 (l : 0 ≤ (13*m+20)-x) (h : (13*m+20)-x < m) := (hr ((13*m+20)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+23 ≤ x := by
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(13*m+23))/2) (h : (x-(13*m+23))/2 < m) := (hr ((x-(13*m+23))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(13*m+24))/2) (h : (x-(13*m+24))/2 < m) := (hr ((x-(13*m+24))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 16*m+25 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (16*m+24)-x) (h : (16*m+24)-x < m) := (hr ((16*m+24)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 17*m+25 ≤ x := by
    have v20 (l : 0 ≤ (17*m+24)-x) (h : (17*m+24)-x < m) := (hr ((17*m+24)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 18*m+28 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have v10 (l : 0 ≤ (18*m+27)-x) (h : (18*m+27)-x < m) := (hl ((18*m+27)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 19*m+29 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(18*m+29)) (h : x-(18*m+29) < m) := (hl (x-(18*m+29)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+30 ≤ x := by
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (20*m+29)-x) (h : (20*m+29)-x < m) := (hr ((20*m+29)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 21*m+30 ≤ x := by
    have v7 (l : 0 ≤ (21*m+29)-x) (h : (21*m+29)-x < m) := (hl ((21*m+29)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 22*m+34 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(21*m+34)) (h : x-(21*m+34) < m) := (hl (x-(21*m+34)) l h).2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+36 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(22*m+36))/2) (h : (x-(22*m+36))/2 < m) := (hl ((x-(22*m+36))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(22*m+37))/2) (h : (x-(22*m+37))/2 < m) := (hl ((x-(22*m+37))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+36 ≤ x := by
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega

private def fixed3 (m : ℤ) : List Row :=
  [⟨12*m+20, 2*m+4, m+1, 8*m+13, m+2, 8*m+14⟩,
   ⟨9*m+16, 9*m+15, 15*m+22, 11*m+18, 13*m+21, 11*m+17⟩,
   ⟨2*m+3, 2*m+7, 16*m+23, 8*m+12, 16*m+24, 4*m+8⟩]

private def left3 (m i : ℤ) : Row :=
  ⟨0 + i, 22*m+35 + i, 4*m+4 - 2*i, 5*m+9 + i, 17*m+27 + i, 4*m+7 - 2*i⟩

private def right3 (m i : ℤ) : Row :=
  ⟨4*m+9 + i, 11*m+19 + i, 11*m+15 - 2*i, 7*m+12 + i, 8*m+15 + i, 11*m+16 - 2*i⟩

private theorem cover3 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+3) :
    Covers q (-2*m+(-5)) := by
  let V := fun i : ℤ => if i < m then left3 m i else right3 m (i-m)
  apply fillBoundary q (2*m) _ (fixed3 m) V (by omega) (by simpa [fixed3] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed3 m).flatMap (marks (-2*m+(-5))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-5)) (left3 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-5)) (right3 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed3, left3, right3, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : m ≤ x := by
    have v0 (l : 0 ≤ x-(0)) (h : x-(0) < m) := (hl (x-(0)) l h).1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 2*m+3 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f4 := hf.2.2.2.2.1
    have v11 (l : 0 ≤ (2*m+2)-x) (h : (2*m+2)-x < m) := (hl ((2*m+2)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+8 ≤ x := by
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v2 (l : 0 ≤ ((4*m+4)-x)/2) (h : ((4*m+4)-x)/2 < m) := (hl (((4*m+4)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((4*m+7)-x)/2) (h : ((4*m+7)-x)/2 < m) := (hl (((4*m+7)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 5*m+9 ≤ x := by
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(4*m+9)) (h : x-(4*m+9) < m) := (hr (x-(4*m+9)) l h).1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 6*m+9 ≤ x := by
    have v3 (l : 0 ≤ x-(5*m+9)) (h : x-(5*m+9) < m) := (hl (x-(5*m+9)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 7*m+9 ≤ x := by
    have v8 (l : 0 ≤ (7*m+8)-x) (h : (7*m+8)-x < m) := (hl ((7*m+8)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 8*m+12 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v15 (l : 0 ≤ x-(7*m+12)) (h : x-(7*m+12) < m) := (hr (x-(7*m+12)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+15 ≤ x := by
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have v16 (l : 0 ≤ x-(8*m+15)) (h : x-(8*m+15) < m) := (hr (x-(8*m+15)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+17 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v14 (l : 0 ≤ ((11*m+15)-x)/2) (h : ((11*m+15)-x)/2 < m) := (hr (((11*m+15)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((11*m+16)-x)/2) (h : ((11*m+16)-x)/2 < m) := (hr (((11*m+16)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+19 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(11*m+19)) (h : x-(11*m+19) < m) := (hr (x-(11*m+19)) l h).2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+21 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f0 := hf.1
    have v23 (l : 0 ≤ (13*m+20)-x) (h : (13*m+20)-x < m) := (hr ((13*m+20)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+22 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(13*m+22))/2) (h : (x-(13*m+22))/2 < m) := (hr ((x-(13*m+22))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(13*m+23))/2) (h : (x-(13*m+23))/2 < m) := (hr ((x-(13*m+23))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 16*m+23 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v20 (l : 0 ≤ (16*m+22)-x) (h : (16*m+22)-x < m) := (hr ((16*m+22)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 17*m+27 ≤ x := by
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (17*m+26)-x) (h : (17*m+26)-x < m) := (hr ((17*m+26)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 18*m+27 ≤ x := by
    have v4 (l : 0 ≤ x-(17*m+27)) (h : x-(17*m+27) < m) := (hl (x-(17*m+27)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 19*m+30 ≤ x := by
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (19*m+29)-x) (h : (19*m+29)-x < m) := (hl ((19*m+29)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+30 ≤ x := by
    have v19 (l : 0 ≤ (20*m+29)-x) (h : (20*m+29)-x < m) := (hr ((20*m+29)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+30 ≤ x := by
    have v6 (l : 0 ≤ (x-(20*m+30))/2) (h : (x-(20*m+30))/2 < m) := (hl ((x-(20*m+30))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(20*m+31))/2) (h : (x-(20*m+31))/2 < m) := (hl ((x-(20*m+31))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+35 ≤ x := by
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(22*m+35)) (h : x-(22*m+35) < m) := (hl (x-(22*m+35)) l h).2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+35 ≤ x := by
    have v7 (l : 0 ≤ (24*m+34)-x) (h : (24*m+34)-x < m) := (hl ((24*m+34)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+36 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_MinusOddLow (k q h : ℕ) (a b : ℤ) (hq : 3 ≤ q)
    (par : q % 2 = 1) (size : k*k = q*(2*h+1)) (lo : (-5 : ℤ) ≤ b) (hi : b ≤ (-2 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*(-1*(q:ℤ)+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have cases : b = (-5) ∨ b = (-4) ∨ b = (-3) ∨ b = (-2) := by omega
  rcases cases with rfl | rfl | rfl | rfl
  · rw [show -1*(q:ℤ)+(-5) = -2*(((q:ℤ)-3)/2)+(-8) by omega]
    exact cover0 q _ (by omega) (by omega)
  · rw [show -1*(q:ℤ)+(-4) = -2*(((q:ℤ)-3)/2)+(-7) by omega]
    exact cover1 q _ (by omega) (by omega)
  · rw [show -1*(q:ℤ)+(-3) = -2*(((q:ℤ)-3)/2)+(-6) by omega]
    exact cover2 q _ (by omega) (by omega)
  · rw [show -1*(q:ℤ)+(-2) = -2*(((q:ℤ)-3)/2)+(-5) by omega]
    exact cover3 q _ (by omega) (by omega)

end NumberCube.Half
