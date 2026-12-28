import Band29Part1
import Band29Part2
import Band29Part3
import Band29Part4

namespace NumberCube

theorem window29 (a : ℤ) (lo : 637 ≤ endStart 29 a) (hi : endStart 29 a ≤ 652) :
    IsLeast (fixedSupport 29 a)
      (if endStart 29 a = 637 then 1262 else if endStart 29 a = 652 then 1264 else 1263) := by
  have base : IsLeast (fixedSupport 29 a) (correctedFloor 29 a) := by
    by_cases h1 : endStart 29 a ≤ 640
    · apply Band29Part1.sharp
      simp only [Band29Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 29 a ≤ 644
    · apply Band29Part2.sharp
      simp only [Band29Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 29 a ≤ 648
    · apply Band29Part3.sharp
      simp only [Band29Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band29Part4.sharp
    simp only [Band29Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 29 a =
      (if endStart 29 a = 637 then 1262 else if endStart 29 a = 652 then 1264 else 1263) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem start638 : IsLeast (fixedSupport 29 638) 1263 :=
  window29 638 (by decide) (by decide)

end NumberCube
