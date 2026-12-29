import Band49At1807
import Band49At1808
import Band49At1809
import Band49At1810
import Band49At1811
import Band49At1812
import Band49At1813
import Band49At1814
import Band49At1815
import Band49At1816
import Band49At1817
import Band49At1818
import Band49At1819
import Band49At1820
import Band49At1821
import Band49At1822

namespace NumberCube

theorem window49 (a : ℤ) (lo : 1807 ≤ endStart 49 a) (hi : endStart 49 a ≤ 1822) :
    IsLeast (fixedSupport 49 a)
      (if endStart 49 a = 1807 then 3602 else if endStart 49 a = 1822 then 3604 else 3603) := by
  have base : IsLeast (fixedSupport 49 a) (correctedFloor 49 a) := by
    have h : endStart 49 a ∈ ([1807, 1808, 1809, 1810, 1811, 1812, 1813, 1814, 1815, 1816, 1817, 1818, 1819, 1820, 1821, 1822] : List ℤ) := by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      omega
    have reflected : IsLeast (fixedSupport 49 (endStart 49 a)) (correctedFloor 49 (endStart 49 a)) := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at h
      rcases h with h1807 | h1808 | h1809 | h1810 | h1811 | h1812 | h1813 | h1814 | h1815 | h1816 | h1817 | h1818 | h1819 | h1820 | h1821 | h1822
      · rw [h1807]
        exact Band49At1807.sharp
      · rw [h1808]
        exact Band49At1808.sharp
      · rw [h1809]
        exact Band49At1809.sharp
      · rw [h1810]
        exact Band49At1810.sharp
      · rw [h1811]
        exact Band49At1811.sharp
      · rw [h1812]
        exact Band49At1812.sharp
      · rw [h1813]
        exact Band49At1813.sharp
      · rw [h1814]
        exact Band49At1814.sharp
      · rw [h1815]
        exact Band49At1815.sharp
      · rw [h1816]
        exact Band49At1816.sharp
      · rw [h1817]
        exact Band49At1817.sharp
      · rw [h1818]
        exact Band49At1818.sharp
      · rw [h1819]
        exact Band49At1819.sharp
      · rw [h1820]
        exact Band49At1820.sharp
      · rw [h1821]
        exact Band49At1821.sharp
      · rw [h1822]
        exact Band49At1822.sharp
    rw [folded 49 a]
    have e : endStart 49 (endStart 49 a) = endStart 49 a := by
      unfold endStart
      omega
    unfold correctedFloor allowance at reflected ⊢
    rw [e] at reflected
    exact reflected
  have val : correctedFloor 49 a =
      (if endStart 49 a = 1807 then 3602 else if endStart 49 a = 1822 then 3604 else 3603) := by
    unfold correctedFloor allowance
    norm_num
    split_ifs <;> omega
  rw [val] at base
  exact base

theorem side49_start1808 : IsLeast (fixedSupport 49 1808) 3603 :=
  window49 1808 (by decide) (by decide)

end NumberCube
