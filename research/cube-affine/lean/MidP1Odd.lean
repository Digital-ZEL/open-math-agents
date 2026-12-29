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
  [⟨2*m+1, 2*m, 15*m+7, 8*m+3, 10*m+5, 9*m+4⟩]

private def left0 (m i : ℤ) : Row :=
  ⟨0 + i, 15*m+8 + i, 8*m+1 - 2*i, 10*m+6 + i, 9*m+5 + i, 4*m - 2*i⟩

private def right0 (m i : ℤ) : Row :=
  ⟨m + i, 14*m+7 + i, 8*m+2 - 2*i, 11*m+6 + i, 8*m+4 + i, 4*m+1 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+1) :
    Covers q (1*m+(1)) := by
  let V := fun i : ℤ => if i < m then left0 m i else right0 m (i-m)
  apply fillBoundary q (2*m) _ (fixed0 m) V (by omega) (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (1*m+(1))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (1*m+(1)) (left0 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (1*m+(1)) (right0 m i) := by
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
  have b2 : 4*m+2 ≤ x := by
    have f1 := hf.2.1
    have f0 := hf.1
    have v5 (l : 0 ≤ ((4*m)-x)/2) (h : ((4*m)-x)/2 < m) := (hl (((4*m)-x)/2) l h).2.2.2.2.2.1
    have v17 (l : 0 ≤ ((4*m+1)-x)/2) (h : ((4*m+1)-x)/2 < m) := (hr (((4*m+1)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 5*m+2 ≤ x := by
    have v11 (l : 0 ≤ (5*m+1)-x) (h : (5*m+1)-x < m) := (hl ((5*m+1)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 6*m+3 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have v23 (l : 0 ≤ (6*m+2)-x) (h : (6*m+2)-x < m) := (hr ((6*m+2)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 8*m+3 ≤ x := by
    have v2 (l : 0 ≤ ((8*m+1)-x)/2) (h : ((8*m+1)-x)/2 < m) := (hl (((8*m+1)-x)/2) l h).2.2.1
    have v14 (l : 0 ≤ ((8*m+2)-x)/2) (h : ((8*m+2)-x)/2 < m) := (hr (((8*m+2)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 9*m+4 ≤ x := by
    have f3 := hf.2.2.2.1
    have v16 (l : 0 ≤ x-(8*m+4)) (h : x-(8*m+4) < m) := (hr (x-(8*m+4)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 10*m+5 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(9*m+5)) (h : x-(9*m+5) < m) := (hl (x-(9*m+5)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+6 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have v3 (l : 0 ≤ x-(10*m+6)) (h : x-(10*m+6) < m) := (hl (x-(10*m+6)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+6 ≤ x := by
    have v15 (l : 0 ≤ x-(11*m+6)) (h : x-(11*m+6) < m) := (hr (x-(11*m+6)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+7 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2
    have v22 (l : 0 ≤ (13*m+6)-x) (h : (13*m+6)-x < m) := (hr ((13*m+6)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 14*m+7 ≤ x := by
    have v10 (l : 0 ≤ (14*m+6)-x) (h : (14*m+6)-x < m) := (hl ((14*m+6)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 15*m+7 ≤ x := by
    have v13 (l : 0 ≤ x-(14*m+7)) (h : x-(14*m+7) < m) := (hr (x-(14*m+7)) l h).2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 16*m+8 ≤ x := by
    have f2 := hf.2.2.1
    have v1 (l : 0 ≤ x-(15*m+8)) (h : x-(15*m+8) < m) := (hl (x-(15*m+8)) l h).2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 18*m+8 ≤ x := by
    have v18 (l : 0 ≤ (x-(16*m+8))/2) (h : (x-(16*m+8))/2 < m) := (hr ((x-(16*m+8))/2) l h).2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(16*m+9))/2) (h : (x-(16*m+9))/2 < m) := (hl ((x-(16*m+9))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 19*m+9 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (19*m+8)-x) (h : (19*m+8)-x < m) := (hl ((19*m+8)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 20*m+10 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v20 (l : 0 ≤ (20*m+9)-x) (h : (20*m+9)-x < m) := (hr ((20*m+9)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+11 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v21 (l : 0 ≤ (x-(20*m+11))/2) (h : (x-(20*m+11))/2 < m) := (hr ((x-(20*m+11))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(20*m+12))/2) (h : (x-(20*m+12))/2 < m) := (hl ((x-(20*m+12))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+11 ≤ x := by
    have v19 (l : 0 ≤ (23*m+10)-x) (h : (23*m+10)-x < m) := (hr ((23*m+10)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+11 ≤ x := by
    have v7 (l : 0 ≤ (24*m+10)-x) (h : (24*m+10)-x < m) := (hl ((24*m+10)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+12 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega

private def fixed1 (m : ℤ) : List Row :=
  [⟨3*m, 6*m+1, 15*m+6, 7*m+2, 10*m+4, 13*m+5⟩]

private def left1 (m i : ℤ) : Row :=
  ⟨0 + i, 17*m+8 + i, 6*m - 2*i, 14*m+6 + i, 3*m+1 + i, 6*m-1 - 2*i⟩

private def right1 (m i : ℤ) : Row :=
  ⟨m + i, 13*m+6 + i, 9*m+1 - 2*i, 12*m+5 + i, 2*m + i, 9*m+2 - 2*i⟩

private theorem cover1 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = 2*m+1) :
    Covers q (1*m+(2)) := by
  let V := fun i : ℤ => if i < m then left1 m i else right1 m (i-m)
  apply fillBoundary q (2*m) _ (fixed1 m) V (by omega) (by simpa [fixed1] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed1 m).flatMap (marks (1*m+(2))) := fun h => bad (.inl h)
  have hl (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (1*m+(2)) (left1 m i) := by
    intro h
    exact bad (.inr ⟨i,⟨a,by omega⟩,by simpa only [V,if_pos b] using h⟩)
  have hr (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (1*m+(2)) (right1 m i) := by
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
    have v16 (l : 0 ≤ x-(2*m)) (h : x-(2*m) < m) := (hr (x-(2*m)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b1
  have b3 : 4*m+1 ≤ x := by
    have f0 := hf.1
    have v4 (l : 0 ≤ x-(3*m+1)) (h : x-(3*m+1) < m) := (hl (x-(3*m+1)) l h).2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b2
  have b4 : 6*m+1 ≤ x := by
    have v5 (l : 0 ≤ ((6*m-1)-x)/2) (h : ((6*m-1)-x)/2 < m) := (hl (((6*m-1)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((6*m)-x)/2) (h : ((6*m)-x)/2 < m) := (hl (((6*m)-x)/2) l h).2.2.1
    clear hf hl hr hy
    omega
  clear b3
  have b5 : 7*m+2 ≤ x := by
    have f1 := hf.2.1
    have v11 (l : 0 ≤ (7*m+1)-x) (h : (7*m+1)-x < m) := (hl ((7*m+1)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b4
  have b6 : 9*m+3 ≤ x := by
    have f3 := hf.2.2.2.1
    have v14 (l : 0 ≤ ((9*m+1)-x)/2) (h : ((9*m+1)-x)/2 < m) := (hr (((9*m+1)-x)/2) l h).2.2.1
    have v17 (l : 0 ≤ ((9*m+2)-x)/2) (h : ((9*m+2)-x)/2 < m) := (hr (((9*m+2)-x)/2) l h).2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b5
  have b7 : 10*m+3 ≤ x := by
    have v10 (l : 0 ≤ (10*m+2)-x) (h : (10*m+2)-x < m) := (hl ((10*m+2)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b6
  have b8 : 11*m+5 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v23 (l : 0 ≤ (11*m+4)-x) (h : (11*m+4)-x < m) := (hr ((11*m+4)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hl hr hy
    omega
  clear b7
  have b9 : 12*m+5 ≤ x := by
    have v22 (l : 0 ≤ (12*m+4)-x) (h : (12*m+4)-x < m) := (hr ((12*m+4)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b8
  have b10 : 13*m+5 ≤ x := by
    have v15 (l : 0 ≤ x-(12*m+5)) (h : x-(12*m+5) < m) := (hr (x-(12*m+5)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b9
  have b11 : 14*m+6 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have v13 (l : 0 ≤ x-(13*m+6)) (h : x-(13*m+6) < m) := (hr (x-(13*m+6)) l h).2.1
    clear hf hl hr hy
    omega
  clear b10
  have b12 : 15*m+6 ≤ x := by
    have v3 (l : 0 ≤ x-(14*m+6)) (h : x-(14*m+6) < m) := (hl (x-(14*m+6)) l h).2.2.2.1
    clear hf hl hr hy
    omega
  clear b11
  have b13 : 17*m+7 ≤ x := by
    have f2 := hf.2.2.1
    have v21 (l : 0 ≤ (x-(15*m+7))/2) (h : (x-(15*m+7))/2 < m) := (hr ((x-(15*m+7))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v18 (l : 0 ≤ (x-(15*m+8))/2) (h : (x-(15*m+8))/2 < m) := (hr ((x-(15*m+8))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b12
  have b14 : 18*m+8 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2
    have v1 (l : 0 ≤ x-(17*m+8)) (h : x-(17*m+8) < m) := (hl (x-(17*m+8)) l h).2.1
    clear hf hl hr hy
    omega
  clear b13
  have b15 : 20*m+9 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(18*m+9))/2) (h : (x-(18*m+9))/2 < m) := (hl ((x-(18*m+9))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(18*m+10))/2) (h : (x-(18*m+10))/2 < m) := (hl ((x-(18*m+10))/2) l h).2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b14
  have b16 : 21*m+9 ≤ x := by
    have v8 (l : 0 ≤ (21*m+8)-x) (h : (21*m+8)-x < m) := (hl ((21*m+8)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b15
  have b17 : 22*m+9 ≤ x := by
    have v20 (l : 0 ≤ (22*m+8)-x) (h : (22*m+8)-x < m) := (hr ((22*m+8)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b16
  have b18 : 23*m+10 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have v19 (l : 0 ≤ (23*m+9)-x) (h : (23*m+9)-x < m) := (hr ((23*m+9)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b17
  have b19 : 24*m+11 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (24*m+10)-x) (h : (24*m+10)-x < m) := (hl ((24*m+10)-x) l h).2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b18
  have b20 : 24*m+12 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    clear hf hl hr hy
    omega
  clear b19
  clear hf hl hr
  omega


/-- The formula applies after odd multiplication, including multiplier one. -/
theorem scaled_MidP1Odd (k q h : ℕ) (a b : ℤ) (hq : 1 ≤ q)
    (par : q % 2 = 1) (size : k*k = q*(2*h+1)) (lo : (0 : ℤ) ≤ b) (hi : b ≤ (1 : ℤ))
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*((1*(q:ℤ)+1)/2+b)-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded, start]
  apply assemble
  rw [size]
  apply multiply
  have cases : b = (0) ∨ b = (1) := by omega
  rcases cases with rfl | rfl
  · rw [show (1*(q:ℤ)+1)/2+(0) = 1*(((q:ℤ)-1)/2)+(1) by omega]
    exact cover0 q _ (by omega) (by omega)
  · rw [show (1*(q:ℤ)+1)/2+(1) = 1*(((q:ℤ)-1)/2)+(2) by omega]
    exact cover1 q _ (by omega) (by omega)

end NumberCube.Half
