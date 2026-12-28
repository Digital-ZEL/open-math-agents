import Band37Part1
import Band37Part2
import Band37Part3
import Band37Part4
import Band37Part5
import Band37Part6

namespace NumberCube

theorem window37 (a : ℤ) (lo : 1033 ≤ endStart 37 a) (hi : endStart 37 a ≤ 1048) :
    IsLeast (fixedSupport 37 a)
      (if endStart 37 a = 1033 then 2054 else if endStart 37 a = 1048 then 2056 else 2055) := by
  have base : IsLeast (fixedSupport 37 a) (correctedFloor 37 a) := by
    by_cases h1 : endStart 37 a ≤ 1036
    · apply Band37Part1.sharp
      simp only [Band37Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 37 a ≤ 1040
    · apply Band37Part2.sharp
      simp only [Band37Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 37 a ≤ 1042
    · apply Band37Part3.sharp
      simp only [Band37Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h4 : endStart 37 a ≤ 1044
    · apply Band37Part4.sharp
      simp only [Band37Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h5 : endStart 37 a ≤ 1046
    · apply Band37Part5.sharp
      simp only [Band37Part5.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band37Part6.sharp
    simp only [Band37Part6.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 37 a =
      (if endStart 37 a = 1033 then 2054 else if endStart 37 a = 1048 then 2056 else 2055) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side37_start1034 : IsLeast (fixedSupport 37 1034) 2055 :=
  window37 1034 (by decide) (by decide)

end NumberCube
