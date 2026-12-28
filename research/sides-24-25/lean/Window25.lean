import Band25Part1
import Band25Part2
import Band25Part3
import Band25Part4

namespace NumberCube

theorem window25 (a : ℤ) (lo : 475 ≤ endStart 25 a) (hi : endStart 25 a ≤ 490) :
    IsLeast (fixedSupport 25 a)
      (if endStart 25 a = 475 then 938 else if endStart 25 a = 490 then 940 else 939) := by
  have base : IsLeast (fixedSupport 25 a) (correctedFloor 25 a) := by
    by_cases h1 : endStart 25 a ≤ 478
    · apply Band25Part1.sharp
      simp only [Band25Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 25 a ≤ 482
    · apply Band25Part2.sharp
      simp only [Band25Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 25 a ≤ 486
    · apply Band25Part3.sharp
      simp only [Band25Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band25Part4.sharp
    simp only [Band25Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 25 a =
      (if endStart 25 a = 475 then 938 else if endStart 25 a = 490 then 940 else 939) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem start476 : IsLeast (fixedSupport 25 476) 939 :=
  window25 476 (by decide) (by decide)

end NumberCube
