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
  [⟨9*m+21, 6*m+12, 11*m+23, 6*m+18, 17*m+37, 6*m+13⟩,
   ⟨21*m+47, 2*m+5, 6*m+19, 2*m+1, 8, 2*m+7⟩,
   ⟨2, 4*m+10, 13*m+27, 9*m+20, 9*m+22, 6*m+16⟩,
   ⟨17*m+34, 6*m+14, 17*m+35, 4, 17*m+36, 6*m+17⟩]

private def left0 (m i : ℤ) : Row :=
  ⟨3*m+9 + i, 21*m+48 + i, 2*m-1 - 2*i, 6*m+20 + i, 18*m+38 + i, 2*m+8 - 2*i⟩

private def right0 (m i : ℤ) : Row :=
  ⟨4*m+11 + i, 11*m+24 + i, 11*m+22 - 2*i, 8*m+20 + i, 7*m+20 + i, 11*m+21 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+4) :
    Covers q (-2*m+(-9)) := by
  let V := fun i : ℤ => if i < m then left0 m i else right0 m (i-m)
  apply fillBoundary q (2*m) _ (fixed0 m) V (by omega) (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (-2*m+(-9))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-9)) (left0 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (-2*m+(-9)) (right0 m i) := by
    intro h
    have ge : ¬ m+i < m := by omega
    exact bad (.inr ⟨m+i,⟨by omega,by omega⟩,by simpa only [V,if_neg ge,show m+i-m=i by omega] using h⟩)
  clear bad V
  simp only [fixed0, left0, right0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hl hr
  have b0 : 2*m+9 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f39 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v2 (l : 0 ≤ ((2*m-1)-x)/2) (h : ((2*m-1)-x)/2 < m) := (hl (((2*m-1)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((2*m+8)-x)/2) (h : ((2*m+8)-x)/2 < m) := (hl (((2*m+8)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear hx
  have b1 : 3*m+9 ≤ x := by
    have v11 (l : 0 ≤ (3*m+8)-x) (h : (3*m+8)-x < m) := (hl ((3*m+8)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b0
  have b2 : 4*m+9 ≤ x := by
    have v0 (l : 0 ≤ x-(3*m+9)) (h : x-(3*m+9) < m) := (hl (x-(3*m+9)) l h).1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 5*m+11 ≤ x := by
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v12 (l : 0 ≤ x-(4*m+11)) (h : x-(4*m+11) < m) := (hr (x-(4*m+11)) l h).1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 6*m+11 ≤ x := by
    have v8 (l : 0 ≤ (6*m+10)-x) (h : (6*m+10)-x < m) := (hl ((6*m+10)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 7*m+20 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f5 := hf.2.2.2.2.2.1
    have f37 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f41 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(6*m+20)) (h : x-(6*m+20) < m) := (hl (x-(6*m+20)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 8*m+20 ≤ x := by
    have v16 (l : 0 ≤ x-(7*m+20)) (h : x-(7*m+20) < m) := (hr (x-(7*m+20)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 9*m+20 ≤ x := by
    have v15 (l : 0 ≤ x-(8*m+20)) (h : x-(8*m+20) < m) := (hr (x-(8*m+20)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+23 ≤ x := by
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v17 (l : 0 ≤ ((11*m+21)-x)/2) (h : ((11*m+21)-x)/2 < m) := (hr (((11*m+21)-x)/2) l h).2.2.2.2.2.1
    have v14 (l : 0 ≤ ((11*m+22)-x)/2) (h : ((11*m+22)-x)/2 < m) := (hr (((11*m+22)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+24 ≤ x := by
    have f2 := hf.2.2.1
    have v13 (l : 0 ≤ x-(11*m+24)) (h : x-(11*m+24) < m) := (hr (x-(11*m+24)) l h).2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+24 ≤ x := by
    have v23 (l : 0 ≤ (13*m+23)-x) (h : (13*m+23)-x < m) := (hr ((13*m+23)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 15*m+30 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(13*m+26))/2) (h : (x-(13*m+26))/2 < m) := (hr ((x-(13*m+26))/2) l h).2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(13*m+31))/2) (h : (x-(13*m+31))/2 < m) := (hr ((x-(13*m+31))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 16*m+33 ≤ x := by
    have f44 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f45 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have v22 (l : 0 ≤ (16*m+32)-x) (h : (16*m+32)-x < m) := (hr ((16*m+32)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 17*m+34 ≤ x := by
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v20 (l : 0 ≤ (17*m+33)-x) (h : (17*m+33)-x < m) := (hr ((17*m+33)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 18*m+38 ≤ x := by
    have f36 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f38 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f40 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v10 (l : 0 ≤ (18*m+37)-x) (h : (18*m+37)-x < m) := (hl ((18*m+37)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 19*m+38 ≤ x := by
    have v4 (l : 0 ≤ x-(18*m+38)) (h : x-(18*m+38) < m) := (hl (x-(18*m+38)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+38 ≤ x := by
    have v19 (l : 0 ≤ (20*m+37)-x) (h : (20*m+37)-x < m) := (hr ((20*m+37)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 21*m+39 ≤ x := by
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (21*m+38)-x) (h : (21*m+38)-x < m) := (hl ((21*m+38)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 22*m+48 ≤ x := by
    have f42 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f43 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f47 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f46 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(21*m+48)) (h : x-(21*m+48) < m) := (hl (x-(21*m+48)) l h).2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+48 ≤ x := by
    have v6 (l : 0 ≤ (x-(22*m+48))/2) (h : (x-(22*m+48))/2 < m) := (hl ((x-(22*m+48))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(22*m+49))/2) (h : (x-(22*m+49))/2 < m) := (hl ((x-(22*m+49))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+48 ≤ x := by
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_DualN1AtN5Even (k q h : ℕ) (a b : ℤ) (hq : 4 ≤ q)
    (par : q % 2 = 0) (size : k*k = q*(2*h+1)) (lo : (-5 : ℤ) ≤ b) (hi : b ≤ (-5 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*(-1*(q:ℤ)+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have e : b = (-5) := by omega
  subst b
  · rw [show -1*(q:ℤ)+(-5) = -2*(((q:ℤ)-4)/2)+(-9) by omega]
    exact cover0 q _ (by omega) (by omega)

end NumberCube.Half
