import UniformStarts

namespace NumberCube.Half

structure Row where
  a : ℤ
  b : ℤ
  c : ℤ
  d : ℤ
  e : ℤ
  f : ℤ

/-- Offsets from T for the six singletons and the six adjacent pairs. -/
def marks (T : ℤ) (v : Row) : List ℤ :=
  [v.a,v.b,v.c,v.d,v.e,v.f,T+v.a+v.b,T+v.b+v.c,T+v.c+v.d,
   T+v.d+v.e,T+v.e+v.f,T+v.f+v.a]

def Covers (q : ℕ) (T : ℤ) : Prop :=
  ∃ R : Fin q → Row, ∀ x : ℤ, 0 ≤ x → x < 12*(q:ℤ) → ∃ j, x ∈ marks T (R j)

private theorem fill (q : ℕ) (m T : ℤ) (F : List Row) (V : ℤ → Row)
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

set_option maxHeartbeats 5000000

private def fixed0 (m : ℤ) : List Row :=
  [⟨2*m+13, m+1, 6*m+22, m+2, 2*m+11, 5*m+17⟩,
   ⟨4*m+10, m+6, 4*m+16, m+5, 4*m+12, 5*m+21⟩,
   ⟨4*m+14, m+4, 4*m+15, 5*m+19, 2*m+7, 5*m+18⟩,
   ⟨7*m+27, 0, 5*m+20, 2*m+9, m+3, 2*m+8⟩]

private def moving0 (m i : ℤ) : Row :=
  ⟨1 + i, 5*m+22 + i, 4*m+8 - 2*i, m+7 + i, 4*m+17 + i, 4*m+13 - 2*i⟩

private theorem cover0 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+4) :
    Covers q (3*m+12) := by
  apply fill q m _ (fixed0 m) (moving0 m) hm (by simpa [fixed0] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed0 m).flatMap (marks (3*m+12)) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+12) (moving0 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed0, moving0, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+1 ≤ x := by
    have f37 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(1)) (h : x-(1) < m) := (hv (x-(1)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+7 ≤ x := by
    have f1 := hf.2.1
    have f3 := hf.2.2.2.1
    have f40 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(m+7)) (h : x-(m+7) < m) := (hv (x-(m+7)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+14 ≤ x := by
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f41 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f39 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have f0 := hf.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v2 (l : 0 ≤ ((4*m+8)-x)/2) (h : ((4*m+8)-x)/2 < m) := (hv (((4*m+8)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((4*m+13)-x)/2) (h : ((4*m+13)-x)/2 < m) := (hv (((4*m+13)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+17 ≤ x := by
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(4*m+17)) (h : x-(4*m+17) < m) := (hv (x-(4*m+17)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+22 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f38 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(5*m+22)) (h : x-(5*m+22) < m) := (hv (x-(5*m+22)) l h).2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+27 ≤ x := by
    have f2 := hf.2.2.1
    have f46 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f45 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (7*m+26)-x) (h : (7*m+26)-x < m) := (hv ((7*m+26)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+28 ≤ x := by
    have f36 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (8*m+27)-x) (h : (8*m+27)-x < m) := (hv ((8*m+27)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+35 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f43 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(8*m+35))/2) (h : (x-(8*m+35))/2 < m) := (hv ((x-(8*m+35))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(8*m+36))/2) (h : (x-(8*m+36))/2 < m) := (hv ((x-(8*m+36))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+43 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f42 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f44 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (11*m+42)-x) (h : (11*m+42)-x < m) := (hv ((11*m+42)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+43 ≤ x := by
    have v7 (l : 0 ≤ (12*m+42)-x) (h : (12*m+42)-x < m) := (hv ((12*m+42)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+48 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f47 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed1 (m : ℤ) : List Row :=
  [⟨2*m+6, 5*m+7, 2*m+4, 7*m+13, 2*m+3, 7*m+12⟩,
   ⟨2*m+5, m+1, m+2, 6*m+10, m, 6*m+9⟩]

private def moving1 (m i : ℤ) : Row :=
  ⟨0 + i, 5*m+9 + i, 4*m+5 - 2*i, m+3 + i, 4*m+7 + i, 4*m+6 - 2*i⟩

private theorem cover1 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+2) :
    Covers q (3*m+5) := by
  apply fill q m _ (fixed1 m) (moving1 m) hm (by simpa [fixed1] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed1 m).flatMap (marks (3*m+5)) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+5) (moving1 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed1, moving1, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m ≤ x := by
    have v0 (l : 0 ≤ x-(0)) (h : x-(0) < m) := (hv (x-(0)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+3 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(m+3)) (h : x-(m+3) < m) := (hv (x-(m+3)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+7 ≤ x := by
    have f4 := hf.2.2.2.2.1
    have f2 := hf.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f0 := hf.1
    have v2 (l : 0 ≤ ((4*m+5)-x)/2) (h : ((4*m+5)-x)/2 < m) := (hv (((4*m+5)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((4*m+6)-x)/2) (h : ((4*m+6)-x)/2 < m) := (hv (((4*m+6)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+7 ≤ x := by
    have v4 (l : 0 ≤ x-(4*m+7)) (h : x-(4*m+7) < m) := (hv (x-(4*m+7)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+9 ≤ x := by
    have f1 := hf.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(5*m+9)) (h : x-(5*m+9) < m) := (hv (x-(5*m+9)) l h).2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+12 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (7*m+11)-x) (h : (7*m+11)-x < m) := (hv ((7*m+11)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+14 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v8 (l : 0 ≤ (8*m+13)-x) (h : (8*m+13)-x < m) := (hv ((8*m+13)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+14 ≤ x := by
    have v6 (l : 0 ≤ (x-(8*m+14))/2) (h : (x-(8*m+14))/2 < m) := (hv ((x-(8*m+14))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(8*m+15))/2) (h : (x-(8*m+15))/2 < m) := (hv ((x-(8*m+15))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+19 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (11*m+18)-x) (h : (11*m+18)-x < m) := (hv ((11*m+18)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+20 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v7 (l : 0 ≤ (12*m+19)-x) (h : (12*m+19)-x < m) := (hv ((12*m+19)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+24 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed2 (m : ℤ) : List Row :=
  [⟨2*m+5, m+2, 0, 5*m+10, 4*m+7, 5*m+9⟩,
   ⟨m+4, 4*m+8, 1, 7*m+12, m+3, 8*m+15⟩]

private def moving2 (m i : ℤ) : Row :=
  ⟨2 + i, 5*m+11 + i, 4*m+4 - 2*i, m+5 + i, 4*m+9 + i, 4*m+5 - 2*i⟩

private theorem cover2 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+2) :
    Covers q (3*m+4) := by
  apply fill q m _ (fixed2 m) (moving2 m) hm (by simpa [fixed2] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed2 m).flatMap (marks (3*m+4)) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+4) (moving2 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed2, moving2, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+2 ≤ x := by
    have f2 := hf.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(2)) (h : x-(2) < m) := (hv (x-(2)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+5 ≤ x := by
    have f1 := hf.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(m+5)) (h : x-(m+5) < m) := (hv (x-(m+5)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+6 ≤ x := by
    have f0 := hf.1
    have v2 (l : 0 ≤ ((4*m+4)-x)/2) (h : ((4*m+4)-x)/2 < m) := (hv (((4*m+4)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((4*m+5)-x)/2) (h : ((4*m+5)-x)/2 < m) := (hv (((4*m+5)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+9 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(4*m+9)) (h : x-(4*m+9) < m) := (hv (x-(4*m+9)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+11 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v1 (l : 0 ≤ x-(5*m+11)) (h : x-(5*m+11) < m) := (hv (x-(5*m+11)) l h).2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+12 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (7*m+11)-x) (h : (7*m+11)-x < m) := (hv ((7*m+11)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+14 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (8*m+13)-x) (h : (8*m+13)-x < m) := (hv ((8*m+13)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+17 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(8*m+17))/2) (h : (x-(8*m+17))/2 < m) := (hv ((x-(8*m+17))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(8*m+18))/2) (h : (x-(8*m+18))/2 < m) := (hv ((x-(8*m+18))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+19 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (11*m+18)-x) (h : (11*m+18)-x < m) := (hv ((11*m+18)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+20 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+19)-x) (h : (12*m+19)-x < m) := (hv ((12*m+19)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+24 ≤ x := by
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed3 (m : ℤ) : List Row :=
  [⟨0, 2*m+7, m+3, 6*m+12, 2*m+6, 7*m+14⟩,
   ⟨1, m+4, 8*m+15, 2, 5*m+11, 2*m+5⟩]

private def moving3 (m i : ℤ) : Row :=
  ⟨3 + i, 5*m+12 + i, 4*m+6 - 2*i, m+5 + i, 4*m+9 + i, 4*m+7 - 2*i⟩

private theorem cover3 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+2) :
    Covers q (3*m+3) := by
  apply fill q m _ (fixed3 m) (moving3 m) hm (by simpa [fixed3] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed3 m).flatMap (marks (3*m+3)) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+3) (moving3 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed3, moving3, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+3 ≤ x := by
    have f0 := hf.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(3)) (h : x-(3) < m) := (hv (x-(3)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+5 ≤ x := by
    have f2 := hf.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(m+5)) (h : x-(m+5) < m) := (hv (x-(m+5)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+8 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have f1 := hf.2.1
    have v2 (l : 0 ≤ ((4*m+6)-x)/2) (h : ((4*m+6)-x)/2 < m) := (hv (((4*m+6)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((4*m+7)-x)/2) (h : ((4*m+7)-x)/2 < m) := (hv (((4*m+7)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+9 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(4*m+9)) (h : x-(4*m+9) < m) := (hv (x-(4*m+9)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+12 ≤ x := by
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f6 := hf.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(5*m+12)) (h : x-(5*m+12) < m) := (hv (x-(5*m+12)) l h).2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+14 ≤ x := by
    have f3 := hf.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (7*m+13)-x) (h : (7*m+13)-x < m) := (hv ((7*m+13)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+15 ≤ x := by
    have f5 := hf.2.2.2.2.2.1
    have v8 (l : 0 ≤ (8*m+14)-x) (h : (8*m+14)-x < m) := (hv ((8*m+14)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+17 ≤ x := by
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(8*m+17))/2) (h : (x-(8*m+17))/2 < m) := (hv ((x-(8*m+17))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(8*m+18))/2) (h : (x-(8*m+18))/2 < m) := (hv ((x-(8*m+18))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+20 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (11*m+19)-x) (h : (11*m+19)-x < m) := (hv ((11*m+19)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+22 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+21)-x) (h : (12*m+21)-x < m) := (hv ((12*m+21)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+24 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed4 (m : ℤ) : List Row :=
  [⟨0, 2*m+8, 2, 8*m+17, 1, 7*m+16⟩,
   ⟨3, m+4, 2*m+7, m+5, 7*m+15, 2*m+6⟩]

private def moving4 (m i : ℤ) : Row :=
  ⟨4 + i, 5*m+13 + i, 4*m+7 - 2*i, 4*m+10 + i, m+6 + i, 4*m+8 - 2*i⟩

private theorem cover4 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+2) :
    Covers q (3*m+2) := by
  apply fill q m _ (fixed4 m) (moving4 m) hm (by simpa [fixed4] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed4 m).flatMap (marks (3*m+2)) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+2) (moving4 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed4, moving4, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+4 ≤ x := by
    have f0 := hf.1
    have f4 := hf.2.2.2.2.1
    have f2 := hf.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(4)) (h : x-(4) < m) := (hv (x-(4)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+6 ≤ x := by
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(m+6)) (h : x-(m+6) < m) := (hv (x-(m+6)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+9 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have v2 (l : 0 ≤ ((4*m+7)-x)/2) (h : ((4*m+7)-x)/2 < m) := (hv (((4*m+7)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((4*m+8)-x)/2) (h : ((4*m+8)-x)/2 < m) := (hv (((4*m+8)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+10 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(4*m+10)) (h : x-(4*m+10) < m) := (hv (x-(4*m+10)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+13 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f7 := hf.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(5*m+13)) (h : x-(5*m+13) < m) := (hv (x-(5*m+13)) l h).2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+15 ≤ x := by
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v11 (l : 0 ≤ (7*m+14)-x) (h : (7*m+14)-x < m) := (hv ((7*m+14)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+17 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have v10 (l : 0 ≤ (8*m+16)-x) (h : (8*m+16)-x < m) := (hv ((8*m+16)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+18 ≤ x := by
    have f3 := hf.2.2.2.1
    have v9 (l : 0 ≤ (x-(8*m+18))/2) (h : (x-(8*m+18))/2 < m) := (hv ((x-(8*m+18))/2) l h).2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(8*m+19))/2) (h : (x-(8*m+19))/2 < m) := (hv ((x-(8*m+19))/2) l h).2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+20 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (11*m+19)-x) (h : (11*m+19)-x < m) := (hv ((11*m+19)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+23 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+22)-x) (h : (12*m+22)-x < m) := (hv ((12*m+22)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+24 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed5 (m : ℤ) : List Row :=
  [⟨m+3, 7*m+22, m+4, m+8, m+5, 8*m+26⟩,
   ⟨0, 4*m+14, 1, m+6, 2, 7*m+21⟩,
   ⟨m+7, 4*m+13, 5*m+15, 2*m+9, 2*m+10, 7*m+20⟩]

private def moving5 (m i : ℤ) : Row :=
  ⟨3 + i, 5*m+18 + i, 4*m+9 - 2*i, 4*m+15 + i, m+9 + i, 4*m+10 - 2*i⟩

private theorem cover5 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (3*m+4) := by
  apply fill q m _ (fixed5 m) (moving5 m) hm (by simpa [fixed5] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed5 m).flatMap (marks (3*m+4)) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+4) (moving5 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed5, moving5, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+3 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(3)) (h : x-(3) < m) := (hv (x-(3)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+9 ≤ x := by
    have f0 := hf.1
    have f2 := hf.2.2.1
    have f4 := hf.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v4 (l : 0 ≤ x-(m+9)) (h : x-(m+9) < m) := (hv (x-(m+9)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+11 ≤ x := by
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v2 (l : 0 ≤ ((4*m+9)-x)/2) (h : ((4*m+9)-x)/2 < m) := (hv (((4*m+9)-x)/2) l h).2.2.1
    have v5 (l : 0 ≤ ((4*m+10)-x)/2) (h : ((4*m+10)-x)/2 < m) := (hv (((4*m+10)-x)/2) l h).2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+15 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(4*m+15)) (h : x-(4*m+15) < m) := (hv (x-(4*m+15)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+18 ≤ x := by
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(5*m+18)) (h : x-(5*m+18) < m) := (hv (x-(5*m+18)) l h).2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+18 ≤ x := by
    have v11 (l : 0 ≤ (7*m+17)-x) (h : (7*m+17)-x < m) := (hv ((7*m+17)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+24 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (8*m+23)-x) (h : (8*m+23)-x < m) := (hv ((8*m+23)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+27 ≤ x := by
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(8*m+25))/2) (h : (x-(8*m+25))/2 < m) := (hv ((x-(8*m+25))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(8*m+28))/2) (h : (x-(8*m+28))/2 < m) := (hv ((x-(8*m+28))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+29 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (11*m+28)-x) (h : (11*m+28)-x < m) := (hv ((11*m+28)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+32 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v7 (l : 0 ≤ (12*m+31)-x) (h : (12*m+31)-x < m) := (hv ((12*m+31)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed6 (m : ℤ) : List Row :=
  [⟨0, m+9, m+5, 8*m+26, 3, 7*m+22⟩,
   ⟨m+4, m+8, 2, 4*m+14, 1, 7*m+23⟩,
   ⟨m+6, m+7, 7*m+21, 2*m+11, 2*m+10, 7*m+20⟩]

private def moving6 (m i : ℤ) : Row :=
  ⟨4 + i, 5*m+18 + i, 4*m+11 - 2*i, m+10 + i, 4*m+15 + i, 4*m+10 - 2*i⟩

private theorem cover6 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (3*m+3) := by
  apply fill q m _ (fixed6 m) (moving6 m) hm (by simpa [fixed6] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed6 m).flatMap (marks (3*m+3)) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+3) (moving6 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed6, moving6, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+4 ≤ x := by
    have f0 := hf.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have v0 (l : 0 ≤ x-(4)) (h : x-(4) < m) := (hv (x-(4)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+10 ≤ x := by
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have v3 (l : 0 ≤ x-(m+10)) (h : x-(m+10) < m) := (hv (x-(m+10)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+12 ≤ x := by
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((4*m+10)-x)/2) (h : ((4*m+10)-x)/2 < m) := (hv (((4*m+10)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((4*m+11)-x)/2) (h : ((4*m+11)-x)/2 < m) := (hv (((4*m+11)-x)/2) l h).2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+15 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(4*m+15)) (h : x-(4*m+15) < m) := (hv (x-(4*m+15)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+18 ≤ x := by
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(5*m+18)) (h : x-(5*m+18) < m) := (hv (x-(5*m+18)) l h).2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+18 ≤ x := by
    have v11 (l : 0 ≤ (7*m+17)-x) (h : (7*m+17)-x < m) := (hv ((7*m+17)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+25 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (8*m+24)-x) (h : (8*m+24)-x < m) := (hv ((8*m+24)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+27 ≤ x := by
    have f3 := hf.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(8*m+25))/2) (h : (x-(8*m+25))/2 < m) := (hv ((x-(8*m+25))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(8*m+28))/2) (h : (x-(8*m+28))/2 < m) := (hv ((x-(8*m+28))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+29 ≤ x := by
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (11*m+28)-x) (h : (11*m+28)-x < m) := (hv ((11*m+28)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+33 ≤ x := by
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+32)-x) (h : (12*m+32)-x < m) := (hv ((12*m+32)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed7 (m : ℤ) : List Row :=
  [⟨0, m+9, 2, 4*m+16, 1, 8*m+27⟩,
   ⟨2*m+12, 4, 8*m+26, 3, 7*m+23, 2*m+10⟩,
   ⟨m+7, m+8, 5, 4*m+14, 6, 8*m+25⟩]

private def moving7 (m i : ℤ) : Row :=
  ⟨7 + i, 5*m+19 + i, 4*m+12 - 2*i, m+10 + i, 4*m+17 + i, 4*m+9 - 2*i⟩

private theorem cover7 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+3) :
    Covers q (3*m+2) := by
  apply fill q m _ (fixed7 m) (moving7 m) hm (by simpa [fixed7] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed7 m).flatMap (marks (3*m+2)) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+2) (moving7 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed7, moving7, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+7 ≤ x := by
    have f0 := hf.1
    have f4 := hf.2.2.2.2.1
    have f2 := hf.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(7)) (h : x-(7) < m) := (hv (x-(7)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+10 ≤ x := by
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have v3 (l : 0 ≤ x-(m+10)) (h : x-(m+10) < m) := (hv (x-(m+10)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+13 ≤ x := by
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f6 := hf.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((4*m+9)-x)/2) (h : ((4*m+9)-x)/2 < m) := (hv (((4*m+9)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((4*m+12)-x)/2) (h : ((4*m+12)-x)/2 < m) := (hv (((4*m+12)-x)/2) l h).2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+17 ≤ x := by
    have f7 := hf.2.2.2.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v4 (l : 0 ≤ x-(4*m+17)) (h : x-(4*m+17) < m) := (hv (x-(4*m+17)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+19 ≤ x := by
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(5*m+19)) (h : x-(5*m+19) < m) := (hv (x-(5*m+19)) l h).2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+19 ≤ x := by
    have v11 (l : 0 ≤ (7*m+18)-x) (h : (7*m+18)-x < m) := (hv ((7*m+18)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+25 ≤ x := by
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (8*m+24)-x) (h : (8*m+24)-x < m) := (hv ((8*m+24)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+28 ≤ x := by
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(8*m+28))/2) (h : (x-(8*m+28))/2 < m) := (hv ((x-(8*m+28))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(8*m+29))/2) (h : (x-(8*m+29))/2 < m) := (hv ((x-(8*m+29))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+29 ≤ x := by
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (11*m+28)-x) (h : (11*m+28)-x < m) := (hv ((11*m+28)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+34 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+33)-x) (h : (12*m+33)-x < m) := (hv ((12*m+33)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+36 ≤ x := by
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed8 (m : ℤ) : List Row :=
  [⟨m+5, m+11, m+6, 4, m+7, 8*m+32⟩,
   ⟨7*m+28, 1, 4*m+18, 0, 7*m+27, 2*m+13⟩,
   ⟨8*m+34, m+8, 7*m+26, 2*m+12, 7*m+24, m+9⟩,
   ⟨7*m+29, 2, 4*m+19, 4*m+16, m+10, 3⟩]

private def moving8 (m i : ℤ) : Row :=
  ⟨5 + i, 5*m+22 + i, 4*m+13 - 2*i, m+12 + i, 4*m+20 + i, 4*m+12 - 2*i⟩

private theorem cover8 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+4) :
    Covers q (3*m+4) := by
  apply fill q m _ (fixed8 m) (moving8 m) hm (by simpa [fixed8] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed8 m).flatMap (marks (3*m+4)) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+4) (moving8 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed8, moving8, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+5 ≤ x := by
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f37 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f41 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f3 := hf.2.2.2.1
    have v0 (l : 0 ≤ x-(5)) (h : x-(5) < m) := (hv (x-(5)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+12 ≤ x := by
    have f0 := hf.1
    have f2 := hf.2.2.1
    have f4 := hf.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f40 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have v3 (l : 0 ≤ x-(m+12)) (h : x-(m+12) < m) := (hv (x-(m+12)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+14 ≤ x := by
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((4*m+12)-x)/2) (h : ((4*m+12)-x)/2 < m) := (hv (((4*m+12)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((4*m+13)-x)/2) (h : ((4*m+13)-x)/2 < m) := (hv (((4*m+13)-x)/2) l h).2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+20 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f39 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f46 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f38 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(4*m+20)) (h : x-(4*m+20) < m) := (hv (x-(4*m+20)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+22 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(5*m+22)) (h : x-(5*m+22) < m) := (hv (x-(5*m+22)) l h).2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+22 ≤ x := by
    have v11 (l : 0 ≤ (7*m+21)-x) (h : (7*m+21)-x < m) := (hv ((7*m+21)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+30 ≤ x := by
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f43 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f36 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (8*m+29)-x) (h : (8*m+29)-x < m) := (hv ((8*m+29)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+35 ≤ x := by
    have f45 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(8*m+31))/2) (h : (x-(8*m+31))/2 < m) := (hv ((x-(8*m+31))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(8*m+36))/2) (h : (x-(8*m+36))/2 < m) := (hv ((x-(8*m+36))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+37 ≤ x := by
    have f42 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f47 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have v10 (l : 0 ≤ (11*m+36)-x) (h : (11*m+36)-x < m) := (hv ((11*m+36)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+40 ≤ x := by
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f44 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+39)-x) (h : (12*m+39)-x < m) := (hv ((12*m+39)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+48 ≤ x := by
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

private def fixed9 (m : ℤ) : List Row :=
  [⟨0, m+12, m+7, 8*m+31, m+9, 8*m+35⟩,
   ⟨1, m+13, 2, 7*m+29, 2*m+14, 7*m+28⟩,
   ⟨m+6, m+11, 7*m+26, m+10, m+8, 8*m+33⟩,
   ⟨3, 4*m+19, 5, 4*m+16, 4, 7*m+30⟩]

private def moving9 (m i : ℤ) : Row :=
  ⟨6 + i, 5*m+23 + i, 4*m+14 - 2*i, 4*m+20 + i, m+14 + i, 4*m+13 - 2*i⟩

private theorem cover9 (q : ℕ) (m : ℤ) (hm : 0 ≤ m) (hq : (q:ℤ) = m+4) :
    Covers q (3*m+3) := by
  apply fill q m _ (fixed9 m) (moving9 m) hm (by simpa [fixed9] using hq)
  intro x hx hy
  rw [hq] at hy
  clear hq
  by_contra bad
  have hf : x ∉ (fixed9 m).flatMap (marks (3*m+3)) := fun h => bad (.inl h)
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+3) (moving9 m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [fixed9, moving9, marks, List.flatMap_cons, List.flatMap_nil, List.cons_append,
    List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have b0 : m+6 ≤ x := by
    have f0 := hf.1
    have f12 := hf.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f14 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f36 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f40 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f38 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v0 (l : 0 ≤ x-(6)) (h : x-(6) < m) := (hv (x-(6)) l h).1
    clear hf hv hy
    omega
  clear hx
  have b1 : 2*m+14 ≤ x := by
    have f24 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f28 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f4 := hf.2.2.2.2.1
    have f27 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f25 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f1 := hf.2.1
    have f13 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v4 (l : 0 ≤ x-(m+14)) (h : x-(m+14) < m) := (hv (x-(m+14)) l h).2.2.2.2.1
    clear hf hv hy
    omega
  clear b0
  have b2 : 4*m+15 ≤ x := by
    have f16 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v5 (l : 0 ≤ ((4*m+13)-x)/2) (h : ((4*m+13)-x)/2 < m) := (hv (((4*m+13)-x)/2) l h).2.2.2.2.2.1
    have v2 (l : 0 ≤ ((4*m+14)-x)/2) (h : ((4*m+14)-x)/2 < m) := (hv (((4*m+14)-x)/2) l h).2.2.1
    clear hf hv hy
    omega
  clear b1
  have b3 : 5*m+20 ≤ x := by
    have f6 := hf.2.2.2.2.2.2.1
    have f39 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f18 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f19 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f37 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v3 (l : 0 ≤ x-(4*m+20)) (h : x-(4*m+20) < m) := (hv (x-(4*m+20)) l h).2.2.2.1
    clear hf hv hy
    omega
  clear b2
  have b4 : 6*m+23 ≤ x := by
    have f30 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f33 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    have v1 (l : 0 ≤ x-(5*m+23)) (h : x-(5*m+23) < m) := (hv (x-(5*m+23)) l h).2.1
    clear hf hv hy
    omega
  clear b3
  have b5 : 7*m+23 ≤ x := by
    have v11 (l : 0 ≤ (7*m+22)-x) (h : (7*m+22)-x < m) := (hv ((7*m+22)-x) l h).2.2.2.2.2.2.2.2.2.2.2
    clear hf hv hy
    omega
  clear b4
  have b6 : 8*m+31 ≤ x := by
    have f45 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f44 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f42 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f26 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f43 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f17 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f15 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f41 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v10 (l : 0 ≤ (8*m+30)-x) (h : (8*m+30)-x < m) := (hv ((8*m+30)-x) l h).2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b5
  have b7 : 10*m+36 ≤ x := by
    have f3 := hf.2.2.2.1
    have f29 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f23 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f20 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v6 (l : 0 ≤ (x-(8*m+32))/2) (h : (x-(8*m+32))/2 < m) := (hv ((x-(8*m+32))/2) l h).2.2.2.2.2.2.1
    have v9 (l : 0 ≤ (x-(8*m+37))/2) (h : (x-(8*m+37))/2 < m) := (hv ((x-(8*m+37))/2) l h).2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b6
  have b8 : 11*m+38 ≤ x := by
    have f47 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
    have f46 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v8 (l : 0 ≤ (11*m+37)-x) (h : (11*m+37)-x < m) := (hv ((11*m+37)-x) l h).2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b7
  have b9 : 12*m+41 ≤ x := by
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2.1
    have f32 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f31 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have v7 (l : 0 ≤ (12*m+40)-x) (h : (12*m+40)-x < m) := (hv ((12*m+40)-x) l h).2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b8
  have b10 : 12*m+48 ≤ x := by
    have f8 := hf.2.2.2.2.2.2.2.2.1
    have f35 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f34 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f22 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f21 := hf.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv hy
    omega
  clear b9
  clear hf hv
  omega

/-- All ten boundary labelings exist for any number q of cycles with q ≥ 4. -/
theorem labelings (q : ℕ) (T : ℤ) (hq : 4 ≤ q)
    (lo : 3*(q:ℤ)-9 ≤ T) (hi : T ≤ 3*(q:ℤ)) : Covers q T := by
  let r := 3*(q:ℤ)-T
  have hr : 0 ≤ r ∧ r ≤ 9 := by unfold r; omega
  have ht : T = 3*(q:ℤ)-r := by unfold r; omega
  obtain ⟨rl,ru⟩ := hr
  interval_cases r
  · rw [show T = 3*((q:ℤ)-4)+12 by omega]
    exact cover0 q _ (by omega) (by omega)
  · rw [show T = 3*((q:ℤ)-2)+5 by omega]
    exact cover1 q _ (by omega) (by omega)
  · rw [show T = 3*((q:ℤ)-2)+4 by omega]
    exact cover2 q _ (by omega) (by omega)
  · rw [show T = 3*((q:ℤ)-2)+3 by omega]
    exact cover3 q _ (by omega) (by omega)
  · rw [show T = 3*((q:ℤ)-2)+2 by omega]
    exact cover4 q _ (by omega) (by omega)
  · rw [show T = 3*((q:ℤ)-3)+4 by omega]
    exact cover5 q _ (by omega) (by omega)
  · rw [show T = 3*((q:ℤ)-3)+3 by omega]
    exact cover6 q _ (by omega) (by omega)
  · rw [show T = 3*((q:ℤ)-3)+2 by omega]
    exact cover7 q _ (by omega) (by omega)
  · rw [show T = 3*((q:ℤ)-4)+4 by omega]
    exact cover8 q _ (by omega) (by omega)
  · rw [show T = 3*((q:ℤ)-4)+3 by omega]
    exact cover9 q _ (by omega) (by omega)

end NumberCube.Half
