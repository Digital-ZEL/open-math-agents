import Band36Part1
import Band36Part2
import Band36Part3
import Band36Part4

namespace NumberCube

theorem window36 (a : ℤ) (lo : 1094 ≤ endStart 36 a) (hi : endStart 36 a ≤ 1108) :
    IsLeast (fixedSupport 36 a)
      (if endStart 36 a = 1094 then 1953 else if endStart 36 a = 1108 then 1955 else 1954) := by
  have base : IsLeast (fixedSupport 36 a) (correctedFloor 36 a) := by
    by_cases h1 : endStart 36 a ≤ 1097
    · apply Band36Part1.sharp
      simp only [Band36Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 36 a ≤ 1101
    · apply Band36Part2.sharp
      simp only [Band36Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 36 a ≤ 1105
    · apply Band36Part3.sharp
      simp only [Band36Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band36Part4.sharp
    simp only [Band36Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 36 a =
      (if endStart 36 a = 1094 then 1953 else if endStart 36 a = 1108 then 1955 else 1954) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side36_start1100 : IsLeast (fixedSupport 36 1100) 1954 :=
  window36 1100 (by decide) (by decide)

end NumberCube
