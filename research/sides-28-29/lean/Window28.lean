import Band28Part1
import Band28Part2
import Band28Part3
import Band28Part4
import Band28Part5

namespace NumberCube
open Finset

/-- The full 1214 plateau and its two immediately adjacent starts, including reflections. -/
theorem window28 (a : ℤ) (lo : 1088 ≤ endStart 28 a) (hi : endStart 28 a ≤ 1102) :
    IsLeast (fixedSupport 28 a)
      (if endStart 28 a = 1088 then 1213 else if endStart 28 a = 1102 then 1215 else 1214) := by
  have base : IsLeast (fixedSupport 28 a) (correctedFloor 28 a) := by
    by_cases h1 : endStart 28 a ≤ 1090
    · apply Band28Part1.sharp
      simp only [Band28Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 28 a ≤ 1093
    · apply Band28Part2.sharp
      simp only [Band28Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 28 a ≤ 1096
    · apply Band28Part3.sharp
      simp only [Band28Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h4 : endStart 28 a ≤ 1099
    · apply Band28Part4.sharp
      simp only [Band28Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band28Part5.sharp
    simp only [Band28Part5.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 28 a =
      (if endStart 28 a = 1088 then 1213 else if endStart 28 a = 1102 then 1215 else 1214) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side28_start1100 : IsLeast (fixedSupport 28 1100) 1214 :=
  window28 1100 (by decide) (by decide)

end NumberCube
