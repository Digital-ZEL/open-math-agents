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
  [⟨2*m+3, 6*m+10, 3*m+5, 18*m+26, 3*m+6, 16*m+24⟩,
   ⟨6*m+9, 4*m+7, 9*m+14, 8*m+12, 6*m+11, 4*m+8⟩,
   ⟨8*m+13, 1, 18*m+27, 2, 0, 13*m+20⟩]

private def left0 (m i : ℤ) : Row :=
  ⟨2*m+4 + i, 13*m+22 + i, 6*m+7 - 2*i, 6*m+12 + i, 9*m+15 + i, 6*m+8 - 2*i⟩

private def right0 (m i : ℤ) : Row :=
  ⟨3*m+7 + i, 16*m+25 + i, 2*m+1 - 2*i, 8*m+14 + i, 11*m+17 + i, 2*m+2 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+3) :
    Covers q (3*m+(2)) := by
  let V := fun i : ℤ => if i < m then left0 m i else right0 m (i-m)
  apply fillBoundary q (2*m) _ (fixed0 m) V (by omega) (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (3*m+(2))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(2)) (left0 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+(2)) (right0 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed0, left0, right0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : 2*m+3 ≤ x := by
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v14 (l : 0 ≤ ((2*m+1)-x)/2) (h : ((2*m+1)-x)/2 < m) := (hr (((2*m+1)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((2*m+2)-x)/2) (h : ((2*m+2)-x)/2 < m) := (hr (((2*m+2)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 3*m+4 ≤ x := by
    have f0 := hf.1
    have v0 (l : 0 ≤ x-(2*m+4)) (h : x-(2*m+4) < m) := (hl (x-(2*m+4)) l h).1
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+7 ≤ x := by
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f4 := hf.2.2.2.2.1
    have v12 (l : 0 ≤ x-(3*m+7)) (h : x-(3*m+7) < m) := (hr (x-(3*m+7)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 6*m+9 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v2 (l : 0 ≤ ((6*m+7)-x)/2) (h : ((6*m+7)-x)/2 < m) := (hl (((6*m+7)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((6*m+8)-x)/2) (h : ((6*m+8)-x)/2 < m) := (hl (((6*m+8)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 7*m+12 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(6*m+12)) (h : x-(6*m+12) < m) := (hl (x-(6*m+12)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 8*m+12 ≤ x := by
    have v23 (l : 0 ≤ (8*m+11)-x) (h : (8*m+11)-x < m) := (hr ((8*m+11)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 9*m+14 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v15 (l : 0 ≤ x-(8*m+14)) (h : x-(8*m+14) < m) := (hr (x-(8*m+14)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 10*m+15 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(9*m+15)) (h : x-(9*m+15) < m) := (hl (x-(9*m+15)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+15 ≤ x := by
    have v11 (l : 0 ≤ (11*m+14)-x) (h : (11*m+14)-x < m) := (hl ((11*m+14)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+17 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v16 (l : 0 ≤ x-(11*m+17)) (h : x-(11*m+17) < m) := (hr (x-(11*m+17)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+18 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have v20 (l : 0 ≤ (13*m+17)-x) (h : (13*m+17)-x < m) := (hr ((13*m+17)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 14*m+22 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(13*m+22)) (h : x-(13*m+22) < m) := (hl (x-(13*m+22)) l h).2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 15*m+22 ≤ x := by
    have v8 (l : 0 ≤ (15*m+21)-x) (h : (15*m+21)-x < m) := (hl ((15*m+21)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 16*m+22 ≤ x := by
    have v22 (l : 0 ≤ (16*m+21)-x) (h : (16*m+21)-x < m) := (hr ((16*m+21)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 17*m+25 ≤ x := by
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(16*m+25)) (h : x-(16*m+25) < m) := (hr (x-(16*m+25)) l h).2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 18*m+26 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (18*m+25)-x) (h : (18*m+25)-x < m) := (hl ((18*m+25)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+28 ≤ x := by
    have f3 := hf.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(18*m+28))/2) (h : (x-(18*m+28))/2 < m) := (hl ((x-(18*m+28))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(18*m+29))/2) (h : (x-(18*m+29))/2 < m) := (hl ((x-(18*m+29))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 21*m+29 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (21*m+28)-x) (h : (21*m+28)-x < m) := (hr ((21*m+28)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 22*m+32 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (22*m+31)-x) (h : (22*m+31)-x < m) := (hl ((22*m+31)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+33 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(22*m+33))/2) (h : (x-(22*m+33))/2 < m) := (hr ((x-(22*m+33))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(22*m+34))/2) (h : (x-(22*m+34))/2 < m) := (hr ((x-(22*m+34))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+36 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_MidP3AtN3Odd (k q h : ℕ) (a b : ℤ) (hq : 3 ≤ q)
    (par : q % 2 = 1) (size : k*k = q*(2*h+1)) (lo : (-3 : ℤ) ≤ b) (hi : b ≤ (-3 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*((3*(q:ℤ)+1)/2+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have e : b = (-3) := by omega
  subst b
  · rw [show (3*(q:ℤ)+1)/2+(-3) = 3*(((q:ℤ)-3)/2)+(2) by omega]
    exact cover0 q _ (by omega) (by omega)

end NumberCube.Half
