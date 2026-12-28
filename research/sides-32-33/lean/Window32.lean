import Band32Part1
import Band32Part2
import Band32Part3
import Band32Part4

namespace NumberCube

theorem window32 (a : ℤ) (lo : 1092 ≤ endStart 32 a) (hi : endStart 32 a ≤ 1107) :
    IsLeast (fixedSupport 32 a)
      (if endStart 32 a = 1092 then 1560 else if endStart 32 a = 1107 then 1562 else 1561) := by
  have base : IsLeast (fixedSupport 32 a) (correctedFloor 32 a) := by
    by_cases h1 : endStart 32 a ≤ 1095
    · apply Band32Part1.sharp
      simp only [Band32Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 32 a ≤ 1099
    · apply Band32Part2.sharp
      simp only [Band32Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 32 a ≤ 1103
    · apply Band32Part3.sharp
      simp only [Band32Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band32Part4.sharp
    simp only [Band32Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 32 a =
      (if endStart 32 a = 1092 then 1560 else if endStart 32 a = 1107 then 1562 else 1561) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side32_start1100 : IsLeast (fixedSupport 32 1100) 1561 :=
  window32 1100 (by decide) (by decide)

end NumberCube
