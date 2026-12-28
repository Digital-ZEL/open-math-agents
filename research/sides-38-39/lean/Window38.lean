import Band38Part1
import Band38Part2
import Band38Part3
import Band38Part4
import Band38Part5
import Band38Part6
import Band38Part7
import Band38Part8

namespace NumberCube

theorem window38 (a : ℤ) (lo : 1097 ≤ endStart 38 a) (hi : endStart 38 a ≤ 1111) :
    IsLeast (fixedSupport 38 a)
      (if endStart 38 a = 1097 then 2167 else if endStart 38 a = 1111 then 2169 else 2168) := by
  have base : IsLeast (fixedSupport 38 a) (correctedFloor 38 a) := by
    by_cases h1 : endStart 38 a ≤ 1098
    · apply Band38Part1.sharp
      simp only [Band38Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 38 a ≤ 1100
    · apply Band38Part2.sharp
      simp only [Band38Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 38 a ≤ 1102
    · apply Band38Part3.sharp
      simp only [Band38Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h4 : endStart 38 a ≤ 1104
    · apply Band38Part4.sharp
      simp only [Band38Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h5 : endStart 38 a ≤ 1106
    · apply Band38Part5.sharp
      simp only [Band38Part5.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h6 : endStart 38 a ≤ 1108
    · apply Band38Part6.sharp
      simp only [Band38Part6.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h7 : endStart 38 a ≤ 1110
    · apply Band38Part7.sharp
      simp only [Band38Part7.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band38Part8.sharp
    simp only [Band38Part8.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 38 a =
      (if endStart 38 a = 1097 then 2167 else if endStart 38 a = 1111 then 2169 else 2168) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side38_start1100 : IsLeast (fixedSupport 38 1100) 2168 :=
  window38 1100 (by decide) (by decide)

end NumberCube
