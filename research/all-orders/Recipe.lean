import Joining
import Families
import Mathlib.Tactic.Ring

namespace NumberCube
open OddLabels Joining

/-- Parameters for the geometric construction. This counts cycles and certifies
the positive sums once a layout with the specified cycles has been built. -/
theorem odd_parameters (n : ℕ) (hn : 47 ≤ n) (ho : n % 2 = 1) :
    ∃ r b Q : ℕ, 3 ≤ r ∧ 3 ≤ b ∧ b ≤ 9 ∧ n = 12*r + 2*b + 5 ∧
    (∃ D p h, Works r (b+2) D p h) ∧
    Q = b*(b+3) + 42*r + (6*r)*(6*r-6-(b+2)+3*(b+2)) ∧
    37+12*b+6*Q = (6*n^2+1)/4 ∧
    (family b).rows.map List.length = [22,15] ++ List.replicate (3*b) 4 ∧
    ∀ k, 1 ≤ k → k < 3*n^2 → Attained (family b) Q k := by
  have split : ∃ r b : ℕ, 3 ≤ r ∧ 3 ≤ b ∧ b ≤ 9 ∧ n = 12*r+2*b+5 ∧
      (6 ≤ b+2 ∧ b+2 ≤ 11 ∨ r = 3 ∧ b+2 = 5) := by
    by_cases ht : n = 47
    · exact ⟨3,3,by omega⟩
    exact ⟨(n-13)/12,4+(n-13)%12/2,by omega⟩
  obtain ⟨r,b,hr,hb,hu,rfl,hk⟩ := split
  let Q := b*(b+3) + 42*r + (6*r)*(6*r-6-(b+2)+3*(b+2))
  have hc : 3*(12*r+2*b+5)^2 = 12*Q+74+24*b+1 := by
    obtain ⟨d,hd⟩ : ∃ d, r=d+3 := ⟨r-3,by omega⟩
    have hs : 6*r-6-(b+2)+3*(b+2) = 6*d+16+2*b := by omega
    unfold Q
    rw [hs,hd]
    ring
  have hw := all_labels b Q hu
  refine ⟨r,b,Q,hr,hb,hu,rfl,supply r (b+2) hr hk,rfl,?_,hw.1,?_⟩
  · omega
  · intro k h1 h2
    exact hw.2 k h1 (by omega)

end NumberCube
