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
  [⟨2*m+1, 6*m+15, 5*m+12, 13*m+26, 5*m+11, 13*m+29⟩,
   ⟨2*m+8, 2*m+7, 7*m+16, 13*m+25, 2*m+6, 15*m+28⟩,
   ⟨4, 2*m+5, 6*m+14, 2*m+3, 15*m+30, 3*m+9⟩,
   ⟨0, 8*m+18, 2, 17*m+33, 3*m+10, 15*m+32⟩]

private def left0 (m i : ℤ) : Row :=
  ⟨2*m+9 + i, 7*m+18 + i, 11*m+18 - 2*i, 4*m+11 + i, 5*m+13 + i, 11*m+19 - 2*i⟩

private def right0 (m i : ℤ) : Row :=
  ⟨3*m+11 + i, 15*m+33 + i, 2*m-1 - 2*i, 6*m+16 + i, 12*m+25 + i, 2*m+4 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+4) :
    Covers q (4*m+(4)) := by
  let V := fun i : ℤ => if i < m then left0 m i else right0 m (i-m)
  apply fillBoundary q (2*m) _ (fixed0 m) V (by omega) (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (4*m+(4))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (4*m+(4)) (left0 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (4*m+(4)) (right0 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed0, left0, right0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : 2*m+5 ≤ x := by
    have f36 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f38 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v14 (l : 0 ≤ ((2*m-1)-x)/2) (h : ((2*m-1)-x)/2 < m) := (hr (((2*m-1)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((2*m+4)-x)/2) (h : ((2*m+4)-x)/2 < m) := (hr (((2*m+4)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 3*m+9 ≤ x := by
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(2*m+9)) (h : x-(2*m+9) < m) := (hl (x-(2*m+9)) l h).1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+11 ≤ x := by
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f40 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(3*m+11)) (h : x-(3*m+11) < m) := (hr (x-(3*m+11)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 5*m+11 ≤ x := by
    have v3 (l : 0 ≤ x-(4*m+11)) (h : x-(4*m+11) < m) := (hl (x-(4*m+11)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 6*m+13 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have f2 := hf.2.2.1
    have v4 (l : 0 ≤ x-(5*m+13)) (h : x-(5*m+13) < m) := (hl (x-(5*m+13)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 7*m+16 ≤ x := by
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have v15 (l : 0 ≤ x-(6*m+16)) (h : x-(6*m+16) < m) := (hr (x-(6*m+16)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 8*m+18 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(7*m+18)) (h : x-(7*m+18) < m) := (hl (x-(7*m+18)) l h).2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+20 ≤ x := by
    have f37 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v23 (l : 0 ≤ (9*m+19)-x) (h : (9*m+19)-x < m) := (hr ((9*m+19)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+20 ≤ x := by
    have v2 (l : 0 ≤ ((11*m+18)-x)/2) (h : ((11*m+18)-x)/2 < m) := (hl (((11*m+18)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((11*m+19)-x)/2) (h : ((11*m+19)-x)/2 < m) := (hl (((11*m+19)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+20 ≤ x := by
    have v20 (l : 0 ≤ (12*m+19)-x) (h : (12*m+19)-x < m) := (hr ((12*m+19)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+25 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f42 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f43 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v16 (l : 0 ≤ x-(12*m+25)) (h : x-(12*m+25) < m) := (hr (x-(12*m+25)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+30 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(13*m+28))/2) (h : (x-(13*m+28))/2 < m) := (hl ((x-(13*m+28))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(13*m+31))/2) (h : (x-(13*m+31))/2 < m) := (hl ((x-(13*m+31))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 16*m+33 ≤ x := by
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f41 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(15*m+33)) (h : x-(15*m+33) < m) := (hr (x-(15*m+33)) l h).2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 17*m+33 ≤ x := by
    have v11 (l : 0 ≤ (17*m+32)-x) (h : (17*m+32)-x < m) := (hl ((17*m+32)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 18*m+34 ≤ x := by
    have f39 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (18*m+33)-x) (h : (18*m+33)-x < m) := (hr ((18*m+33)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 19*m+34 ≤ x := by
    have v8 (l : 0 ≤ (19*m+33)-x) (h : (19*m+33)-x < m) := (hl ((19*m+33)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+37 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f47 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v10 (l : 0 ≤ (20*m+36)-x) (h : (20*m+36)-x < m) := (hl ((20*m+36)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 21*m+37 ≤ x := by
    have v19 (l : 0 ≤ (21*m+36)-x) (h : (21*m+36)-x < m) := (hr ((21*m+36)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 22*m+41 ≤ x := by
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f44 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (22*m+40)-x) (h : (22*m+40)-x < m) := (hl ((22*m+40)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+47 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f46 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(22*m+45))/2) (h : (x-(22*m+45))/2 < m) := (hr ((x-(22*m+45))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(22*m+48))/2) (h : (x-(22*m+48))/2 < m) := (hr ((x-(22*m+48))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+48 ≤ x := by
    have f45 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_DualP2AtN4Even (k q h : ℕ) (a b : ℤ) (hq : 4 ≤ q)
    (par : q % 2 = 0) (size : k*k = q*(2*h+1)) (lo : (-4 : ℤ) ≤ b) (hi : b ≤ (-4 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*(2*(q:ℤ)+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have e : b = (-4) := by omega
  subst b
  · rw [show 2*(q:ℤ)+(-4) = 4*(((q:ℤ)-4)/2)+(4) by omega]
    exact cover0 q _ (by omega) (by omega)

end NumberCube.Half
