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
  [⟨6*m+3, 12*m+9, 12*m+8, 18*m+14, 15*m+12, 18*m+13⟩,
   ⟨7*m+4, 4*m+2, 9*m+5, 24*m+22, 9*m+7, 22*m+17⟩]

private def left0 (m i : ℤ) : Row :=
  ⟨0 + i, 18*m+15 + i, 15*m+9 - 2*i, 6*m+4 + i, 12*m+10 + i, 15*m+8 - 2*i⟩

private def right0 (m i : ℤ) : Row :=
  ⟨2*m+1 + i, 22*m+19 + i, 9*m+3 - 2*i, 4*m+3 + i, 20*m+16 + i, 9*m+4 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+2) :
    Covers q (-9*m+(-6)) := by
  let V := fun i : ℤ => if i < m then left0 m i else right0 m (i-m)
  apply fillBoundary q (2*m) _ (fixed0 m) V (by omega) (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (-9*m+(-6))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-9*m+(-6)) (left0 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-9*m+(-6)) (right0 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed0, left0, right0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : m ≤ x := by
    have v0 (l : 0 ≤ x-(0)) (h : x-(0) < m) := (hl (x-(0)) l h).1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 2*m ≤ x := by
    have v23 (l : 0 ≤ (2*m-1)-x) (h : (2*m-1)-x < m) := (hr ((2*m-1)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 3*m+1 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(2*m+1)) (h : x-(2*m+1) < m) := (hr (x-(2*m+1)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 4*m+1 ≤ x := by
    have v20 (l : 0 ≤ (4*m)-x) (h : (4*m)-x < m) := (hr ((4*m)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 5*m+3 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v15 (l : 0 ≤ x-(4*m+3)) (h : x-(4*m+3) < m) := (hr (x-(4*m+3)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 6*m+3 ≤ x := by
    have v11 (l : 0 ≤ (6*m+2)-x) (h : (6*m+2)-x < m) := (hl ((6*m+2)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 7*m+4 ≤ x := by
    have f0 := hf.1
    have v3 (l : 0 ≤ x-(6*m+4)) (h : x-(6*m+4) < m) := (hl (x-(6*m+4)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+5 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v14 (l : 0 ≤ ((9*m+3)-x)/2) (h : ((9*m+3)-x)/2 < m) := (hr (((9*m+3)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((9*m+4)-x)/2) (h : ((9*m+4)-x)/2 < m) := (hr (((9*m+4)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+8 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(9*m+8))/2) (h : (x-(9*m+8))/2 < m) := (hl ((x-(9*m+8))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(9*m+9))/2) (h : (x-(9*m+9))/2 < m) := (hl ((x-(9*m+9))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+8 ≤ x := by
    have v8 (l : 0 ≤ (12*m+7)-x) (h : (12*m+7)-x < m) := (hl ((12*m+7)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+10 ≤ x := by
    have f2 := hf.2.2.1
    have f1 := hf.2.1
    have v4 (l : 0 ≤ x-(12*m+10)) (h : x-(12*m+10) < m) := (hl (x-(12*m+10)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+10 ≤ x := by
    have v5 (l : 0 ≤ ((15*m+8)-x)/2) (h : ((15*m+8)-x)/2 < m) := (hl (((15*m+8)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((15*m+9)-x)/2) (h : ((15*m+9)-x)/2 < m) := (hl (((15*m+9)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 17*m+13 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(15*m+13))/2) (h : (x-(15*m+13))/2 < m) := (hr ((x-(15*m+13))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(15*m+14))/2) (h : (x-(15*m+14))/2 < m) := (hr ((x-(15*m+14))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 18*m+13 ≤ x := by
    have v10 (l : 0 ≤ (18*m+12)-x) (h : (18*m+12)-x < m) := (hl ((18*m+12)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 19*m+15 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v1 (l : 0 ≤ x-(18*m+15)) (h : x-(18*m+15) < m) := (hl (x-(18*m+15)) l h).2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 20*m+15 ≤ x := by
    have v22 (l : 0 ≤ (20*m+14)-x) (h : (20*m+14)-x < m) := (hr ((20*m+14)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 21*m+16 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v16 (l : 0 ≤ x-(20*m+16)) (h : x-(20*m+16) < m) := (hr (x-(20*m+16)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+17 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (22*m+16)-x) (h : (22*m+16)-x < m) := (hr ((22*m+16)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+19 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(22*m+19)) (h : x-(22*m+19) < m) := (hr (x-(22*m+19)) l h).2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+19 ≤ x := by
    have v7 (l : 0 ≤ (24*m+18)-x) (h : (24*m+18)-x < m) := (hl ((24*m+18)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+24 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega

private def fixed1 (m : ℤ) : List Row :=
  [⟨14*m+11, 13*m+10, 3*m, 18*m+14, 6*m+3, 18*m+15⟩,
   ⟨12*m+7, 9*m+6, 24*m+22, 6*m+2, 7*m+4, 20*m+18⟩]

private def left1 (m i : ℤ) : Row :=
  ⟨2*m + i, 7*m+6 + i, 12*m+5 - 2*i, 3*m+1 + i, 6*m+4 + i, 12*m+6 - 2*i⟩

private def right1 (m i : ℤ) : Row :=
  ⟨12*m+10 + i, 15*m+14 + i, 18*m+12 - 2*i, 14*m+12 + i, 13*m+11 + i, 18*m+13 - 2*i⟩

private theorem cover1 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+2) :
    Covers q (-9*m+(-5)) := by
  let V := fun i : ℤ => if i < m then left1 m i else right1 m (i-m)
  apply fillBoundary q (2*m) _ (fixed1 m) V (by omega) (by simpa [fixed1] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed1 m).flatMap (marks (-9*m+(-5))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-9*m+(-5)) (left1 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-9*m+(-5)) (right1 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed1, left1, right1, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : 2*m ≤ x := by
    have v9 (l : 0 ≤ (x-(0))/2) (h : (x-(0))/2 < m) := (hl ((x-(0))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(1))/2) (h : (x-(1))/2 < m) := (hl ((x-(1))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 3*m ≤ x := by
    have v0 (l : 0 ≤ x-(2*m)) (h : x-(2*m) < m) := (hl (x-(2*m)) l h).1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+1 ≤ x := by
    have f2 := hf.2.2.1
    have v3 (l : 0 ≤ x-(3*m+1)) (h : x-(3*m+1) < m) := (hl (x-(3*m+1)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 5*m+2 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (5*m+1)-x) (h : (5*m+1)-x < m) := (hl ((5*m+1)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 6*m+2 ≤ x := by
    have v8 (l : 0 ≤ (6*m+1)-x) (h : (6*m+1)-x < m) := (hl ((6*m+1)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 7*m+4 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v4 (l : 0 ≤ x-(6*m+4)) (h : x-(6*m+4) < m) := (hl (x-(6*m+4)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 8*m+6 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(7*m+6)) (h : x-(7*m+6) < m) := (hl (x-(7*m+6)) l h).2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+6 ≤ x := by
    have v10 (l : 0 ≤ (9*m+5)-x) (h : (9*m+5)-x < m) := (hl ((9*m+5)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 10*m+7 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (10*m+6)-x) (h : (10*m+6)-x < m) := (hl ((10*m+6)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+7 ≤ x := by
    have v2 (l : 0 ≤ ((12*m+5)-x)/2) (h : ((12*m+5)-x)/2 < m) := (hl (((12*m+5)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((12*m+6)-x)/2) (h : ((12*m+6)-x)/2 < m) := (hl (((12*m+6)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+10 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(12*m+10)) (h : x-(12*m+10) < m) := (hr (x-(12*m+10)) l h).1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 14*m+11 ≤ x := by
    have f1 := hf.2.1
    have v16 (l : 0 ≤ x-(13*m+11)) (h : x-(13*m+11) < m) := (hr (x-(13*m+11)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 15*m+12 ≤ x := by
    have f0 := hf.1
    have v15 (l : 0 ≤ x-(14*m+12)) (h : x-(14*m+12) < m) := (hr (x-(14*m+12)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 16*m+14 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(15*m+14)) (h : x-(15*m+14) < m) := (hr (x-(15*m+14)) l h).2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 18*m+14 ≤ x := by
    have v14 (l : 0 ≤ ((18*m+12)-x)/2) (h : ((18*m+12)-x)/2 < m) := (hr (((18*m+12)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((18*m+13)-x)/2) (h : ((18*m+13)-x)/2 < m) := (hr (((18*m+13)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 20*m+18 ≤ x := by
    have f3 := hf.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(18*m+18))/2) (h : (x-(18*m+18))/2 < m) := (hr ((x-(18*m+18))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(18*m+19))/2) (h : (x-(18*m+19))/2 < m) := (hr ((x-(18*m+19))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 21*m+19 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v23 (l : 0 ≤ (21*m+18)-x) (h : (21*m+18)-x < m) := (hr ((21*m+18)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+20 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (22*m+19)-x) (h : (22*m+19)-x < m) := (hr ((22*m+19)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+20 ≤ x := by
    have v20 (l : 0 ≤ (23*m+19)-x) (h : (23*m+19)-x < m) := (hr ((23*m+19)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+22 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (24*m+21)-x) (h : (24*m+21)-x < m) := (hr ((24*m+21)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+24 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_MidN9AtP3Even (k q h : ℕ) (a b : ℤ) (hq : 2 ≤ q)
    (par : q % 2 = 0) (size : k*k = q*(2*h+1)) (lo : (3 : ℤ) ≤ b) (hi : b ≤ (4 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*((-9*(q:ℤ)+0)/2+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have cases : b = (3) ∨ b = (4) := by omega
  rcases cases with rfl | rfl
  · rw [show (-9*(q:ℤ)+0)/2+(3) = -9*(((q:ℤ)-2)/2)+(-6) by omega]
    exact cover0 q _ (by omega) (by omega)
  · rw [show (-9*(q:ℤ)+0)/2+(4) = -9*(((q:ℤ)-2)/2)+(-5) by omega]
    exact cover1 q _ (by omega) (by omega)

end NumberCube.Half
