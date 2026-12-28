import Band35Part1
import Band35Part2
import Band35Part3
import Band35Part4

namespace NumberCube

theorem window35 (a : ℤ) (lo : 925 ≤ endStart 35 a) (hi : endStart 35 a ≤ 940) :
    IsLeast (fixedSupport 35 a)
      (if endStart 35 a = 925 then 1838 else if endStart 35 a = 940 then 1840 else 1839) := by
  have base : IsLeast (fixedSupport 35 a) (correctedFloor 35 a) := by
    by_cases h1 : endStart 35 a ≤ 928
    · apply Band35Part1.sharp
      simp only [Band35Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 35 a ≤ 932
    · apply Band35Part2.sharp
      simp only [Band35Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 35 a ≤ 936
    · apply Band35Part3.sharp
      simp only [Band35Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band35Part4.sharp
    simp only [Band35Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 35 a =
      (if endStart 35 a = 925 then 1838 else if endStart 35 a = 940 then 1840 else 1839) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side35_start926 : IsLeast (fixedSupport 35 926) 1839 :=
  window35 926 (by decide) (by decide)

end NumberCube
