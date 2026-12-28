import Odd
import Thirteen1
import Thirteen2
import Thirteen3
import Thirteen4
import Thirteen5
import Thirteen6
import Thirteen7
import Thirteen8
import Thirteen9
import Thirteen10
import Thirteen11
import Thirteen12
import Thirteen13
import Thirteen14
import Thirteen15
import Thirteen16

namespace NumberCube
def thirteenCost (a : ℤ) : ℕ :=
  if endStart 13 a ≤ 0 then 253 else if endStart 13 a = 134 then 255
  else max 254 (282 - allowance 13 a)

/-- Exact minimum support at every integer first sum on side thirteen. -/
theorem thirteen_all (a : ℤ) : IsLeast (fixedSupport 13 a) (thirteenCost a) := by
  by_cases far : 499 ≤ endStart 13 a
  · have val : allowance 13 a = 0 := by norm_num [allowance]; omega
    have eq : thirteenCost a = 282 := by unfold thirteenCost; split_ifs <;> omega
    rw [eq]
    exact tail_minimum 13 (by decide) a (by norm_num; omega)
  refine ⟨?_,fun u hu => ?_⟩
  · have lo : -253 ≤ endStart 13 a := by norm_num [endStart]; omega
    by_cases h1 : endStart 13 a ≤ -206
    · exact Thirteen1.attained a (by omega) h1
    by_cases h2 : endStart 13 a ≤ -158
    · exact Thirteen2.attained a (by omega) h2
    by_cases h3 : endStart 13 a ≤ -110
    · exact Thirteen3.attained a (by omega) h3
    by_cases h4 : endStart 13 a ≤ -62
    · exact Thirteen4.attained a (by omega) h4
    by_cases h5 : endStart 13 a ≤ -14
    · exact Thirteen5.attained a (by omega) h5
    by_cases h6 : endStart 13 a ≤ 34
    · exact Thirteen6.attained a (by omega) h6
    by_cases h7 : endStart 13 a ≤ 82
    · exact Thirteen7.attained a (by omega) h7
    by_cases h8 : endStart 13 a ≤ 133
    · exact Thirteen8.attained a (by omega) h8
    by_cases h9 : endStart 13 a ≤ 179
    · exact Thirteen9.attained a (by omega) h9
    by_cases h10 : endStart 13 a ≤ 225
    · exact Thirteen10.attained a (by omega) h10
    by_cases h11 : endStart 13 a ≤ 271
    · exact Thirteen11.attained a (by omega) h11
    by_cases h12 : endStart 13 a ≤ 317
    · exact Thirteen12.attained a (by omega) h12
    by_cases h13 : endStart 13 a ≤ 363
    · exact Thirteen13.attained a (by omega) h13
    by_cases h14 : endStart 13 a ≤ 409
    · exact Thirteen14.attained a (by omega) h14
    by_cases h15 : endStart 13 a ≤ 455
    · exact Thirteen15.attained a (by omega) h15
    exact Thirteen16.attained a (by omega) (by omega)
  unfold thirteenCost
  split
  · obtain ⟨C,hi,_,rfl⟩ := hu
    have := Free.lower _ C hi
    omega
  have pos : 0 < endStart 13 a := by omega
  have lower := staircase_lower (by decide : 3 ≤ 13) pos hu
  rw [folded 13 a] at hu
  have low : 254 ≤ u := by
    obtain ⟨C,hi,hr,rfl⟩ := hu
    have z : ¬ ∃ l, Free.line C l = 0 := by
      rintro ⟨l,hl⟩
      have h := Finset.mem_image_of_mem (Free.line C) (Finset.mem_univ l)
      rw [hr,Finset.mem_Icc] at h
      omega
    have e := Free.charged C hi
    rw [Free.nozero z] at e
    omega
  split
  · rename_i eq
    have ne : u ≠ 254 := by
      rintro rfl
      rw [eq] at hu
      exact OddEdge.exclusion 13 249 134 (by decide) (by decide) (by decide) hu
    omega
  omega
end NumberCube
