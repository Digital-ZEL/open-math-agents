import Band30Part1
import Band30Part2
import Band30Part3
import Band30Part4
import Band30Part5

namespace NumberCube
open Finset

/-- The full 1382 plateau and its two immediately adjacent starts, including reflections. -/
theorem window30 (a : ℤ) (lo : 1094 ≤ endStart 30 a) (hi : endStart 30 a ≤ 1108) :
    IsLeast (fixedSupport 30 a)
      (if endStart 30 a = 1094 then 1381 else if endStart 30 a = 1108 then 1383 else 1382) := by
  have base : IsLeast (fixedSupport 30 a) (correctedFloor 30 a) := by
    by_cases h1 : endStart 30 a ≤ 1096
    · apply Band30Part1.sharp
      simp only [Band30Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 30 a ≤ 1099
    · apply Band30Part2.sharp
      simp only [Band30Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 30 a ≤ 1102
    · apply Band30Part3.sharp
      simp only [Band30Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h4 : endStart 30 a ≤ 1105
    · apply Band30Part4.sharp
      simp only [Band30Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band30Part5.sharp
    simp only [Band30Part5.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 30 a =
      (if endStart 30 a = 1094 then 1381 else if endStart 30 a = 1108 then 1383 else 1382) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side30_start1100 : IsLeast (fixedSupport 30 1100) 1382 :=
  window30 1100 (by decide) (by decide)

end NumberCube
