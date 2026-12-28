import Odd
import Eleven1
import Eleven2
import Eleven3
import Eleven4
import Eleven5
import Eleven6
import Eleven7
import Eleven8

namespace NumberCube
def elevenCost (a : ℤ) : ℕ :=
  if endStart 11 a ≤ 0 then 181 else if endStart 11 a = 98 then 183
  else max 182 (202 - allowance 11 a)

/-- Exact minimum support at every integer first sum on side eleven. -/
theorem eleven_all (a : ℤ) : IsLeast (fixedSupport 11 a) (elevenCost a) := by
  by_cases far : 355 ≤ endStart 11 a
  · have val : allowance 11 a = 0 := by norm_num [allowance]; omega
    have eq : elevenCost a = 202 := by unfold elevenCost; split_ifs <;> omega
    rw [eq]
    exact tail_minimum 11 (by decide) a (by norm_num; omega)
  refine ⟨?_,fun u hu => ?_⟩
  · have lo : -181 ≤ endStart 11 a := by norm_num [endStart]; omega
    by_cases h1 : endStart 11 a ≤ -115
    · exact Eleven1.attained a lo h1
    by_cases h2 : endStart 11 a ≤ -48
    · exact Eleven2.attained a (by omega) h2
    by_cases h3 : endStart 11 a ≤ 19
    · exact Eleven3.attained a (by omega) h3
    by_cases h4 : endStart 11 a ≤ 86
    · exact Eleven4.attained a (by omega) h4
    by_cases h5 : endStart 11 a ≤ 153
    · exact Eleven5.attained a (by omega) h5
    by_cases h6 : endStart 11 a ≤ 220
    · exact Eleven6.attained a (by omega) h6
    by_cases h7 : endStart 11 a ≤ 287
    · exact Eleven7.attained a (by omega) h7
    exact Eleven8.attained a (by omega) (by omega)
  unfold elevenCost
  split
  · obtain ⟨C,hi,_,rfl⟩ := hu
    have := Free.lower _ C hi
    omega
  have pos : 0 < endStart 11 a := by omega
  have lower := staircase_lower (by decide : 3 ≤ 11) pos hu
  rw [folded 11 a] at hu
  have low : 182 ≤ u := by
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
    have ne : u ≠ 182 := by
      rintro rfl
      rw [eq] at hu
      exact OddEdge.exclusion 11 177 98 (by decide) (by decide) (by decide) hu
    omega
  omega
end NumberCube
