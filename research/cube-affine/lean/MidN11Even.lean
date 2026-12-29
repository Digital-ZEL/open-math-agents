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
  [⟨1, 11*m+11, 12*m+13, 2, 18*m+18, 15*m+16⟩,
   ⟨2*m+4, 13*m+14, 19*m+19, 9*m+10, 9*m+9, 22*m+23⟩]

private def left0 (m i : ℤ) : Row :=
  ⟨3 + i, 18*m+19 + i, 17*m+16 - 2*i, 6*m+7 + i, 12*m+14 + i, 17*m+15 - 2*i⟩

private def right0 (m i : ℤ) : Row :=
  ⟨2*m+5 + i, 22*m+24 + i, 11*m+9 - 2*i, 4*m+7 + i, 20*m+21 + i, 11*m+10 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+2) :
    Covers q (-11*m+(-12)) := by
  let V := fun i : ℤ => if i < m then left0 m i else right0 m (i-m)
  apply fillBoundary q (2*m) _ (fixed0 m) V (by omega) (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (-11*m+(-12))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-11*m+(-12)) (left0 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-11*m+(-12)) (right0 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed0, left0, right0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : m+3 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f0 := hf.1
    have f3 := hf.2.2.2.1
    have v0 (l : 0 ≤ x-(3)) (h : x-(3) < m) := (hl (x-(3)) l h).1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 2*m+4 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have v23 (l : 0 ≤ (2*m+3)-x) (h : (2*m+3)-x < m) := (hr ((2*m+3)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 3*m+5 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(2*m+5)) (h : x-(2*m+5) < m) := (hr (x-(2*m+5)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 4*m+5 ≤ x := by
    have v20 (l : 0 ≤ (4*m+4)-x) (h : (4*m+4)-x < m) := (hr ((4*m+4)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 5*m+7 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v15 (l : 0 ≤ x-(4*m+7)) (h : x-(4*m+7) < m) := (hr (x-(4*m+7)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 6*m+7 ≤ x := by
    have v11 (l : 0 ≤ (6*m+6)-x) (h : (6*m+6)-x < m) := (hl ((6*m+6)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 7*m+7 ≤ x := by
    have v3 (l : 0 ≤ x-(6*m+7)) (h : x-(6*m+7) < m) := (hl (x-(6*m+7)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+9 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(7*m+9))/2) (h : (x-(7*m+9))/2 < m) := (hl ((x-(7*m+9))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(7*m+10))/2) (h : (x-(7*m+10))/2 < m) := (hl ((x-(7*m+10))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+11 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v14 (l : 0 ≤ ((11*m+9)-x)/2) (h : ((11*m+9)-x)/2 < m) := (hr (((11*m+9)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((11*m+10)-x)/2) (h : ((11*m+10)-x)/2 < m) := (hr (((11*m+10)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+12 ≤ x := by
    have f1 := hf.2.1
    have v8 (l : 0 ≤ (12*m+11)-x) (h : (12*m+11)-x < m) := (hl ((12*m+11)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+14 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have v4 (l : 0 ≤ x-(12*m+14)) (h : x-(12*m+14) < m) := (hl (x-(12*m+14)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+16 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v21 (l : 0 ≤ (x-(13*m+16))/2) (h : (x-(13*m+16))/2 < m) := (hr ((x-(13*m+16))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(13*m+17))/2) (h : (x-(13*m+17))/2 < m) := (hr ((x-(13*m+17))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 17*m+17 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((17*m+15)-x)/2) (h : ((17*m+15)-x)/2 < m) := (hl (((17*m+15)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((17*m+16)-x)/2) (h : ((17*m+16)-x)/2 < m) := (hl (((17*m+16)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 18*m+18 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (18*m+17)-x) (h : (18*m+17)-x < m) := (hl ((18*m+17)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 19*m+19 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have v1 (l : 0 ≤ x-(18*m+19)) (h : x-(18*m+19) < m) := (hl (x-(18*m+19)) l h).2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 20*m+20 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (20*m+19)-x) (h : (20*m+19)-x < m) := (hr ((20*m+19)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 21*m+21 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v16 (l : 0 ≤ x-(20*m+21)) (h : x-(20*m+21) < m) := (hr (x-(20*m+21)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+22 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (22*m+21)-x) (h : (22*m+21)-x < m) := (hr ((22*m+21)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+24 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(22*m+24)) (h : x-(22*m+24) < m) := (hr (x-(22*m+24)) l h).2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+24 ≤ x := by
    have v7 (l : 0 ≤ (24*m+23)-x) (h : (24*m+23)-x < m) := (hl ((24*m+23)-x) l h).2.2.2.2.2.2.2.1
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
  [⟨4*m+4, 9*m+7, 5*m+5, 9*m+8, 9*m+9, 22*m+22⟩,
   ⟨4*m+3, 18*m+18, 15*m+16, 13*m+12, 13*m+13, 19*m+19⟩]

private def left1 (m i : ℤ) : Row :=
  ⟨0 + i, 18*m+19 + i, 17*m+15 - 2*i, 6*m+6 + i, 12*m+12 + i, 17*m+16 - 2*i⟩

private def right1 (m i : ℤ) : Row :=
  ⟨2*m+1 + i, 22*m+24 + i, 11*m+8 - 2*i, 4*m+5 + i, 20*m+21 + i, 11*m+9 - 2*i⟩

private theorem cover1 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+2) :
    Covers q (-11*m+(-11)) := by
  let V := fun i : ℤ => if i < m then left1 m i else right1 m (i-m)
  apply fillBoundary q (2*m) _ (fixed1 m) V (by omega) (by simpa [fixed1] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed1 m).flatMap (marks (-11*m+(-11))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-11*m+(-11)) (left1 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-11*m+(-11)) (right1 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed1, left1, right1, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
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
    have f6 := hf.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(2*m+1)) (h : x-(2*m+1) < m) := (hr (x-(2*m+1)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 4*m+3 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have v20 (l : 0 ≤ (4*m+2)-x) (h : (4*m+2)-x < m) := (hr ((4*m+2)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 5*m+5 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have v15 (l : 0 ≤ x-(4*m+5)) (h : x-(4*m+5) < m) := (hr (x-(4*m+5)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 6*m+6 ≤ x := by
    have f2 := hf.2.2.1
    have v11 (l : 0 ≤ (6*m+5)-x) (h : (6*m+5)-x < m) := (hl ((6*m+5)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 7*m+6 ≤ x := by
    have v3 (l : 0 ≤ x-(6*m+6)) (h : x-(6*m+6) < m) := (hl (x-(6*m+6)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+7 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(7*m+7))/2) (h : (x-(7*m+7))/2 < m) := (hl ((x-(7*m+7))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(7*m+8))/2) (h : (x-(7*m+8))/2 < m) := (hl ((x-(7*m+8))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+10 ≤ x := by
    have f1 := hf.2.1
    have f3 := hf.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v14 (l : 0 ≤ ((11*m+8)-x)/2) (h : ((11*m+8)-x)/2 < m) := (hr (((11*m+8)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((11*m+9)-x)/2) (h : ((11*m+9)-x)/2 < m) := (hr (((11*m+9)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+11 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (12*m+10)-x) (h : (12*m+10)-x < m) := (hl ((12*m+10)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+12 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v4 (l : 0 ≤ x-(12*m+12)) (h : x-(12*m+12) < m) := (hl (x-(12*m+12)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+14 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(13*m+14))/2) (h : (x-(13*m+14))/2 < m) := (hr ((x-(13*m+14))/2) l h).2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(13*m+15))/2) (h : (x-(13*m+15))/2 < m) := (hr ((x-(13*m+15))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 17*m+17 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v2 (l : 0 ≤ ((17*m+15)-x)/2) (h : ((17*m+15)-x)/2 < m) := (hl (((17*m+15)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((17*m+16)-x)/2) (h : ((17*m+16)-x)/2 < m) := (hl (((17*m+16)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 18*m+18 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (18*m+17)-x) (h : (18*m+17)-x < m) := (hl ((18*m+17)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 19*m+19 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(18*m+19)) (h : x-(18*m+19) < m) := (hl (x-(18*m+19)) l h).2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 20*m+20 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (20*m+19)-x) (h : (20*m+19)-x < m) := (hr ((20*m+19)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 21*m+21 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v16 (l : 0 ≤ x-(20*m+21)) (h : x-(20*m+21) < m) := (hr (x-(20*m+21)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+22 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (22*m+21)-x) (h : (22*m+21)-x < m) := (hr ((22*m+21)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+24 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(22*m+24)) (h : x-(22*m+24) < m) := (hr (x-(22*m+24)) l h).2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+24 ≤ x := by
    have v7 (l : 0 ≤ (24*m+23)-x) (h : (24*m+23)-x < m) := (hl ((24*m+23)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+24 ≤ x := by
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega

private def fixed2 (m : ℤ) : List Row :=
  [⟨2*m, 20*m+20, 9*m+7, 7*m+6, 7*m+5, 21*m+21⟩,
   ⟨15*m+13, 15*m+15, 5*m+4, 9*m+8, 15*m+14, 19*m+19⟩]

private def left2 (m i : ℤ) : Row :=
  ⟨0 + i, 18*m+18 + i, 17*m+15 - 2*i, 6*m+5 + i, 12*m+12 + i, 17*m+14 - 2*i⟩

private def right2 (m i : ℤ) : Row :=
  ⟨2*m+1 + i, 22*m+22 + i, 11*m+9 - 2*i, 4*m+3 + i, 20*m+21 + i, 11*m+8 - 2*i⟩

private theorem cover2 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+2) :
    Covers q (-11*m+(-10)) := by
  let V := fun i : ℤ => if i < m then left2 m i else right2 m (i-m)
  apply fillBoundary q (2*m) _ (fixed2 m) V (by omega) (by simpa [fixed2] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed2 m).flatMap (marks (-11*m+(-10))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-11*m+(-10)) (left2 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-11*m+(-10)) (right2 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed2, left2, right2, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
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
    have f0 := hf.1
    have v12 (l : 0 ≤ x-(2*m+1)) (h : x-(2*m+1) < m) := (hr (x-(2*m+1)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 4*m+3 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v20 (l : 0 ≤ (4*m+2)-x) (h : (4*m+2)-x < m) := (hr ((4*m+2)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 5*m+3 ≤ x := by
    have v15 (l : 0 ≤ x-(4*m+3)) (h : x-(4*m+3) < m) := (hr (x-(4*m+3)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 6*m+5 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (6*m+4)-x) (h : (6*m+4)-x < m) := (hl ((6*m+4)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 7*m+5 ≤ x := by
    have v3 (l : 0 ≤ x-(6*m+5)) (h : x-(6*m+5) < m) := (hl (x-(6*m+5)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+7 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v9 (l : 0 ≤ (x-(7*m+7))/2) (h : (x-(7*m+7))/2 < m) := (hl ((x-(7*m+7))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(7*m+8))/2) (h : (x-(7*m+8))/2 < m) := (hl ((x-(7*m+8))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+10 ≤ x := by
    have f2 := hf.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v17 (l : 0 ≤ ((11*m+8)-x)/2) (h : ((11*m+8)-x)/2 < m) := (hr (((11*m+8)-x)/2) l h).2.2.2.2.2.1
    have v14 (l : 0 ≤ ((11*m+9)-x)/2) (h : ((11*m+9)-x)/2 < m) := (hr (((11*m+9)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+11 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (12*m+10)-x) (h : (12*m+10)-x < m) := (hl ((12*m+10)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+12 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(12*m+12)) (h : x-(12*m+12) < m) := (hl (x-(12*m+12)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+13 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(13*m+13))/2) (h : (x-(13*m+13))/2 < m) := (hr ((x-(13*m+13))/2) l h).2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(13*m+14))/2) (h : (x-(13*m+14))/2 < m) := (hr ((x-(13*m+14))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 17*m+16 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((17*m+14)-x)/2) (h : ((17*m+14)-x)/2 < m) := (hl (((17*m+14)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((17*m+15)-x)/2) (h : ((17*m+15)-x)/2 < m) := (hl (((17*m+15)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 18*m+17 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (18*m+16)-x) (h : (18*m+16)-x < m) := (hl ((18*m+16)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 19*m+18 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(18*m+18)) (h : x-(18*m+18) < m) := (hl (x-(18*m+18)) l h).2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 20*m+20 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (20*m+19)-x) (h : (20*m+19)-x < m) := (hr ((20*m+19)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 21*m+21 ≤ x := by
    have f1 := hf.2.1
    have v16 (l : 0 ≤ x-(20*m+21)) (h : x-(20*m+21) < m) := (hr (x-(20*m+21)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+22 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have v19 (l : 0 ≤ (22*m+21)-x) (h : (22*m+21)-x < m) := (hr ((22*m+21)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+22 ≤ x := by
    have v13 (l : 0 ≤ x-(22*m+22)) (h : x-(22*m+22) < m) := (hr (x-(22*m+22)) l h).2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+24 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (24*m+23)-x) (h : (24*m+23)-x < m) := (hl ((24*m+23)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+24 ≤ x := by
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega

private def fixed3 (m : ℤ) : List Row :=
  [⟨3*m, 11*m+10, 19*m+18, 7*m+5, 22*m+21, 12*m+11⟩,
   ⟨5*m+3, 13*m+12, 5*m+4, 15*m+13, 17*m+16, 17*m+15⟩]

private def left3 (m i : ℤ) : Row :=
  ⟨0 + i, 18*m+18 + i, 17*m+14 - 2*i, 6*m+5 + i, 12*m+12 + i, 17*m+13 - 2*i⟩

private def right3 (m i : ℤ) : Row :=
  ⟨2*m + i, 22*m+22 + i, 11*m+7 - 2*i, 4*m+3 + i, 20*m+20 + i, 11*m+8 - 2*i⟩

private theorem cover3 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+2) :
    Covers q (-11*m+(-9)) := by
  let V := fun i : ℤ => if i < m then left3 m i else right3 m (i-m)
  apply fillBoundary q (2*m) _ (fixed3 m) V (by omega) (by simpa [fixed3] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed3 m).flatMap (marks (-11*m+(-9))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-11*m+(-9)) (left3 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-11*m+(-9)) (right3 m i) := by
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
  have b1 : 2*m ≤ x := by
    have v23 (l : 0 ≤ (2*m-1)-x) (h : (2*m-1)-x < m) := (hr ((2*m-1)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 3*m ≤ x := by
    have v12 (l : 0 ≤ x-(2*m)) (h : x-(2*m) < m) := (hr (x-(2*m)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 4*m+2 ≤ x := by
    have f0 := hf.1
    have f6 := hf.2.2.2.2.2.2.1
    have v20 (l : 0 ≤ (4*m+1)-x) (h : (4*m+1)-x < m) := (hr ((4*m+1)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 5*m+3 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v15 (l : 0 ≤ x-(4*m+3)) (h : x-(4*m+3) < m) := (hr (x-(4*m+3)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 6*m+5 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (6*m+4)-x) (h : (6*m+4)-x < m) := (hl ((6*m+4)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 7*m+5 ≤ x := by
    have v3 (l : 0 ≤ x-(6*m+5)) (h : x-(6*m+5) < m) := (hl (x-(6*m+5)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+8 ≤ x := by
    have f3 := hf.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(7*m+8))/2) (h : (x-(7*m+8))/2 < m) := (hl ((x-(7*m+8))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(7*m+9))/2) (h : (x-(7*m+9))/2 < m) := (hl ((x-(7*m+9))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+9 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v14 (l : 0 ≤ ((11*m+7)-x)/2) (h : ((11*m+7)-x)/2 < m) := (hr (((11*m+7)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((11*m+8)-x)/2) (h : ((11*m+8)-x)/2 < m) := (hr (((11*m+8)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+11 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f1 := hf.2.1
    have v8 (l : 0 ≤ (12*m+10)-x) (h : (12*m+10)-x < m) := (hl ((12*m+10)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+12 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(12*m+12)) (h : x-(12*m+12) < m) := (hl (x-(12*m+12)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+13 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(13*m+13))/2) (h : (x-(13*m+13))/2 < m) := (hr ((x-(13*m+13))/2) l h).2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(13*m+14))/2) (h : (x-(13*m+14))/2 < m) := (hr ((x-(13*m+14))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 17*m+15 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((17*m+13)-x)/2) (h : ((17*m+13)-x)/2 < m) := (hl (((17*m+13)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((17*m+14)-x)/2) (h : ((17*m+14)-x)/2 < m) := (hl (((17*m+14)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 18*m+17 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (18*m+16)-x) (h : (18*m+16)-x < m) := (hl ((18*m+16)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 19*m+18 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(18*m+18)) (h : x-(18*m+18) < m) := (hl (x-(18*m+18)) l h).2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 20*m+20 ≤ x := by
    have f2 := hf.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (20*m+19)-x) (h : (20*m+19)-x < m) := (hr ((20*m+19)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 21*m+20 ≤ x := by
    have v16 (l : 0 ≤ x-(20*m+20)) (h : x-(20*m+20) < m) := (hr (x-(20*m+20)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+21 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (22*m+20)-x) (h : (22*m+20)-x < m) := (hr ((22*m+20)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+22 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have v13 (l : 0 ≤ x-(22*m+22)) (h : x-(22*m+22) < m) := (hr (x-(22*m+22)) l h).2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+24 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (24*m+23)-x) (h : (24*m+23)-x < m) := (hl ((24*m+23)-x) l h).2.2.2.2.2.2.2.1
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
theorem scaled_MidN11Even (k q h : ℕ) (a b : ℤ) (hq : 2 ≤ q)
    (par : q % 2 = 0) (size : k*k = q*(2*h+1)) (lo : (-1 : ℤ) ≤ b) (hi : b ≤ (2 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*((-11*(q:ℤ)+0)/2+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have cases : b = (-1) ∨ b = (0) ∨ b = (1) ∨ b = (2) := by omega
  rcases cases with rfl | rfl | rfl | rfl
  · rw [show (-11*(q:ℤ)+0)/2+(-1) = -11*(((q:ℤ)-2)/2)+(-12) by omega]
    exact cover0 q _ (by omega) (by omega)
  · rw [show (-11*(q:ℤ)+0)/2+(0) = -11*(((q:ℤ)-2)/2)+(-11) by omega]
    exact cover1 q _ (by omega) (by omega)
  · rw [show (-11*(q:ℤ)+0)/2+(1) = -11*(((q:ℤ)-2)/2)+(-10) by omega]
    exact cover2 q _ (by omega) (by omega)
  · rw [show (-11*(q:ℤ)+0)/2+(2) = -11*(((q:ℤ)-2)/2)+(-9) by omega]
    exact cover3 q _ (by omega) (by omega)

end NumberCube.Half
