import Band26Part1
import Band26Part2
import Band26Part3
import Band26Part4
import Band26Part5

namespace NumberCube
open Finset

/-- The full 1058 plateau and its two immediately adjacent starts, including reflections. -/
theorem window26 (a : ℤ) (lo : 1088 ≤ endStart 26 a) (hi : endStart 26 a ≤ 1102) :
    IsLeast (fixedSupport 26 a)
      (if endStart 26 a = 1088 then 1057 else if endStart 26 a = 1102 then 1059 else 1058) := by
  have base : IsLeast (fixedSupport 26 a) (correctedFloor 26 a) := by
    by_cases h1 : endStart 26 a ≤ 1090
    · apply Band26Part1.sharp
      simp only [Band26Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 26 a ≤ 1093
    · apply Band26Part2.sharp
      simp only [Band26Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 26 a ≤ 1096
    · apply Band26Part3.sharp
      simp only [Band26Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h4 : endStart 26 a ≤ 1099
    · apply Band26Part4.sharp
      simp only [Band26Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band26Part5.sharp
    simp only [Band26Part5.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 26 a =
      (if endStart 26 a = 1088 then 1057 else if endStart 26 a = 1102 then 1059 else 1058) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side26_start1100 : IsLeast (fixedSupport 26 1100) 1058 :=
  window26 1100 (by decide) (by decide)

end NumberCube
