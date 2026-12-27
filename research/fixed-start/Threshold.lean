import Saturation
import Ramp

namespace NumberCube
open Finset
variable {n : ℕ}

/-- Reflecting entries negates every sum and preserves the support. -/
lemma reflect_interval {C : Free.Array3 ℤ n} {a b : ℤ} (hi : Free.Distinct C)
    (hr : univ.image (Free.line C) = Icc a b) :
    ∃ D : Free.Array3 ℤ n, Free.Distinct D ∧
      univ.image (Free.line D) = Icc (-b) (-a) ∧ Free.support D = Free.support C := by
  let D : Free.Array3 ℤ n := fun x y z => -C x y z
  have hf (l : Line n) : Free.line D l = -Free.line C l := by
    unfold Free.line
    split_ifs <;> simp only [D,sum_neg_distrib]
  refine ⟨D,?_,?_,by simp [Free.support,Free.live,D]⟩
  · intro l r he
    rw [hf,hf] at he
    exact hi (neg_injective he)
  · ext z
    have eq : -z ∈ univ.image (Free.line C) ↔ z ∈ univ.image (Free.line D) := by
      simp only [mem_image,hf,neg_eq_iff_eq_neg]
    rw [← eq,hr,mem_Icc,mem_Icc]
    omega

/-- A positive run of 2s distinct sums can have support s only if
its first value a satisfies 2a ≤ s+1. -/
theorem start_limit {C : Free.Array3 ℤ n} {s : ℕ} {a : ℤ}
    (hi : Free.Distinct C) (hr : univ.image (Free.line C) = Icc a (a+2*(s:ℤ)-1))
    (hs : Free.support C = s) (hn : 2*s = 3*n^2) (hpos : 0 < s) :
    2*a ≤ (s:ℤ)+1 := by
  by_cases ha : 0 < a
  · have hp (l : Line n) : 0 < Free.line C l := by
      have h : Free.line C l ∈ Icc a (a+2*(s:ℤ)-1) := hr ▸ mem_image_of_mem _ (mem_univ l)
      exact lt_of_lt_of_le ha (mem_Icc.mp h).1
    have h1 := Free.shortfall hi hp (hs ▸ hn : 2*Free.support C = 3*n^2) (a+s)
    rw [hs] at h1
    have h2 := interval_sum a s
    have h3 := ramp_sum a s
    have hinj : Set.InjOn (Free.line C) ↑(univ : Finset (Line n)) := hi.injOn
    rw [← hr, sum_image hinj, Free.mass_identity] at h2
    rw [← hr, sum_image hinj] at h3
    have hx : 6 * ((a+(s:ℤ)) * s) ≤
        2 * ((s:ℤ) * (2*a+2*s-1)) + 3 * ((s:ℤ) * (s+1)) := by
      rw [← h2, ← h3]
      omega
    apply le_of_mul_le_mul_left _ (by omega : (0:ℤ) < s)
    have eq : (s:ℤ) * (2*a) - (s:ℤ) * (s+1) =
        6 * ((a+(s:ℤ)) * s) -
          (2 * ((s:ℤ) * (2*a+2*s-1)) + 3 * ((s:ℤ) * (s+1))) := by ring
    omega
  · omega

/-- Both endpoints of any interval attained at half as many occupied
cells as lines must obey the bound, by reflection. -/
theorem endpoint_limits {C : Free.Array3 ℤ n} {s : ℕ} {a : ℤ}
    (hi : Free.Distinct C) (hr : univ.image (Free.line C) = Icc a (a+2*(s:ℤ)-1))
    (hs : Free.support C = s) (hn : 2*s = 3*n^2) (hpos : 0 < s) :
    2*a ≤ (s:ℤ)+1 ∧ 2*(-(a+2*(s:ℤ)-1)) ≤ (s:ℤ)+1 := by
  refine ⟨start_limit hi hr hs hn hpos,?_⟩
  obtain ⟨D,hd,hrd,he⟩ := reflect_interval hi hr
  rw [show -a = -(a+2*(s:ℤ)-1) + 2*(s:ℤ) - 1 by omega] at hrd
  exact start_limit hd hrd (he.trans hs) hn hpos

end NumberCube
