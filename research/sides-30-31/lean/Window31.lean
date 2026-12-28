import Band31Part1
import Band31Part2
import Band31Part3
import Band31Part4

namespace NumberCube

theorem window31 (a : ℤ) (lo : 727 ≤ endStart 31 a) (hi : endStart 31 a ≤ 742) :
    IsLeast (fixedSupport 31 a)
      (if endStart 31 a = 727 then 1442 else if endStart 31 a = 742 then 1444 else 1443) := by
  have base : IsLeast (fixedSupport 31 a) (correctedFloor 31 a) := by
    by_cases h1 : endStart 31 a ≤ 730
    · apply Band31Part1.sharp
      simp only [Band31Part1.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h2 : endStart 31 a ≤ 734
    · apply Band31Part2.sharp
      simp only [Band31Part2.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    by_cases h3 : endStart 31 a ≤ 738
    · apply Band31Part3.sharp
      simp only [Band31Part3.starts, List.mem_cons, List.not_mem_nil, or_false]
      omega
    apply Band31Part4.sharp
    simp only [Band31Part4.starts, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have val : correctedFloor 31 a =
      (if endStart 31 a = 727 then 1442 else if endStart 31 a = 742 then 1444 else 1443) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem start728 : IsLeast (fixedSupport 31 728) 1443 :=
  window31 728 (by decide) (by decide)

end NumberCube
