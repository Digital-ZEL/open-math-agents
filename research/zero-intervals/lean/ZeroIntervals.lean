import OddMiddle
import EvenMiddle

namespace NumberCube
open Finset

/-- For odd sides at least 47, this determines the full set of starts
    attaining the rounded-down support. -/
theorem oddIff (n : ℕ) (a : ℤ) (hn : 47 ≤ n) (odd : n%2 = 1) :
    IsLeast (fixedSupport n a) (3*n^2/2) ↔ 1-3*(n:ℤ)^2 ≤ a ∧ a ≤ 0 := by
  constructor
  · rintro ⟨⟨C,h,im,s⟩,_⟩
    have hz : ∃ l, Free.line C l = 0 := by
      by_contra h0
      have := odd_avoids_zero n odd C h h0
      omega
    obtain ⟨l,hl⟩ := hz
    have e := mem_image_of_mem (Free.line C) (mem_univ l)
    rw [hl,im,mem_Icc] at e
    omega
  · rintro ⟨lo,hi⟩
    exact SignedCore.oddMiddle n a hn odd lo hi

/-- Odd and even sides in a single statement. -/
theorem zeroIntervals (n : ℕ) (a : ℤ) (hn : 47 ≤ n)
    (lo : 1-3*(n:ℤ)^2 ≤ a) (hi : a ≤ 0) :
    IsLeast (fixedSupport n a) (3*n^2/2) := by
  by_cases odd : n%2 = 1
  · exact (oddIff _ _ hn odd).mpr ⟨lo,hi⟩
  obtain ⟨k,rfl⟩ : ∃ k, n = k*2 := ⟨n/2,by omega⟩
  rw [show 3*(k*2)^2/2 = 6*k^2 by rw [show 3*(k*2)^2 = 6*k^2*2 by ring]; omega]
  apply Half.evenMiddle k a (by omega)
  unfold endStart
  omega

end NumberCube
