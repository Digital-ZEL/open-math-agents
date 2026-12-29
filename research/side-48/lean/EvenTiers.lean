import EvenMiddle

namespace NumberCube.Half

/-- Three small cases initialize the progression at m = 3. -/
private lemma threeRows (t : ℤ) (A B C : Row)
    (ok : ∀ i : Fin 36, (i.val : ℤ) ∈ marks t A ++ marks t B ++ marks t C) :
    Covers 3 t := by
  refine ⟨fun i => if i.val = 0 then A else if i.val = 1 then B else C, ?_⟩
  intro x hx hu
  norm_num at hu
  have h := ok ⟨x.toNat,by omega⟩
  simp only [Int.toNat_of_nonneg hx,List.mem_append] at h
  rcases h with (h|h)|h
  · exact ⟨0,h⟩
  · exact ⟨1,h⟩
  · exact ⟨2,h⟩

private lemma baseTier (q m : ℕ) (t : ℤ) (hm : 3 ≤ m) (lo : m ≤ q) (hi : q < m+5)
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m) : Covers q t := by
  by_cases big : 6 ≤ q
  · exact labelings15 q t big (by omega) (by omega)
  by_cases small : 4 ≤ q
  · exact labelings q t small (by omega) (by omega)
  have h : q = 3 := by omega
  subst q
  have ht : t = 7 ∨ t = 8 ∨ t = 9 := by omega
  rcases ht with rfl|rfl|rfl
  · exact threeRows 7 ⟨5,17,6,0,19,9⟩ ⟨7,4,14,2,24,1⟩ ⟨3,10,11,16,8,12⟩ (by decide +kernel)
  · exact threeRows 8 ⟨7,0,11,16,10,9⟩ ⟨17,4,13,1,5,8⟩ ⟨18,6,12,3,20,2⟩ (by decide +kernel)
  · exact threeRows 9 ⟨18,4,8,6,14,3⟩ ⟨0,13,2,9,16,10⟩ ⟨12,7,17,1,5,11⟩ (by decide +kernel)

/-- At depth d the first possible row count is m times 1+5+...+5^d. -/
def first (m : ℕ) : ℕ → ℕ
  | 0 => m
  | d+1 => 5*first m d + m

theorem firstEquation (m d : ℕ) : 4*first m d + m = 5^(d+1)*m := by
  induction d with
  | zero => simp [first]; omega
  | succ d ih =>
    rw [first,pow_succ]
    rw [show 5^(d+1)*5*m = 5*(5^(d+1)*m) by ring,← ih]
    omega

/-- Every extra level multiplies the width of the admissible row counts by five. -/
theorem tierLabels (q m d : ℕ) (t : ℤ) (hm : 3 ≤ m)
    (lo : first m d ≤ q) (hi : q < first m d + 5^(d+1))
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m) : Covers q t := by
  induction d generalizing q with
  | zero => exact baseTier q m t hm lo hi l u
  | succ d ih =>
    rw [first] at lo hi
    rw [pow_succ] at hi
    let b := (q-m)/5
    have b1 : first m d ≤ b := by unfold b; omega
    have b2 : b < first m d + 5^(d+1) := by unfold b; omega
    have fm : m ≤ first m d := by cases d <;> rw [first]; omega
    have left := ih b b1 b2
    have right := labelings15 (q-b) (t+12*b) (by unfold b; omega)
      (by unfold b; omega) (by unfold b; omega)
    have result := joinCovers _ _ _ left right
    rwa [show b+(q-b) = q by unfold b; omega] at result

theorem scaledMiddle (k q h : ℕ) (a t : ℤ) (hq : 2 ≤ q)
    (size : k*k = q*(2*h+1)) (l : 1 ≤ t) (u : t ≤ 6)
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*t-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded,start]
  apply assemble
  rw [size]
  exact multiply q h t (middleLabels q t hq (by omega) u (by omega))

/-- Three consecutive seed starts per admissible m, with any odd row multiplier. -/
theorem scaledTiers (k q h m d : ℕ) (a t : ℤ) (hm : 3 ≤ m)
    (size : k*k = q*(2*h+1)) (lo : first m d ≤ q) (hi : q < first m d + 5^(d+1))
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m)
    (start : endStart (k*2) a = (2*(h:ℤ)+1)*t-h) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  rw [folded,start]
  apply assemble
  rw [size]
  exact multiply q h t (tierLabels q m d t hm lo hi l u)

end NumberCube.Half
