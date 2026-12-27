import WeightedBound
import Latin3
import AffineShift

namespace NumberCube
open Finset

/-- Reflection exchanges the two ends without changing the number of nonzero cells. -/
theorem fixed_reflect (n : ℕ) (a : ℤ) :
    fixedSupport n a = fixedSupport n (1-3*(n:ℤ)^2-a) := by
  have sub (u : ℤ) : fixedSupport n u ⊆ fixedSupport n (1-3*(n:ℤ)^2-u) := by
    rintro _ ⟨C,hi,hr,rfl⟩
    obtain ⟨D,hj,hd,he⟩ := reflect_interval hi hr
    refine ⟨D,hj,?_,he⟩
    rw [hd]
    congr 1 <;> ring
  apply Set.Subset.antisymm (sub a)
  have h := sub (1-3*(n:ℤ)^2-a)
  rw [show 1-3*(n:ℤ)^2-(1-3*(n:ℤ)^2-a) = a by ring] at h
  exact h

/-- Fold both ends onto a single half-line. This may be negative. -/
def endStart (n : ℕ) (a : ℤ) : ℤ := max a (1-3*(n:ℤ)^2-a)

lemma folded (n : ℕ) (a : ℤ) : fixedSupport n a = fixedSupport n (endStart n a) := by
  unfold endStart
  rcases le_total a (1-3*(n:ℤ)^2-a) with h|h
  · rw [max_eq_right h]
    exact fixed_reflect n a
  rw [max_eq_left h]

theorem deficit_lower {n s : ℕ} {a q : ℤ} (hs : s ∈ fixedSupport n a)
    (ha : 0 < endStart n a) (hq : 1 ≤ q) (hu : q ≤ 3*(n:ℤ)^2)
    (hm : 6*(n:ℤ)^2 + 1 < 2*endStart n a + 3*q) :
    15*(n:ℤ)^2 < q + 9*(s:ℤ) := by
  rw [folded n a] at hs
  exact lt_of_not_ge fun h => (not_le.mpr hm) (deficit_limit hs ha hq hu h)

lemma close_gap {n s : ℕ} {a : ℤ}
    (ex : ∃ C : Free.Array3 ℤ n, Free.Distinct C ∧
      univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1) ∧
      Free.support C ≤ s ∧ (0 ≤ a → ∀ i j k, 0 ≤ C i j k))
    (hl : ∀ t ∈ fixedSupport n a, s ≤ t) : IsLeast (fixedSupport n a) s := by
  obtain ⟨C,hi,hr,h,_⟩ := ex
  have hu : Free.support C ∈ fixedSupport n a := ⟨C,hi,hr,rfl⟩
  exact ⟨le_antisymm h (hl _ hu) ▸ hu, fun _ ht => hl _ ht⟩

/-- At every multiple of three, both infinite tails have an exact answer. -/
theorem thirds_minimum (k : ℕ) (hk : 1 ≤ k) (a : ℤ)
    (ha : 3*((3*k:ℕ):ℤ)^2-12 ≤ endStart (3*k) a) :
    IsLeast (fixedSupport (3*k) a) (15*k^2) := by
  apply close_gap (latin_thirds k hk a)
  intro s hs
  have bound : 9 ≤ 3*((3*k:ℕ):ℤ)^2 := by
    have hh : 1 ≤ (k:ℤ)^2 := one_le_pow₀ (by omega)
    push_cast
    linarith
  have pos : 0 < endStart (3*k) a := by
    have hh : 1 ≤ (k:ℤ)^2 := one_le_pow₀ (by omega)
    push_cast at ha
    linarith
  have h := deficit_lower hs pos (by decide : (1:ℤ) ≤ 9) bound (by omega)
  rw [← Nat.cast_le (α := ℤ)]
  push_cast at h ⊢
  have : 15*(k:ℤ)^2 < 1+(s:ℤ) := by linarith
  omega

theorem four_far (a : ℤ) (ha : 40 ≤ endStart 4 a) :
    IsLeast (fixedSupport 4 a) 27 := by
  apply close_gap (latin_four a)
  intro s hs
  have h := deficit_lower hs (by omega) (by decide : (1:ℤ) ≤ 6)
    (by decide) (by norm_num; omega)
  norm_num at h
  omega

theorem five_far (a : ℤ) (ha : 67 ≤ endStart 5 a) :
    IsLeast (fixedSupport 5 a) 42 := by
  apply close_gap (latin_five a)
  intro s hs
  have h := deficit_lower hs (by omega) (by decide : (1:ℤ) ≤ 6)
    (by decide) (by norm_num; omega)
  norm_num at h
  omega

end NumberCube
