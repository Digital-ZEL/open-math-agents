import Band24Part1
import Band24Part2
import Band24Part3
import Band24Part4
import Band24Part5

namespace NumberCube
open Finset

/-- The full 914 plateau and its two immediately adjacent starts, including reflections. -/
theorem window24 (a : ℤ) (lo : 1094 ≤ endStart 24 a) (hi : endStart 24 a ≤ 1108) :
    IsLeast (fixedSupport 24 a)
      (if endStart 24 a = 1094 then 913 else if endStart 24 a = 1108 then 915 else 914) := by
  have base : IsLeast (fixedSupport 24 a) (correctedFloor 24 a) := by
    by_cases h1 : endStart 24 a ≤ 1096
    · apply Band24Part1.sharp
      simp only [Band24Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 24 a ≤ 1099
    · apply Band24Part2.sharp
      simp only [Band24Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 24 a ≤ 1102
    · apply Band24Part3.sharp
      simp only [Band24Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h4 : endStart 24 a ≤ 1105
    · apply Band24Part4.sharp
      simp only [Band24Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band24Part5.sharp
    simp only [Band24Part5.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 24 a =
      (if endStart 24 a = 1094 then 913 else if endStart 24 a = 1108 then 915 else 914) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem start1100 : IsLeast (fixedSupport 24 1100) 914 :=
  window24 1100 (by decide) (by decide)

end NumberCube
