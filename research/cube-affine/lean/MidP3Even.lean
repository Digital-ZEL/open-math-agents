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
  [⟨0, 17*m+17, 4*m+5, 6*m+7, 1, 21*m+20⟩,
   ⟨3*m+3, 3*m+4, 11*m+11, 2, 13*m+12, 4*m+6⟩]

private def left0 (m i : ℤ) : Row :=
  ⟨2*m+3 + i, 13*m+14 + i, 6*m+5 - 2*i, 6*m+8 + i, 9*m+10 + i, 6*m+6 - 2*i⟩

private def right0 (m i : ℤ) : Row :=
  ⟨3*m+5 + i, 16*m+16 + i, 2*m+2 - 2*i, 8*m+8 + i, 11*m+12 + i, 2*m+1 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+2) :
    Covers q (3*m+(1)) := by
  let V := fun i : ℤ => if i < m then left0 m i else right0 m (i-m)
  apply fillBoundary q (2*m) _ (fixed0 m) V (by omega) (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (3*m+(1))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(1)) (left0 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(1)) (right0 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed0, left0, right0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : 2*m+3 ≤ x := by
    have f0 := hf.1
    have f4 := hf.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v17 (l : 0 ≤ ((2*m+1)-x)/2) (h : ((2*m+1)-x)/2 < m) := (hr (((2*m+1)-x)/2) l h).2.2.2.2.2.1
    have v14 (l : 0 ≤ ((2*m+2)-x)/2) (h : ((2*m+2)-x)/2 < m) := (hr (((2*m+2)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 3*m+3 ≤ x := by
    have v0 (l : 0 ≤ x-(2*m+3)) (h : x-(2*m+3) < m) := (hl (x-(2*m+3)) l h).1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+5 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(3*m+5)) (h : x-(3*m+5) < m) := (hr (x-(3*m+5)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 6*m+7 ≤ x := by
    have f2 := hf.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v2 (l : 0 ≤ ((6*m+5)-x)/2) (h : ((6*m+5)-x)/2 < m) := (hl (((6*m+5)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((6*m+6)-x)/2) (h : ((6*m+6)-x)/2 < m) := (hl (((6*m+6)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 7*m+8 ≤ x := by
    have f3 := hf.2.2.2.1
    have v3 (l : 0 ≤ x-(6*m+8)) (h : x-(6*m+8) < m) := (hl (x-(6*m+8)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 8*m+8 ≤ x := by
    have v23 (l : 0 ≤ (8*m+7)-x) (h : (8*m+7)-x < m) := (hr ((8*m+7)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 9*m+8 ≤ x := by
    have v15 (l : 0 ≤ x-(8*m+8)) (h : x-(8*m+8) < m) := (hr (x-(8*m+8)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 10*m+10 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(9*m+10)) (h : x-(9*m+10) < m) := (hl (x-(9*m+10)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+11 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v11 (l : 0 ≤ (11*m+10)-x) (h : (11*m+10)-x < m) := (hl ((11*m+10)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+12 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v16 (l : 0 ≤ x-(11*m+12)) (h : x-(11*m+12) < m) := (hr (x-(11*m+12)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+12 ≤ x := by
    have v20 (l : 0 ≤ (13*m+11)-x) (h : (13*m+11)-x < m) := (hr ((13*m+11)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 14*m+14 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(13*m+14)) (h : x-(13*m+14) < m) := (hl (x-(13*m+14)) l h).2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 15*m+15 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (15*m+14)-x) (h : (15*m+14)-x < m) := (hl ((15*m+14)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 16*m+15 ≤ x := by
    have v22 (l : 0 ≤ (16*m+14)-x) (h : (16*m+14)-x < m) := (hr ((16*m+14)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 17*m+16 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(16*m+16)) (h : x-(16*m+16) < m) := (hr (x-(16*m+16)) l h).2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 18*m+18 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have v10 (l : 0 ≤ (18*m+17)-x) (h : (18*m+17)-x < m) := (hl ((18*m+17)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+18 ≤ x := by
    have v6 (l : 0 ≤ (x-(18*m+18))/2) (h : (x-(18*m+18))/2 < m) := (hl ((x-(18*m+18))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(18*m+19))/2) (h : (x-(18*m+19))/2 < m) := (hl ((x-(18*m+19))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 21*m+20 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (21*m+19)-x) (h : (21*m+19)-x < m) := (hr ((21*m+19)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 22*m+21 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have v7 (l : 0 ≤ (22*m+20)-x) (h : (22*m+20)-x < m) := (hl ((22*m+20)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+21 ≤ x := by
    have v21 (l : 0 ≤ (x-(22*m+21))/2) (h : (x-(22*m+21))/2 < m) := (hr ((x-(22*m+21))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(22*m+22))/2) (h : (x-(22*m+22))/2 < m) := (hr ((x-(22*m+22))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+24 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega

private def fixed1 (m : ℤ) : List Row :=
  [⟨17*m+14, 2, 10*m+9, 11*m+11, 3*m+3, 4*m+5⟩,
   ⟨2*m+1, 3*m+4, 18*m+17, 0, 6*m+6, 12*m+12⟩]

private def left1 (m i : ℤ) : Row :=
  ⟨2*m+3 + i, 13*m+14 + i, 6*m+4 - 2*i, 6*m+7 + i, 9*m+9 + i, 6*m+5 - 2*i⟩

private def right1 (m i : ℤ) : Row :=
  ⟨3*m+5 + i, 16*m+14 + i, 2*m+2 - 2*i, 8*m+8 + i, 11*m+12 + i, 2*m-1 - 2*i⟩

private theorem cover1 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+2) :
    Covers q (3*m+(2)) := by
  let V := fun i : ℤ => if i < m then left1 m i else right1 m (i-m)
  apply fillBoundary q (2*m) _ (fixed1 m) V (by omega) (by simpa [fixed1] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed1 m).flatMap (marks (3*m+(2))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(2)) (left1 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(2)) (right1 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed1, left1, right1, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : 2*m+3 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v17 (l : 0 ≤ ((2*m-1)-x)/2) (h : ((2*m-1)-x)/2 < m) := (hr (((2*m-1)-x)/2) l h).2.2.2.2.2.1
    have v14 (l : 0 ≤ ((2*m+2)-x)/2) (h : ((2*m+2)-x)/2 < m) := (hr (((2*m+2)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 3*m+3 ≤ x := by
    have v0 (l : 0 ≤ x-(2*m+3)) (h : x-(2*m+3) < m) := (hl (x-(2*m+3)) l h).1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+5 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(3*m+5)) (h : x-(3*m+5) < m) := (hr (x-(3*m+5)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 6*m+6 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have v2 (l : 0 ≤ ((6*m+4)-x)/2) (h : ((6*m+4)-x)/2 < m) := (hl (((6*m+4)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((6*m+5)-x)/2) (h : ((6*m+5)-x)/2 < m) := (hl (((6*m+5)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 7*m+7 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(6*m+7)) (h : x-(6*m+7) < m) := (hl (x-(6*m+7)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 8*m+7 ≤ x := by
    have v23 (l : 0 ≤ (8*m+6)-x) (h : (8*m+6)-x < m) := (hr ((8*m+6)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 9*m+8 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v15 (l : 0 ≤ x-(8*m+8)) (h : x-(8*m+8) < m) := (hr (x-(8*m+8)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 10*m+9 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(9*m+9)) (h : x-(9*m+9) < m) := (hl (x-(9*m+9)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+11 ≤ x := by
    have f2 := hf.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (11*m+10)-x) (h : (11*m+10)-x < m) := (hl ((11*m+10)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+12 ≤ x := by
    have f3 := hf.2.2.2.1
    have v16 (l : 0 ≤ x-(11*m+12)) (h : x-(11*m+12) < m) := (hr (x-(11*m+12)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+13 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v20 (l : 0 ≤ (13*m+12)-x) (h : (13*m+12)-x < m) := (hr ((13*m+12)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 14*m+14 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(13*m+14)) (h : x-(13*m+14) < m) := (hl (x-(13*m+14)) l h).2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 15*m+14 ≤ x := by
    have v8 (l : 0 ≤ (15*m+13)-x) (h : (15*m+13)-x < m) := (hl ((15*m+13)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 16*m+14 ≤ x := by
    have v22 (l : 0 ≤ (16*m+13)-x) (h : (16*m+13)-x < m) := (hr ((16*m+13)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 17*m+14 ≤ x := by
    have v13 (l : 0 ≤ x-(16*m+14)) (h : x-(16*m+14) < m) := (hr (x-(16*m+14)) l h).2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 18*m+17 ≤ x := by
    have f0 := hf.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (18*m+16)-x) (h : (18*m+16)-x < m) := (hl ((18*m+16)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+18 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(18*m+18))/2) (h : (x-(18*m+18))/2 < m) := (hl ((x-(18*m+18))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(18*m+19))/2) (h : (x-(18*m+19))/2 < m) := (hl ((x-(18*m+19))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 21*m+19 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (21*m+18)-x) (h : (21*m+18)-x < m) := (hr ((21*m+18)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 22*m+21 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (22*m+20)-x) (h : (22*m+20)-x < m) := (hl ((22*m+20)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+21 ≤ x := by
    have v18 (l : 0 ≤ (x-(22*m+21))/2) (h : (x-(22*m+21))/2 < m) := (hr ((x-(22*m+21))/2) l h).2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(22*m+22))/2) (h : (x-(22*m+22))/2 < m) := (hr ((x-(22*m+22))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+24 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega

private def fixed2 (m : ℤ) : List Row :=
  [⟨3*m+2, 0, 11*m+9, 8*m+7, 11*m+10, 4*m+3⟩,
   ⟨15*m+14, 6*m+4, 13*m+11, 2*m+1, 15*m+13, 6*m+6⟩]

private def left2 (m i : ℤ) : Row :=
  ⟨2*m+2 + i, 13*m+12 + i, 6*m+2 - 2*i, 6*m+7 + i, 9*m+8 + i, 6*m+3 - 2*i⟩

private def right2 (m i : ℤ) : Row :=
  ⟨3*m+3 + i, 16*m+15 + i, 2*m-1 - 2*i, 8*m+8 + i, 11*m+11 + i, 2*m - 2*i⟩

private theorem cover2 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+2) :
    Covers q (3*m+(3)) := by
  let V := fun i : ℤ => if i < m then left2 m i else right2 m (i-m)
  apply fillBoundary q (2*m) _ (fixed2 m) V (by omega) (by simpa [fixed2] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed2 m).flatMap (marks (3*m+(3))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(3)) (left2 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(3)) (right2 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed2, left2, right2, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : 2*m+1 ≤ x := by
    have f1 := hf.2.1
    have v14 (l : 0 ≤ ((2*m-1)-x)/2) (h : ((2*m-1)-x)/2 < m) := (hr (((2*m-1)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((2*m)-x)/2) (h : ((2*m)-x)/2 < m) := (hr (((2*m)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 3*m+2 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(2*m+2)) (h : x-(2*m+2) < m) := (hl (x-(2*m+2)) l h).1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+3 ≤ x := by
    have f0 := hf.1
    have v12 (l : 0 ≤ x-(3*m+3)) (h : x-(3*m+3) < m) := (hr (x-(3*m+3)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 6*m+4 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have v2 (l : 0 ≤ ((6*m+2)-x)/2) (h : ((6*m+2)-x)/2 < m) := (hl (((6*m+2)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((6*m+3)-x)/2) (h : ((6*m+3)-x)/2 < m) := (hl (((6*m+3)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 7*m+7 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(6*m+7)) (h : x-(6*m+7) < m) := (hl (x-(6*m+7)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 8*m+7 ≤ x := by
    have v23 (l : 0 ≤ (8*m+6)-x) (h : (8*m+6)-x < m) := (hr ((8*m+6)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 9*m+8 ≤ x := by
    have f3 := hf.2.2.2.1
    have v15 (l : 0 ≤ x-(8*m+8)) (h : x-(8*m+8) < m) := (hr (x-(8*m+8)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 10*m+8 ≤ x := by
    have v4 (l : 0 ≤ x-(9*m+8)) (h : x-(9*m+8) < m) := (hl (x-(9*m+8)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+9 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (11*m+8)-x) (h : (11*m+8)-x < m) := (hl ((11*m+8)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+11 ≤ x := by
    have f2 := hf.2.2.1
    have f4 := hf.2.2.2.2.1
    have v16 (l : 0 ≤ x-(11*m+11)) (h : x-(11*m+11) < m) := (hr (x-(11*m+11)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+11 ≤ x := by
    have v20 (l : 0 ≤ (13*m+10)-x) (h : (13*m+10)-x < m) := (hr ((13*m+10)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 14*m+12 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(13*m+12)) (h : x-(13*m+12) < m) := (hl (x-(13*m+12)) l h).2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 15*m+13 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (15*m+12)-x) (h : (15*m+12)-x < m) := (hl ((15*m+12)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 16*m+15 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (16*m+14)-x) (h : (16*m+14)-x < m) := (hr ((16*m+14)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 17*m+15 ≤ x := by
    have v13 (l : 0 ≤ x-(16*m+15)) (h : x-(16*m+15) < m) := (hr (x-(16*m+15)) l h).2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 18*m+15 ≤ x := by
    have v10 (l : 0 ≤ (18*m+14)-x) (h : (18*m+14)-x < m) := (hl ((18*m+14)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+17 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(18*m+17))/2) (h : (x-(18*m+17))/2 < m) := (hl ((x-(18*m+17))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(18*m+18))/2) (h : (x-(18*m+18))/2 < m) := (hl ((x-(18*m+18))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 21*m+18 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (21*m+17)-x) (h : (21*m+17)-x < m) := (hr ((21*m+17)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 22*m+18 ≤ x := by
    have v7 (l : 0 ≤ (22*m+17)-x) (h : (22*m+17)-x < m) := (hl ((22*m+17)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+21 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(22*m+21))/2) (h : (x-(22*m+21))/2 < m) := (hr ((x-(22*m+21))/2) l h).2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(22*m+22))/2) (h : (x-(22*m+22))/2 < m) := (hr ((x-(22*m+22))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+24 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega

private def fixed3 (m : ℤ) : List Row :=
  [⟨4*m+5, 3*m+1, 14*m+14, 4*m+4, 8*m+8, 10*m+9⟩,
   ⟨0, 4*m+3, 13*m+13, 6*m+6, 3*m+2, 11*m+11⟩]

private def left3 (m i : ℤ) : Row :=
  ⟨2*m+1 + i, 13*m+14 + i, 6*m+4 - 2*i, 6*m+7 + i, 9*m+9 + i, 6*m+5 - 2*i⟩

private def right3 (m i : ℤ) : Row :=
  ⟨3*m+3 + i, 16*m+17 + i, 2*m-1 - 2*i, 8*m+9 + i, 11*m+12 + i, 2*m - 2*i⟩

private theorem cover3 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+2) :
    Covers q (3*m+(4)) := by
  let V := fun i : ℤ => if i < m then left3 m i else right3 m (i-m)
  apply fillBoundary q (2*m) _ (fixed3 m) V (by omega) (by simpa [fixed3] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed3 m).flatMap (marks (3*m+(4))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(4)) (left3 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(4)) (right3 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed3, left3, right3, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : 2*m+1 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v14 (l : 0 ≤ ((2*m-1)-x)/2) (h : ((2*m-1)-x)/2 < m) := (hr (((2*m-1)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((2*m)-x)/2) (h : ((2*m)-x)/2 < m) := (hr (((2*m)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 3*m+1 ≤ x := by
    have v0 (l : 0 ≤ x-(2*m+1)) (h : x-(2*m+1) < m) := (hl (x-(2*m+1)) l h).1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+3 ≤ x := by
    have f1 := hf.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(3*m+3)) (h : x-(3*m+3) < m) := (hr (x-(3*m+3)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 6*m+6 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f0 := hf.1
    have v2 (l : 0 ≤ ((6*m+4)-x)/2) (h : ((6*m+4)-x)/2 < m) := (hl (((6*m+4)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((6*m+5)-x)/2) (h : ((6*m+5)-x)/2 < m) := (hl (((6*m+5)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 7*m+7 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(6*m+7)) (h : x-(6*m+7) < m) := (hl (x-(6*m+7)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 8*m+8 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v23 (l : 0 ≤ (8*m+7)-x) (h : (8*m+7)-x < m) := (hr ((8*m+7)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 9*m+9 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have v15 (l : 0 ≤ x-(8*m+9)) (h : x-(8*m+9) < m) := (hr (x-(8*m+9)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 10*m+9 ≤ x := by
    have v4 (l : 0 ≤ x-(9*m+9)) (h : x-(9*m+9) < m) := (hl (x-(9*m+9)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+11 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (11*m+10)-x) (h : (11*m+10)-x < m) := (hl ((11*m+10)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+12 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v16 (l : 0 ≤ x-(11*m+12)) (h : x-(11*m+12) < m) := (hr (x-(11*m+12)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+13 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v20 (l : 0 ≤ (13*m+12)-x) (h : (13*m+12)-x < m) := (hr ((13*m+12)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 14*m+14 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(13*m+14)) (h : x-(13*m+14) < m) := (hl (x-(13*m+14)) l h).2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 15*m+16 ≤ x := by
    have f2 := hf.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v8 (l : 0 ≤ (15*m+15)-x) (h : (15*m+15)-x < m) := (hl ((15*m+15)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 16*m+17 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (16*m+16)-x) (h : (16*m+16)-x < m) := (hr ((16*m+16)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 17*m+17 ≤ x := by
    have v13 (l : 0 ≤ x-(16*m+17)) (h : x-(16*m+17) < m) := (hr (x-(16*m+17)) l h).2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 18*m+19 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (18*m+18)-x) (h : (18*m+18)-x < m) := (hl ((18*m+18)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+19 ≤ x := by
    have v6 (l : 0 ≤ (x-(18*m+19))/2) (h : (x-(18*m+19))/2 < m) := (hl ((x-(18*m+19))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(18*m+20))/2) (h : (x-(18*m+20))/2 < m) := (hl ((x-(18*m+20))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 21*m+21 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (21*m+20)-x) (h : (21*m+20)-x < m) := (hr ((21*m+20)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 22*m+23 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (22*m+22)-x) (h : (22*m+22)-x < m) := (hl ((22*m+22)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+24 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(22*m+24))/2) (h : (x-(22*m+24))/2 < m) := (hr ((x-(22*m+24))/2) l h).2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(22*m+25))/2) (h : (x-(22*m+25))/2 < m) := (hr ((x-(22*m+25))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+24 ≤ x := by
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega

private def fixed4 (m : ℤ) : List Row :=
  [⟨7*m+6, 4*m+2, 7*m+5, 11*m+10, 3*m+1, 12*m+11⟩,
   ⟨2*m, 4*m+3, 8*m+7, 11*m+9, 6*m+4, 15*m+14⟩]

private def left4 (m i : ℤ) : Row :=
  ⟨2*m+1 + i, 13*m+12 + i, 6*m+3 - 2*i, 6*m+5 + i, 9*m+9 + i, 6*m+2 - 2*i⟩

private def right4 (m i : ℤ) : Row :=
  ⟨3*m+2 + i, 16*m+16 + i, 2*m-2 - 2*i, 8*m+8 + i, 11*m+11 + i, 2*m-1 - 2*i⟩

private theorem cover4 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+2) :
    Covers q (3*m+(5)) := by
  let V := fun i : ℤ => if i < m then left4 m i else right4 m (i-m)
  apply fillBoundary q (2*m) _ (fixed4 m) V (by omega) (by simpa [fixed4] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed4 m).flatMap (marks (3*m+(5))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(5)) (left4 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(5)) (right4 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed4, left4, right4, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : 2*m ≤ x := by
    have v14 (l : 0 ≤ ((2*m-2)-x)/2) (h : ((2*m-2)-x)/2 < m) := (hr (((2*m-2)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((2*m-1)-x)/2) (h : ((2*m-1)-x)/2 < m) := (hr (((2*m-1)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 3*m+1 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(2*m+1)) (h : x-(2*m+1) < m) := (hl (x-(2*m+1)) l h).1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+2 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have v12 (l : 0 ≤ x-(3*m+2)) (h : x-(3*m+2) < m) := (hr (x-(3*m+2)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 6*m+4 ≤ x := by
    have f1 := hf.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((6*m+2)-x)/2) (h : ((6*m+2)-x)/2 < m) := (hl (((6*m+2)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((6*m+3)-x)/2) (h : ((6*m+3)-x)/2 < m) := (hl (((6*m+3)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 7*m+5 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(6*m+5)) (h : x-(6*m+5) < m) := (hl (x-(6*m+5)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 8*m+7 ≤ x := by
    have f2 := hf.2.2.1
    have f0 := hf.1
    have v23 (l : 0 ≤ (8*m+6)-x) (h : (8*m+6)-x < m) := (hr ((8*m+6)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 9*m+8 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v15 (l : 0 ≤ x-(8*m+8)) (h : x-(8*m+8) < m) := (hr (x-(8*m+8)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 10*m+9 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(9*m+9)) (h : x-(9*m+9) < m) := (hl (x-(9*m+9)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+9 ≤ x := by
    have v11 (l : 0 ≤ (11*m+8)-x) (h : (11*m+8)-x < m) := (hl ((11*m+8)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+11 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v16 (l : 0 ≤ x-(11*m+11)) (h : x-(11*m+11) < m) := (hr (x-(11*m+11)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+12 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have v20 (l : 0 ≤ (13*m+11)-x) (h : (13*m+11)-x < m) := (hr ((13*m+11)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 14*m+12 ≤ x := by
    have v1 (l : 0 ≤ x-(13*m+12)) (h : x-(13*m+12) < m) := (hl (x-(13*m+12)) l h).2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 15*m+14 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (15*m+13)-x) (h : (15*m+13)-x < m) := (hl ((15*m+13)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 16*m+16 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (16*m+15)-x) (h : (16*m+15)-x < m) := (hr ((16*m+15)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 17*m+16 ≤ x := by
    have v13 (l : 0 ≤ x-(16*m+16)) (h : x-(16*m+16) < m) := (hr (x-(16*m+16)) l h).2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 18*m+17 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (18*m+16)-x) (h : (18*m+16)-x < m) := (hl ((18*m+16)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+18 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(18*m+18))/2) (h : (x-(18*m+18))/2 < m) := (hl ((x-(18*m+18))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(18*m+19))/2) (h : (x-(18*m+19))/2 < m) := (hl ((x-(18*m+19))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 21*m+20 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v19 (l : 0 ≤ (21*m+19)-x) (h : (21*m+19)-x < m) := (hr ((21*m+19)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 22*m+21 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (22*m+20)-x) (h : (22*m+20)-x < m) := (hl ((22*m+20)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+23 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(22*m+23))/2) (h : (x-(22*m+23))/2 < m) := (hr ((x-(22*m+23))/2) l h).2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(22*m+24))/2) (h : (x-(22*m+24))/2 < m) := (hr ((x-(22*m+24))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+24 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_MidP3Even (k q h : ℕ) (a b : ℤ) (hq : 2 ≤ q)
    (par : q % 2 = 0) (size : k*k = q*(2*h+1)) (lo : (-2 : ℤ) ≤ b) (hi : b ≤ (2 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*((3*(q:ℤ)+0)/2+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have cases : b = (-2) ∨ b = (-1) ∨ b = (0) ∨ b = (1) ∨ b = (2) := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl
  · rw [show (3*(q:ℤ)+0)/2+(-2) = 3*(((q:ℤ)-2)/2)+(1) by omega]
    exact cover0 q _ (by omega) (by omega)
  · rw [show (3*(q:ℤ)+0)/2+(-1) = 3*(((q:ℤ)-2)/2)+(2) by omega]
    exact cover1 q _ (by omega) (by omega)
  · rw [show (3*(q:ℤ)+0)/2+(0) = 3*(((q:ℤ)-2)/2)+(3) by omega]
    exact cover2 q _ (by omega) (by omega)
  · rw [show (3*(q:ℤ)+0)/2+(1) = 3*(((q:ℤ)-2)/2)+(4) by omega]
    exact cover3 q _ (by omega) (by omega)
  · rw [show (3*(q:ℤ)+0)/2+(2) = 3*(((q:ℤ)-2)/2)+(5) by omega]
    exact cover4 q _ (by omega) (by omega)

end NumberCube.Half
