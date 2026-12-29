import EvenCore

namespace NumberCube.Half

private def move (d : ℤ) (v : Row) : Row :=
  ⟨d+v.a, d+v.b, d+v.c, d+v.d, d+v.e, d+v.f⟩

private def turn (d : ℤ) (v : Row) : Row :=
  ⟨d-v.a, d-v.b, d-v.c, d-v.d, d-v.e, d-v.f⟩

private lemma moveMarks (t d x : ℤ) (v : Row) (h : x ∈ marks (t+d) v) :
    d+x ∈ marks t (move d v) := by
  simp only [marks,move,List.mem_cons,List.not_mem_nil,or_false] at h ⊢
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> omega

private lemma turnMarks (t d x : ℤ) (v : Row) (h : x ∈ marks (-t-d) v) :
    d-x ∈ marks t (turn d v) := by
  simp only [marks,turn,List.mem_cons,List.not_mem_nil,or_false] at h ⊢
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> omega

/-- Concatenate two adjacent target intervals, retaining all six-cycles. -/
theorem joinCovers (b p : ℕ) (t : ℤ) (left : Covers b t)
    (right : Covers p (t+12*(b:ℤ))) : Covers (b+p) t := by
  obtain ⟨L,hl⟩ := left
  obtain ⟨R,hr⟩ := right
  let W : Fin (b+p) → Row := fun i =>
    if h : i.val < b then L ⟨i.val,h⟩ else move (12*b) (R ⟨i.val-b,by omega⟩)
  refine ⟨W, ?_⟩
  intro x hx hu
  by_cases h : x < 12*(b:ℤ)
  · obtain ⟨i,hi⟩ := hl x hx h
    exact ⟨⟨i.val,by omega⟩, by simpa only [W,dif_pos i.isLt] using hi⟩
  · obtain ⟨i,hi⟩ := hr (x-12*b) (by omega) (by omega)
    have hm := moveMarks _ _ _ _ hi
    rw [add_sub_cancel] at hm
    refine ⟨⟨b+i.val,by omega⟩, ?_⟩
    simpa only [W,dif_neg (show ¬b+i.val < b by omega),Nat.add_sub_cancel_left] using hm

/-- Negate every actual cell value and reverse the interval. -/
theorem turnCovers (q : ℕ) (t : ℤ) (other : Covers q (1-12*(q:ℤ)-t)) : Covers q t := by
  let d : ℤ := 12*q-1
  rw [show 1-12*(q:ℤ)-t = -t-d by unfold d; omega] at other
  obtain ⟨R,hr⟩ := other
  refine ⟨fun i => turn d (R i), ?_⟩
  intro x hx hu
  obtain ⟨i,hi⟩ := hr (d-x) (by unfold d; omega) (by unfold d; omega)
  exact ⟨i, by simpa only [sub_sub_cancel] using turnMarks _ _ _ _ hi⟩

/-- Remove a positive high interval and recurse on at most half the rows. -/
theorem middleLabels (q : ℕ) (t : ℤ) (hq : 2 ≤ q)
    (lo : 2-12*(q:ℤ) ≤ t) (hi : t ≤ 6) (nz : t ≠ 0) : Covers q t := by
  induction q using Nat.strong_induction_on generalizing t with
  | h q ih =>
    have one (u : ℤ) (lower : 1-6*(q:ℤ) ≤ u) (upper : u ≤ 6) (nonzero : u ≠ 0) :
        Covers q u := by
      by_cases hs : q ≤ 12
      · exact smallCore q hq hs u lower upper nonzero
      let b := ((3*(q:ℤ)-u)/15).toNat
      let p := q-b
      have hb : 2 ≤ b ∧ b < q := by unfold b; omega
      have hp : 6 ≤ p := by unfold p b; omega
      have hl : 3*(p:ℤ)-14 ≤ u+12*b := by unfold p b; omega
      have hu : u+12*(b:ℤ) ≤ 3*p := by unfold p b; omega
      have left := ih b hb.2 u hb.1 (by omega) upper nonzero
      have right := labelings15 p _ hp hl hu
      have result := joinCovers b p u left right
      rwa [show b+p = q by unfold p; omega] at result
    by_cases h : 1-6*(q:ℤ) ≤ t
    · exact one t h hi nz
    · exact turnCovers q t (one _ (by omega) (by omega) (by omega))

/-- Every interval containing zero and six more starts on each end for even sides from four. -/
theorem evenMiddle (k : ℕ) (a : ℤ) (hk : 2 ≤ k) (hi : endStart (k*2) a ≤ 6) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded]
  by_cases hz : endStart (k*2) a = 0
  · rw [hz]
    obtain ⟨⟨C,_,inj,eq,s⟩,lb⟩ := integer_optimum (k*2) (by omega)
    have size : (if k*2 = 3 then 14 else 3*(k*2)^2/2) = 6*k^2 := by
      rw [if_neg (by omega),show 3*(k*2)^2 = 12*k^2 by ring]
      omega
    rw [size] at s lb
    refine ⟨⟨C,inj,by simpa only [zero_add] using eq,s⟩,?_⟩
    rintro _ ⟨D,hd,_,rfl⟩
    exact lb D hd
  apply assemble
  have pos : 2 ≤ k*k := le_trans (by decide : 2 ≤ 2*2) (Nat.mul_le_mul hk hk)
  apply middleLabels _ _ pos _ hi hz
  have eq : 3*((k*2:ℕ):ℤ)^2 = 12*((k*k:ℕ):ℤ) := by push_cast; ring
  unfold endStart
  omega

end NumberCube.Half
