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
  [⟨11*m+16, 3*m+4, 16*m+29, 3*m+3, 9*m+14, 6*m+10⟩,
   ⟨13*m+25, 3*m, 6*m+11, 5*m+5, 13*m+23, 5*m+6⟩,
   ⟨9*m+17, 11*m+18, 3*m+1, 8*m+12, 9*m+15, 11*m+19⟩,
   ⟨5*m+7, 3*m+2, 12*m+21, 6*m+9, 8*m+13, 6*m+8⟩]

private def left0 (m i : ℤ) : Row :=
  ⟨0 + i, 5*m+8 + i, 15*m+25 - 2*i, 2*m + i, 3*m+5 + i, 15*m+22 - 2*i⟩

private def right0 (m i : ℤ) : Row :=
  ⟨m + i, 11*m+20 + i, 8*m+11 - 2*i, 4*m+5 + i, 8*m+14 + i, 8*m+10 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+4) :
    Covers q (4*m+(11)) := by
  let V := fun i : ℤ => if i < m then left0 m i else right0 m (i-m)
  apply fillBoundary q (2*m) _ (fixed0 m) V (by omega) (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (4*m+(11))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (4*m+(11)) (left0 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (4*m+(11)) (right0 m i) := by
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
    have v12 (l : 0 ≤ x-(m)) (h : x-(m) < m) := (hr (x-(m)) l h).1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 3*m ≤ x := by
    have v3 (l : 0 ≤ x-(2*m)) (h : x-(2*m) < m) := (hl (x-(2*m)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 4*m+5 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f37 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f1 := hf.2.1
    have v4 (l : 0 ≤ x-(3*m+5)) (h : x-(3*m+5) < m) := (hl (x-(3*m+5)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 5*m+5 ≤ x := by
    have v15 (l : 0 ≤ x-(4*m+5)) (h : x-(4*m+5) < m) := (hr (x-(4*m+5)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 6*m+8 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f36 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(5*m+8)) (h : x-(5*m+8) < m) := (hl (x-(5*m+8)) l h).2.1
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 8*m+12 ≤ x := by
    have f41 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f39 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v17 (l : 0 ≤ ((8*m+10)-x)/2) (h : ((8*m+10)-x)/2 < m) := (hr (((8*m+10)-x)/2) l h).2.2.2.2.2.1
    have v14 (l : 0 ≤ ((8*m+11)-x)/2) (h : ((8*m+11)-x)/2 < m) := (hr (((8*m+11)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+14 ≤ x := by
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f40 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v16 (l : 0 ≤ x-(8*m+14)) (h : x-(8*m+14) < m) := (hr (x-(8*m+14)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+18 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have v9 (l : 0 ≤ (x-(9*m+16))/2) (h : (x-(9*m+16))/2 < m) := (hl ((x-(9*m+16))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(9*m+19))/2) (h : (x-(9*m+19))/2 < m) := (hl ((x-(9*m+19))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+20 ≤ x := by
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(11*m+20)) (h : x-(11*m+20) < m) := (hr (x-(11*m+20)) l h).2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+22 ≤ x := by
    have f42 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f38 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v23 (l : 0 ≤ (13*m+21)-x) (h : (13*m+21)-x < m) := (hr ((13*m+21)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+26 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((15*m+22)-x)/2) (h : ((15*m+22)-x)/2 < m) := (hl (((15*m+22)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((15*m+25)-x)/2) (h : ((15*m+25)-x)/2 < m) := (hl (((15*m+25)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 16*m+28 ≤ x := by
    have f47 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v20 (l : 0 ≤ (16*m+27)-x) (h : (16*m+27)-x < m) := (hr ((16*m+27)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 18*m+30 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have v21 (l : 0 ≤ (x-(16*m+30))/2) (h : (x-(16*m+30))/2 < m) := (hr ((x-(16*m+30))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(16*m+31))/2) (h : (x-(16*m+31))/2 < m) := (hr ((x-(16*m+31))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 19*m+34 ≤ x := by
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have f46 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f45 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (19*m+33)-x) (h : (19*m+33)-x < m) := (hl ((19*m+33)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 20*m+36 ≤ x := by
    have f43 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (20*m+35)-x) (h : (20*m+35)-x < m) := (hr ((20*m+35)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 21*m+37 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (21*m+36)-x) (h : (21*m+36)-x < m) := (hl ((21*m+36)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+39 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (22*m+38)-x) (h : (22*m+38)-x < m) := (hl ((22*m+38)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+43 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f44 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (23*m+42)-x) (h : (23*m+42)-x < m) := (hr ((23*m+42)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+45 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (24*m+44)-x) (h : (24*m+44)-x < m) := (hl ((24*m+44)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+48 ≤ x := by
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega

private def fixed1 (m : ℤ) : List Row :=
  [⟨3*m, 8*m+12, 3*m+1, 15*m+26, 5*m+6, 13*m+23⟩,
   ⟨6*m+10, 6*m+8, 3*m+2, 9*m+13, 5*m+4, 12*m+20⟩,
   ⟨9*m+17, 11*m+16, 9*m+15, 11*m+19, 3*m+3, 11*m+18⟩,
   ⟨9*m+14, 5*m+5, 12*m+21, 6*m+7, 6*m+9, 8*m+11⟩]

private def left1 (m i : ℤ) : Row :=
  ⟨0 + i, 5*m+7 + i, 15*m+23 - 2*i, 2*m + i, 3*m+4 + i, 15*m+22 - 2*i⟩

private def right1 (m i : ℤ) : Row :=
  ⟨m + i, 11*m+20 + i, 8*m+10 - 2*i, 4*m+4 + i, 8*m+13 + i, 8*m+9 - 2*i⟩

private theorem cover1 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+4) :
    Covers q (4*m+(12)) := by
  let V := fun i : ℤ => if i < m then left1 m i else right1 m (i-m)
  apply fillBoundary q (2*m) _ (fixed1 m) V (by omega) (by simpa [fixed1] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed1 m).flatMap (marks (4*m+(12))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (4*m+(12)) (left1 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (4*m+(12)) (right1 m i) := by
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
    have v12 (l : 0 ≤ x-(m)) (h : x-(m) < m) := (hr (x-(m)) l h).1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 3*m ≤ x := by
    have v3 (l : 0 ≤ x-(2*m)) (h : x-(2*m) < m) := (hl (x-(2*m)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 4*m+4 ≤ x := by
    have f0 := hf.1
    have f2 := hf.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(3*m+4)) (h : x-(3*m+4) < m) := (hl (x-(3*m+4)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 5*m+4 ≤ x := by
    have v15 (l : 0 ≤ x-(4*m+4)) (h : x-(4*m+4) < m) := (hr (x-(4*m+4)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 6*m+7 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f37 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v1 (l : 0 ≤ x-(5*m+7)) (h : x-(5*m+7) < m) := (hl (x-(5*m+7)) l h).2.1
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 8*m+11 ≤ x := by
    have f39 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f40 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v17 (l : 0 ≤ ((8*m+9)-x)/2) (h : ((8*m+9)-x)/2 < m) := (hr (((8*m+9)-x)/2) l h).2.2.2.2.2.1
    have v14 (l : 0 ≤ ((8*m+10)-x)/2) (h : ((8*m+10)-x)/2 < m) := (hr (((8*m+10)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+13 ≤ x := by
    have f41 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have v16 (l : 0 ≤ x-(8*m+13)) (h : x-(8*m+13) < m) := (hr (x-(8*m+13)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+18 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f36 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(9*m+16))/2) (h : (x-(9*m+16))/2 < m) := (hl ((x-(9*m+16))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(9*m+19))/2) (h : (x-(9*m+19))/2 < m) := (hl ((x-(9*m+19))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+20 ≤ x := by
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(11*m+20)) (h : x-(11*m+20) < m) := (hr (x-(11*m+20)) l h).2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+22 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f38 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v23 (l : 0 ≤ (13*m+21)-x) (h : (13*m+21)-x < m) := (hr ((13*m+21)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+24 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((15*m+22)-x)/2) (h : ((15*m+22)-x)/2 < m) := (hl (((15*m+22)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((15*m+23)-x)/2) (h : ((15*m+23)-x)/2 < m) := (hl (((15*m+23)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 16*m+27 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v20 (l : 0 ≤ (16*m+26)-x) (h : (16*m+26)-x < m) := (hr ((16*m+26)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 18*m+31 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f45 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(16*m+29))/2) (h : (x-(16*m+29))/2 < m) := (hr ((x-(16*m+29))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(16*m+32))/2) (h : (x-(16*m+32))/2 < m) := (hr ((x-(16*m+32))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 19*m+35 ≤ x := by
    have f42 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f46 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (19*m+34)-x) (h : (19*m+34)-x < m) := (hl ((19*m+34)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 20*m+35 ≤ x := by
    have v22 (l : 0 ≤ (20*m+34)-x) (h : (20*m+34)-x < m) := (hr ((20*m+34)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 21*m+36 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (21*m+35)-x) (h : (21*m+35)-x < m) := (hl ((21*m+35)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+39 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f47 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f43 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (22*m+38)-x) (h : (22*m+38)-x < m) := (hl ((22*m+38)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+43 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f44 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (23*m+42)-x) (h : (23*m+42)-x < m) := (hr ((23*m+42)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+43 ≤ x := by
    have v7 (l : 0 ≤ (24*m+42)-x) (h : (24*m+42)-x < m) := (hl ((24*m+42)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+48 ≤ x := by
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_DualP2AtP3Even (k q h : ℕ) (a b : ℤ) (hq : 4 ≤ q)
    (par : q % 2 = 0) (size : k*k = q*(2*h+1)) (lo : (3 : ℤ) ≤ b) (hi : b ≤ (4 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*(2*(q:ℤ)+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have cases : b = (3) ∨ b = (4) := by omega
  rcases cases with rfl | rfl
  · rw [show 2*(q:ℤ)+(3) = 4*(((q:ℤ)-4)/2)+(11) by omega]
    exact cover0 q _ (by omega) (by omega)
  · rw [show 2*(q:ℤ)+(4) = 4*(((q:ℤ)-4)/2)+(12) by omega]
    exact cover1 q _ (by omega) (by omega)

end NumberCube.Half
