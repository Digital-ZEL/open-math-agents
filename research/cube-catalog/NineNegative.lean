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
  [⟨2*m, 5*m+18, 2*m+2, 15*m+41, 4*m+11, 15*m+42⟩,
   ⟨1, 12*m+31, 7*m+20, 14*m+34, 2*m+7, 17*m+43⟩,
   ⟨11*m+29, 6*m+19, 11*m+30, 10*m+25, 2*m+8, 10*m+27⟩,
   ⟨3, 2*m+10, 5*m+13, 12*m+32, 5*m+14, 12*m+33⟩,
   ⟨2*m+4, 5, 2*m+9, 10*m+28, 2*m+6, 5*m+15⟩]

private def left0 (m i : ℤ) : Row :=
  ⟨4*m+12 + i, 15*m+43 + i, 2*m-2 - 2*i, 5*m+19 + i, 14*m+35 + i, 2*m+5 - 2*i⟩

private def right0 (m i : ℤ) : Row :=
  ⟨6*m+20 + i, 11*m+31 + i, 4*m+9 - 2*i, 7*m+21 + i, 10*m+29 + i, 4*m+10 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+5) :
    Covers q (3*m+(3)) := by
  let V := fun i : ℤ => if i < m then left0 m i else right0 m (i-m)
  apply fillBoundary q (2*m) _ (fixed0 m) V (by omega) (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (3*m+(3))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(3)) (left0 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(3)) (right0 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed0, left0, right0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : 2*m+6 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f36 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f49 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have f2 := hf.2.2.1
    have f48 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v2 (l : 0 ≤ ((2*m-2)-x)/2) (h : ((2*m-2)-x)/2 < m) := (hl (((2*m-2)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((2*m+5)-x)/2) (h : ((2*m+5)-x)/2 < m) := (hl (((2*m+5)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 4*m+11 ≤ x := by
    have f52 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f50 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f37 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v14 (l : 0 ≤ ((4*m+9)-x)/2) (h : ((4*m+9)-x)/2 < m) := (hr (((4*m+9)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((4*m+10)-x)/2) (h : ((4*m+10)-x)/2 < m) := (hr (((4*m+10)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 5*m+12 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have v0 (l : 0 ≤ x-(4*m+12)) (h : x-(4*m+12) < m) := (hl (x-(4*m+12)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 6*m+19 ≤ x := by
    have f54 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f38 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f40 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f53 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f42 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f55 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have v3 (l : 0 ≤ x-(5*m+19)) (h : x-(5*m+19) < m) := (hl (x-(5*m+19)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 7*m+20 ≤ x := by
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(6*m+20)) (h : x-(6*m+20) < m) := (hr (x-(6*m+20)) l h).1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 8*m+21 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v15 (l : 0 ≤ x-(7*m+21)) (h : x-(7*m+21) < m) := (hr (x-(7*m+21)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 9*m+21 ≤ x := by
    have v11 (l : 0 ≤ (9*m+20)-x) (h : (9*m+20)-x < m) := (hl ((9*m+20)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 10*m+21 ≤ x := by
    have v8 (l : 0 ≤ (10*m+20)-x) (h : (10*m+20)-x < m) := (hl ((10*m+20)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+29 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f59 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f7 := hf.2.2.2.2.2.2.2.1
    have f58 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f43 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f51 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v16 (l : 0 ≤ x-(10*m+29)) (h : x-(10*m+29) < m) := (hr (x-(10*m+29)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+31 ≤ x := by
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(11*m+31)) (h : x-(11*m+31) < m) := (hr (x-(11*m+31)) l h).2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+34 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f39 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f41 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v23 (l : 0 ≤ (13*m+33)-x) (h : (13*m+33)-x < m) := (hr ((13*m+33)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 14*m+34 ≤ x := by
    have v20 (l : 0 ≤ (14*m+33)-x) (h : (14*m+33)-x < m) := (hr ((14*m+33)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 15*m+35 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(14*m+35)) (h : x-(14*m+35) < m) := (hl (x-(14*m+35)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 16*m+43 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f57 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f47 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f56 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(15*m+43)) (h : x-(15*m+43) < m) := (hl (x-(15*m+43)) l h).2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 17*m+43 ≤ x := by
    have v22 (l : 0 ≤ (17*m+42)-x) (h : (17*m+42)-x < m) := (hr ((17*m+42)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 18*m+44 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (18*m+43)-x) (h : (18*m+43)-x < m) := (hr ((18*m+43)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 19*m+44 ≤ x := by
    have v10 (l : 0 ≤ (19*m+43)-x) (h : (19*m+43)-x < m) := (hl ((19*m+43)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 20*m+45 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (20*m+44)-x) (h : (20*m+44)-x < m) := (hl ((20*m+44)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 22*m+53 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f44 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f45 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f46 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(20*m+53))/2) (h : (x-(20*m+53))/2 < m) := (hr ((x-(20*m+53))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(20*m+54))/2) (h : (x-(20*m+54))/2 < m) := (hr ((x-(20*m+54))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+57 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(22*m+57))/2) (h : (x-(22*m+57))/2 < m) := (hl ((x-(22*m+57))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(22*m+58))/2) (h : (x-(22*m+58))/2 < m) := (hl ((x-(22*m+58))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+60 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_NineNegative (k q h : ℕ) (a b : ℤ) (hq : 5 ≤ q)
    (par : q % 2 = 1) (size : k*k = q*(2*h+1)) (lo : (-5 : ℤ) ≤ b) (hi : b ≤ (-5 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*((3*(q:ℤ)+1)/2+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have e : b = (-5) := by omega
  subst b
  · rw [show (3*(q:ℤ)+1)/2+(-5) = 3*(((q:ℤ)-5)/2)+(3) by omega]
    exact cover0 q _ (by omega) (by omega)

end NumberCube.Half
