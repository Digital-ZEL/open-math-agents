import CommonBands

namespace NumberCube.Half.DivisorStarts

/-- Odd divisors w = 2h+1 leaving at least four seed cycles. -/
def Eligible (k h : ℕ) : Prop := ∃ q : ℕ, 4 ≤ q ∧ k*k = q*(2*h+1)

private def center (i : Fin 17) : ℤ :=
  if i.val < 11 then ((i.val:ℤ)+1)/2-6 else ((i.val:ℤ)+2)/2-6

private def bit (i : Fin 17) : ℤ :=
  if i.val < 11 then 1-(i.val:ℤ)%2 else (i.val:ℤ)%2

private theorem fields (i : Fin 17) :
    (-6 ≤ center i ∧ center i ≤ 3) ∧ (bit i = 0 ∨ bit i = 1) ∧
    (center i = 3 ∧ bit i = 0 ∨ inBands (center i) (bit i)) := by
  unfold center bit inBands
  split_ifs <;> omega

private theorem unique (i j : Fin 17) (c : center i = center j) (b : bit i = bit j) : i = j := by
  apply Fin.ext
  unfold center at c
  unfold bit at b
  split_ifs at c b <;> omega

private def t (k h : ℕ) (i : Fin 17) : ℤ :=
  center i * ↑(k*k) + ((2*(h:ℤ)+1)*bit i - h)

private theorem bounds (k h : ℕ) (e : Eligible k h) (i : Fin 17) :
    1-6*((k*k:ℕ):ℤ) ≤ t k h i ∧
    center i * ↑(k*k) - h ≤ t k h i ∧ t k h i ≤ center i * ↑(k*k) + h + 1 ∧
    4*(2*(h:ℤ)+1) ≤ ↑(k*k) := by
  obtain ⟨q,hq,s⟩ := e
  have size : 4*(2*(h:ℤ)+1) ≤ ↑(k*k) := by
    exact_mod_cast (show 4*(2*h+1) ≤ k*k by rw [s]; exact Nat.mul_le_mul_right _ hq)
  have hc := fields i
  obtain ⟨⟨low,_⟩,hb,_⟩ := hc
  unfold t
  by_cases b : center i = -6
  · have one : bit i = 1 := by unfold center bit at *; split_ifs at * <;> omega
    rw [b,one,mul_one]
    omega
  have H := mul_le_mul_of_nonneg_right (show (-5:ℤ) ≤ center i by omega)
    (show 0 ≤ ((k*k:ℕ):ℤ) by omega)
  rcases hb with z|z <;> rw [z] <;> simp only [mul_zero,mul_one] <;> omega

private theorem distinct {k h g : ℕ} (eh : Eligible k h) (eg : Eligible k g)
    {i j : Fin 17} (eq : t k h i = t k g j) : i = j ∧ h = g := by
  obtain ⟨_,l,u,s⟩ := bounds k h eh i
  obtain ⟨_,l',u',s'⟩ := bounds k g eg j
  have c : center i = center j := by
    have pos : 0 ≤ ((k*k:ℕ):ℤ) := by omega
    rcases lt_trichotomy (center i) (center j) with p|p|p
    · have hh := mul_le_mul_of_nonneg_right (show center i + 1 ≤ center j by omega) pos
      rw [add_mul,one_mul] at hh
      omega
    · exact p
    · have hh := mul_le_mul_of_nonneg_right (show center j + 1 ≤ center i by omega) pos
      rw [add_mul,one_mul] at hh
      omega
  unfold t at eq
  rw [c] at eq
  have b : bit i = bit j ∧ h = g := by
    rcases (fields i).2.1 with a|a <;> rcases (fields j).2.1 with b|b <;>
      rw [a,b] at eq <;> simp only [mul_zero,mul_one] at eq <;> omega
  exact ⟨unique i j c b.1,b.2⟩

private theorem sharp (k h : ℕ) (e : Eligible k h) (i : Fin 17) (a : ℤ)
    (ha : endStart (k*2) a = t k h i) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  obtain ⟨q,hq,s⟩ := e
  have eq : endStart (k*2) a = (2*(h:ℤ)+1)*(center i*(q:ℤ)+bit i)-h := by
    rw [ha]
    unfold t
    rw [s]
    push_cast
    ring
  rcases (fields i).2.2 with ⟨c,b⟩|cb
  · rw [c,b] at eq
    exact scaled_minimum k q h a (3*(q:ℤ)+0) hq s (by omega) (by omega) eq
  exact scaled_bands k q h a (center i) (bit i) hq s cb eq

/-- The two signs provide 34 distinct starts per eligible divisor, jointly injective. -/
theorem family (k : ℕ) :
    ∃ a : ({h : ℕ // Eligible k h} × Fin 34) → ℤ, Function.Injective a ∧
      ∀ x, IsLeast (fixedSupport (k*2) (a x)) (6*k^2) := by
  let tag (i : Fin 34) : Fin 17 := ⟨if i.val < 17 then i.val else i.val-17, by split <;> omega⟩
  let a := fun x : ({h : ℕ // Eligible k h} × Fin 34) =>
    let v := t k x.1.val (tag x.2)
    if x.2.val < 17 then v else 1-12*((k*k:ℕ):ℤ)-v
  have fold (x : ({h : ℕ // Eligible k h} × Fin 34)) :
      endStart (k*2) (a x) = t k x.1.val (tag x.2) := by
    have low := (bounds k x.1.val x.1.property (tag x.2)).1
    have e : 3*((↑(k*2:ℕ)):ℤ)^2 = 12*((k*k:ℕ):ℤ) := by push_cast; ring
    unfold endStart
    rw [e]
    dsimp only [a]
    split <;> omega
  refine ⟨a,?_,fun x => sharp k _ x.1.property _ _ (fold x)⟩
  intro x y eq
  have hh : t k x.1.val (tag x.2) = t k y.1.val (tag y.2) := by rw [← fold,← fold,eq]
  obtain ⟨p,q⟩ := distinct x.1.property y.1.property hh
  refine Prod.ext (Subtype.ext q) (Fin.ext ?_)
  have low := (bounds k y.1.val y.1.property (tag y.2)).1
  dsimp only [a] at eq
  rw [hh] at eq
  have hval := congrArg Fin.val p
  dsimp only [tag] at hval
  split_ifs at eq hval <;> omega

end NumberCube.Half.DivisorStarts
