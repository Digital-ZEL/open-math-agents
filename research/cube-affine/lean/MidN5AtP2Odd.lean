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
  [⟨6*m+6, 3*m, 12*m+19, 5*m+2, 23*m+35, 5*m+4⟩,
   ⟨5*m+3, 8*m+10, 16*m+23, 10*m+11, 7*m+7, 14*m+20⟩,
   ⟨8*m+9, 14*m+21, 12*m+15, 12*m+17, 10*m+12, 18*m+26⟩]

private def left0 (m i : ℤ) : Row :=
  ⟨0 + i, 17*m+26 + i, 12*m+14 - 2*i, 3*m+1 + i, 14*m+22 + i, 12*m+11 - 2*i⟩

private def right0 (m i : ℤ) : Row :=
  ⟨7*m+8 + i, 19*m+29 + i, 3*m-1 - 2*i, 18*m+27 + i, 8*m+11 + i, 3*m-2 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+3) :
    Covers q (-5*m+(-5)) := by
  let V := fun i : ℤ => if i < m then left0 m i else right0 m (i-m)
  apply fillBoundary q (2*m) _ (fixed0 m) V (by omega) (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (-5*m+(-5))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-5*m+(-5)) (left0 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-5*m+(-5)) (right0 m i) := by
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
  have b1 : 3*m ≤ x := by
    have v17 (l : 0 ≤ ((3*m-2)-x)/2) (h : ((3*m-2)-x)/2 < m) := (hr (((3*m-2)-x)/2) l h).2.2.2.2.2.1
    have v14 (l : 0 ≤ ((3*m-1)-x)/2) (h : ((3*m-1)-x)/2 < m) := (hr (((3*m-1)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+1 ≤ x := by
    have f1 := hf.2.1
    have v3 (l : 0 ≤ x-(3*m+1)) (h : x-(3*m+1) < m) := (hl (x-(3*m+1)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 5*m+2 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have v23 (l : 0 ≤ (5*m+1)-x) (h : (5*m+1)-x < m) := (hr ((5*m+1)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 6*m+5 ≤ x := by
    have f3 := hf.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have v22 (l : 0 ≤ (6*m+4)-x) (h : (6*m+4)-x < m) := (hr ((6*m+4)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 7*m+7 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have v11 (l : 0 ≤ (7*m+6)-x) (h : (7*m+6)-x < m) := (hl ((7*m+6)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 8*m+8 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(7*m+8)) (h : x-(7*m+8) < m) := (hr (x-(7*m+8)) l h).1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+11 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v16 (l : 0 ≤ x-(8*m+11)) (h : x-(8*m+11) < m) := (hr (x-(8*m+11)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 10*m+11 ≤ x := by
    have v8 (l : 0 ≤ (10*m+10)-x) (h : (10*m+10)-x < m) := (hl ((10*m+10)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+15 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((12*m+11)-x)/2) (h : ((12*m+11)-x)/2 < m) := (hl (((12*m+11)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((12*m+14)-x)/2) (h : ((12*m+14)-x)/2 < m) := (hl (((12*m+14)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 14*m+20 ≤ x := by
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(12*m+18))/2) (h : (x-(12*m+18))/2 < m) := (hl ((x-(12*m+18))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(12*m+21))/2) (h : (x-(12*m+21))/2 < m) := (hl ((x-(12*m+21))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+22 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(14*m+22)) (h : x-(14*m+22) < m) := (hl (x-(14*m+22)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 16*m+22 ≤ x := by
    have v20 (l : 0 ≤ (16*m+21)-x) (h : (16*m+21)-x < m) := (hr ((16*m+21)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 17*m+24 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (17*m+23)-x) (h : (17*m+23)-x < m) := (hr ((17*m+23)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 18*m+26 ≤ x := by
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(17*m+26)) (h : x-(17*m+26) < m) := (hl (x-(17*m+26)) l h).2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 19*m+27 ≤ x := by
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v15 (l : 0 ≤ x-(18*m+27)) (h : x-(18*m+27) < m) := (hr (x-(18*m+27)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+29 ≤ x := by
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(19*m+29)) (h : x-(19*m+29) < m) := (hr (x-(19*m+29)) l h).2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 21*m+29 ≤ x := by
    have v10 (l : 0 ≤ (21*m+28)-x) (h : (21*m+28)-x < m) := (hl ((21*m+28)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+32 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(21*m+32))/2) (h : (x-(21*m+32))/2 < m) := (hr ((x-(21*m+32))/2) l h).2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(21*m+33))/2) (h : (x-(21*m+33))/2 < m) := (hr ((x-(21*m+33))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+36 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v7 (l : 0 ≤ (24*m+35)-x) (h : (24*m+35)-x < m) := (hl ((24*m+35)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+36 ≤ x := by
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_MidN5AtP2Odd (k q h : ℕ) (a b : ℤ) (hq : 3 ≤ q)
    (par : q % 2 = 1) (size : k*k = q*(2*h+1)) (lo : (2 : ℤ) ≤ b) (hi : b ≤ (2 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*((-5*(q:ℤ)+1)/2+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have e : b = (2) := by omega
  subst b
  · rw [show (-5*(q:ℤ)+1)/2+(2) = -5*(((q:ℤ)-3)/2)+(-5) by omega]
    exact cover0 q _ (by omega) (by omega)

end NumberCube.Half
