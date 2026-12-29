-- corrects: mo-162476
import Mathlib

/-!
Peter Dukes asks for a construction of integer cubes with consecutive line
sums in https://mathoverflow.net/questions/162476 (CC BY-SA). The original
statement by @Genbox formalizes his side-two example. This edition asks for
all orders at least two, including every prime. The order of the lines and
the first integer in the interval are unrestricted. Entries may repeat.
-/

namespace OMA.S_mo_162476_c2

/-- The first coordinate selects the direction. The other two are fixed. -/
def lineSum {n : ℕ} (cube : Fin n → Fin n → Fin n → ℤ)
    (line : Fin 3 × Fin n × Fin n) : ℤ :=
  ∑ t : Fin n,
    if line.1 = 0 then cube t line.2.1 line.2.2
    else if line.1 = 1 then cube line.2.1 t line.2.2
    else cube line.2.1 line.2.2 t

theorem main :
    ∀ n : ℕ, 2 ≤ n →
      ∃ (cube : Fin n → Fin n → Fin n → ℤ) (a : ℤ),
        Function.Injective (lineSum cube) ∧
        Finset.univ.image (lineSum cube) = Finset.Icc a (a + 3 * (n : ℤ)^2 - 1) := by
  sorry

end OMA.S_mo_162476_c2
