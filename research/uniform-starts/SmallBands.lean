import FourOuter
import FiveOuter
import FarStarts

namespace NumberCube

def fourCost (a : ℤ) : ℕ :=
  let t := endStart 4 a
  if t ≤ 12 then 24 else if t ≤ 25 then 25 else if t ≤ 38 then 26 else 27

def fiveCost (a : ℤ) : ℕ :=
  let t := endStart 5 a
  if t ≤ 0 then 37 else if t ≤ 25 then 38 else if t ≤ 39 then 39
  else if t ≤ 52 then 40 else if t ≤ 66 then 41 else 42

/-- The only possible shortfalls in the lower bounds proved here are
individual membership questions at the marked endpoints. -/
def Gap (n : ℕ) (a : ℤ) (s : ℕ) : Prop :=
  s ∈ fixedSupport n a ∧ (∀ b ∈ fixedSupport n a, s ≤ b + 1)

/-- Each endpoint can be resolved by ruling out one value. -/
lemma resolve {n s : ℕ} {a : ℤ} (g : Gap n a s) (h : s-1 ∉ fixedSupport n a) :
    IsLeast (fixedSupport n a) s := by
  refine ⟨g.1,?_⟩
  intro b hb
  have := g.2 b hb
  have he : s-1 ≠ b := fun he => h (he.symm ▸ hb)
  omega

theorem four_table (a : ℤ) :
    Gap 4 a (fourCost a) ∧
    (endStart 4 a ≠ 26 → endStart 4 a ≠ 39 → IsLeast (fixedSupport 4 a) (fourCost a)) := by
  have fold := folded 4 a
  have lb : -23 ≤ endStart 4 a := by unfold endStart; norm_num; omega
  have exact_case {v : ℕ} (h : IsLeast (fixedSupport 4 a) v) :
      Gap 4 a v ∧ (endStart 4 a ≠ 26 → endStart 4 a ≠ 39 → IsLeast (fixedSupport 4 a) v) :=
    ⟨⟨h.1,fun _ hm => (h.2 hm).trans (Nat.le_succ _)⟩,fun _ _ => h⟩
  by_cases far : 40 ≤ endStart 4 a
  · rw [show fourCost a = 27 by dsimp only [fourCost]; split_ifs <;> omega]
    exact exact_case (four_far a far)
  by_cases mid : endStart 4 a ≤ 12
  · rw [show fourCost a = 24 by simp [fourCost,mid]]
    apply exact_case
    rw [fold]
    exact four_middle _ (by omega) mid
  have lower (s : ℕ) (hs : s ∈ fixedSupport 4 a) :
      25 ≤ s ∧ (27 ≤ endStart 4 a → 26 ≤ s) := by
    have h := deficit_lower hs (by omega) (by decide : (1:ℤ) ≤ 24) (by decide)
      (by norm_num; omega)
    norm_num at h
    refine ⟨by omega,?_⟩
    intro hn
    have t := deficit_lower hs (by omega) (by decide : (1:ℤ) ≤ 15) (by decide)
      (by norm_num; omega)
    norm_num at t
    omega
  have hw : fourCost a ∈ fixedSupport 4 a := by
    rw [fold]
    dsimp only [fourCost]
    simp only [if_neg mid]
    split
    · exact FourOuter.attain (FourOuter.band25 _ (by omega) (by omega))
    split
    · exact FourOuter.attain (FourOuter.band26 _ (by omega) (by omega))
    exact FourOuter.attain (FourOuter.band27 _ (by omega) (by omega))
  refine ⟨⟨hw,?_⟩,fun h₁ h₂ => ⟨hw,?_⟩⟩
  · intro s hs
    have h := lower s hs
    dsimp only [fourCost]
    split_ifs <;> omega
  intro s hs
  have h := lower s hs
  dsimp only [fourCost]
  split_ifs <;> omega

theorem five_table (a : ℤ) :
    Gap 5 a (fiveCost a) ∧
    (endStart 5 a ≠ 26 → endStart 5 a ≠ 53 → IsLeast (fixedSupport 5 a) (fiveCost a)) := by
  have fold := folded 5 a
  have lb : -37 ≤ endStart 5 a := by unfold endStart; norm_num; omega
  have exact_case {v : ℕ} (h : IsLeast (fixedSupport 5 a) v) :
      Gap 5 a v ∧ (endStart 5 a ≠ 26 → endStart 5 a ≠ 53 → IsLeast (fixedSupport 5 a) v) :=
    ⟨⟨h.1,fun _ hm => (h.2 hm).trans (Nat.le_succ _)⟩,fun _ _ => h⟩
  by_cases far : 67 ≤ endStart 5 a
  · rw [show fiveCost a = 42 by dsimp only [fiveCost]; split_ifs <;> omega]
    exact exact_case (five_far a far)
  by_cases mid : endStart 5 a ≤ 25
  · apply exact_case
    rw [fold]
    have he := five_small (endStart 5 a) (by omega) mid
    convert he using 1
    dsimp only [fiveCost]
    split_ifs <;> omega
  have lower (s : ℕ) (hs : s ∈ fixedSupport 5 a) :
      38 ≤ s ∧ (27 ≤ endStart 5 a → 39 ≤ s) ∧ (40 ≤ endStart 5 a → 40 ≤ s) ∧
      (54 ≤ endStart 5 a → 41 ≤ s) := by
    have h := deficit_lower hs (by omega) (by decide : (1:ℤ) ≤ 42) (by decide)
      (by norm_num; omega)
    norm_num at h
    refine ⟨by omega,?_,?_,?_⟩
    · intro hn
      have t := deficit_lower hs (by omega) (by decide : (1:ℤ) ≤ 33) (by decide)
        (by norm_num; omega)
      norm_num at t
      omega
    · intro hn
      have t := deficit_lower hs (by omega) (by decide : (1:ℤ) ≤ 24) (by decide)
        (by norm_num; omega)
      norm_num at t
      omega
    intro hn
    have t := deficit_lower hs (by omega) (by decide : (1:ℤ) ≤ 15) (by decide)
      (by norm_num; omega)
    norm_num at t
    omega
  have hw : fiveCost a ∈ fixedSupport 5 a := by
    rw [fold]
    dsimp only [fiveCost]
    simp only [if_neg mid,if_neg (show ¬endStart 5 a ≤ 0 by omega),
      if_pos (show endStart 5 a ≤ 66 by omega)]
    split
    · exact FiveOuter.attain (FiveOuter.band39 _ (by omega) (by omega))
    split
    · exact FiveOuter.attain (FiveOuter.band40 _ (by omega) (by omega))
    exact FiveOuter.attain (FiveOuter.band41 _ (by omega) (by omega))
  refine ⟨⟨hw,?_⟩,fun h₁ h₂ => ⟨hw,?_⟩⟩
  · intro s hs
    have h := lower s hs
    dsimp only [fiveCost]
    split_ifs <;> omega
  intro s hs
  have h := lower s hs
  dsimp only [fiveCost]
  split_ifs <;> omega

end NumberCube
