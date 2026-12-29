import Band47At1663
import Band47At1664
import Band47At1665
import Band47At1666
import Band47At1667
import Band47At1668
import Band47At1669
import Band47At1670
import Band47At1671
import Band47At1672
import Band47At1673
import Band47At1674
import Band47At1675
import Band47At1676
import Band47At1677
import Band47At1678

namespace NumberCube

theorem window47 (a : ℤ) (lo : 1663 ≤ endStart 47 a) (hi : endStart 47 a ≤ 1678) :
    IsLeast (fixedSupport 47 a)
      (if endStart 47 a = 1663 then 3314 else if endStart 47 a = 1678 then 3316 else 3315) := by
  have base : IsLeast (fixedSupport 47 a) (correctedFloor 47 a) := by
    have h : endStart 47 a ∈ ([1663, 1664, 1665, 1666, 1667, 1668, 1669, 1670, 1671, 1672, 1673, 1674, 1675, 1676, 1677, 1678] : List ℤ) := by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      omega
    have reflected : IsLeast (fixedSupport 47 (endStart 47 a)) (correctedFloor 47 (endStart 47 a)) := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at h
      rcases h with h1663 | h1664 | h1665 | h1666 | h1667 | h1668 | h1669 | h1670 | h1671 | h1672 | h1673 | h1674 | h1675 | h1676 | h1677 | h1678
      · rw [h1663]
        exact Band47At1663.sharp
      · rw [h1664]
        exact Band47At1664.sharp
      · rw [h1665]
        exact Band47At1665.sharp
      · rw [h1666]
        exact Band47At1666.sharp
      · rw [h1667]
        exact Band47At1667.sharp
      · rw [h1668]
        exact Band47At1668.sharp
      · rw [h1669]
        exact Band47At1669.sharp
      · rw [h1670]
        exact Band47At1670.sharp
      · rw [h1671]
        exact Band47At1671.sharp
      · rw [h1672]
        exact Band47At1672.sharp
      · rw [h1673]
        exact Band47At1673.sharp
      · rw [h1674]
        exact Band47At1674.sharp
      · rw [h1675]
        exact Band47At1675.sharp
      · rw [h1676]
        exact Band47At1676.sharp
      · rw [h1677]
        exact Band47At1677.sharp
      · rw [h1678]
        exact Band47At1678.sharp
    rw [folded 47 a]
    have e : endStart 47 (endStart 47 a) = endStart 47 a := by
      unfold endStart
      omega
    unfold correctedFloor allowance at reflected ⊢
    rw [e] at reflected
    exact reflected
  have val : correctedFloor 47 a =
      (if endStart 47 a = 1663 then 3314 else if endStart 47 a = 1678 then 3316 else 3315) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side47_start1664 : IsLeast (fixedSupport 47 1664) 3315 :=
  window47 1664 (by decide) (by decide)

end NumberCube
