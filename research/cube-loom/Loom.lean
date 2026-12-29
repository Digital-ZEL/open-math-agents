import HalfFifteen
set_option maxRecDepth 8192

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

private def anchor (m : ℤ) : Row :=
  ⟨0, 1, 3*m+6, 6*m+2, 3*m+4, 6*m+5⟩

private def stripe (m i : ℤ) : Row :=
  ⟨3+3*i, 3*m+7+3*i, 6*m-4-6*i, 3*m+9+3*i, 4+3*i, 6*m-1-6*i⟩

theorem stripeCover (q : ℕ) (hq : 1 ≤ q) : Covers q (3*(q:ℤ)-1) := by
  let m := (q:ℤ)-1
  have hm : 0 ≤ m := by unfold m; omega
  have size : (q:ℤ) = m+1 := by unfold m; omega
  rw [show 3*(q:ℤ)-1 = 3*m+2 by omega]
  apply fillBoundary q m _ [anchor m] (stripe m) hm (by simpa using size)
  intro x hx hy
  rw [size] at hy
  by_contra bad
  have hf : x ∉ marks (3*m+2) (anchor m) := fun h => bad (.inl (by simpa using h))
  have hv (i : ℤ) (a : 0 ≤ i) (b : i < m) :
      x ∉ marks (3*m+2) (stripe m i) := fun h => bad (.inr ⟨i,⟨a,b⟩,h⟩)
  clear bad
  simp only [anchor, stripe, marks, List.mem_cons, List.not_mem_nil, or_false, not_or] at hf hv
  have split : x % 3 = 0 ∨ x % 3 = 1 ∨ x % 3 = 2 := by omega
  rcases split with r|r|r
  ·
    have p0 : ¬ (0 ≤ (x-(0*m+(3))) ∧ (x-(0*m+(3))) < 3*m ∧ (x-(0*m+(3))) % 3 = 0) := by
      intro g
      have hn := (hv ((x-(0*m+(3))) / 3) (by omega) (by omega)).1
      clear hf hv
      omega
    have p3 : ¬ (0 ≤ (x-(3*m+(9))) ∧ (x-(3*m+(9))) < 3*m ∧ (x-(3*m+(9))) % 3 = 0) := by
      intro g
      have hn := (hv ((x-(3*m+(9))) / 3) (by omega) (by omega)).2.2.2.1
      clear hf hv
      omega
    have p6 : ¬ (0 ≤ (x-(6*m+(12))) ∧ (x-(6*m+(12))) < 6*m ∧ (x-(6*m+(12))) % 6 = 0) := by
      intro g
      have hn := (hv ((x-(6*m+(12))) / 6) (by omega) (by omega)).2.2.2.2.2.2.1
      clear hf hv
      omega
    have p9 : ¬ (0 ≤ (x-(6*m+(15))) ∧ (x-(6*m+(15))) < 6*m ∧ (x-(6*m+(15))) % 6 = 0) := by
      intro g
      have hn := (hv ((x-(6*m+(15))) / 6) (by omega) (by omega)).2.2.2.2.2.2.2.2.2.1
      clear hf hv
      omega
    have f0 := hf.1
    have f6 := hf.2.2.2.2.2.2.1
    have f2 := hf.2.2.1
    have f7 := hf.2.2.2.2.2.2.2.1
    clear hf hv
    omega
  ·
    have p4 : ¬ (0 ≤ (x-(0*m+(4))) ∧ (x-(0*m+(4))) < 3*m ∧ (x-(0*m+(4))) % 3 = 0) := by
      intro g
      have hn := (hv ((x-(0*m+(4))) / 3) (by omega) (by omega)).2.2.2.2.1
      clear hf hv
      omega
    have p1 : ¬ (0 ≤ (x-(3*m+(7))) ∧ (x-(3*m+(7))) < 3*m ∧ (x-(3*m+(7))) % 3 = 0) := by
      intro g
      have hn := (hv ((x-(3*m+(7))) / 3) (by omega) (by omega)).2.1
      clear hf hv
      omega
    have p11 : ¬ (0 ≤ ((9*m+(4))-x) ∧ ((9*m+(4))-x) < 3*m ∧ ((9*m+(4))-x) % 3 = 0) := by
      intro g
      have hn := (hv (((9*m+(4))-x) / 3) (by omega) (by omega)).2.2.2.2.2.2.2.2.2.2.2
      clear hf hv
      omega
    have p8 : ¬ (0 ≤ ((12*m+(7))-x) ∧ ((12*m+(7))-x) < 3*m ∧ ((12*m+(7))-x) % 3 = 0) := by
      intro g
      have hn := (hv (((12*m+(7))-x) / 3) (by omega) (by omega)).2.2.2.2.2.2.2.2.1
      clear hf hv
      omega
    have f1 := hf.2.1
    have f4 := hf.2.2.2.2.1
    have f11 := hf.2.2.2.2.2.2.2.2.2.2.2
    have f8 := hf.2.2.2.2.2.2.2.2.1
    clear hf hv
    omega
  ·
    have p2 : ¬ (0 ≤ ((6*m+(-4))-x) ∧ ((6*m+(-4))-x) < 6*m ∧ ((6*m+(-4))-x) % 6 = 0) := by
      intro g
      have hn := (hv (((6*m+(-4))-x) / 6) (by omega) (by omega)).2.2.1
      clear hf hv
      omega
    have p5 : ¬ (0 ≤ ((6*m+(-1))-x) ∧ ((6*m+(-1))-x) < 6*m ∧ ((6*m+(-1))-x) % 6 = 0) := by
      intro g
      have hn := (hv (((6*m+(-1))-x) / 6) (by omega) (by omega)).2.2.2.2.2.1
      clear hf hv
      omega
    have p10 : ¬ (0 ≤ ((9*m+(5))-x) ∧ ((9*m+(5))-x) < 3*m ∧ ((9*m+(5))-x) % 3 = 0) := by
      intro g
      have hn := (hv (((9*m+(5))-x) / 3) (by omega) (by omega)).2.2.2.2.2.2.2.2.2.2.1
      clear hf hv
      omega
    have p7 : ¬ (0 ≤ ((12*m+(5))-x) ∧ ((12*m+(5))-x) < 3*m ∧ ((12*m+(5))-x) % 3 = 0) := by
      intro g
      have hn := (hv (((12*m+(5))-x) / 3) (by omega) (by omega)).2.2.2.2.2.2.2.1
      clear hf hv
      omega
    have f3 := hf.2.2.2.1
    have f5 := hf.2.2.2.2.2.1
    have f9 := hf.2.2.2.2.2.2.2.2.2.1
    have f10 := hf.2.2.2.2.2.2.2.2.2.2.1
    clear hf hv
    omega

end NumberCube.Half
