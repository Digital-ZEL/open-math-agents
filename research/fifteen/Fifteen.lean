import Odd
import Fifteen1
import Fifteen2
import Fifteen3
import Fifteen4
import Fifteen5
import Fifteen6
import Fifteen7
import Fifteen8
import Fifteen9
import Fifteen10
import Fifteen11
import Fifteen12
import Fifteen13
import Fifteen14
import Fifteen15
import Fifteen16
import Fifteen17
import Fifteen18
import Fifteen19
import Fifteen20
import Fifteen21
import Fifteen22
import Fifteen23
import Fifteen24
import Fifteen25
import Fifteen26
import Fifteen27
import Fifteen28
import Fifteen29
import Fifteen30
import Fifteen31
import Fifteen32
import Fifteen33
import Fifteen34
import Fifteen35
import Fifteen36
import Fifteen37
import Fifteen38
import Fifteen39
import Fifteen40

namespace NumberCube
def fifteenCost (a : ℤ) : ℕ :=
  if endStart 15 a ≤ 0 then 337 else if endStart 15 a = 176 then 339
  else max 338 (375 - allowance 15 a)

/-- Exact minimum support at every integer first sum on side fifteen. -/
theorem fifteen_all (a : ℤ) : IsLeast (fixedSupport 15 a) (fifteenCost a) := by
  by_cases far : 663 ≤ endStart 15 a
  · have val : allowance 15 a = 0 := by norm_num [allowance]; omega
    have eq : fifteenCost a = 375 := by unfold fifteenCost; split_ifs <;> omega
    rw [eq]
    exact tail_minimum 15 (by decide) a (by norm_num; omega)
  refine ⟨?_,fun u hu => ?_⟩
  · have lo : -337 ≤ endStart 15 a := by norm_num [endStart]; omega
    by_cases h1 : endStart 15 a ≤ -313
    · exact Fifteen1.attained a (by omega) h1
    by_cases h2 : endStart 15 a ≤ -288
    · exact Fifteen2.attained a (by omega) h2
    by_cases h3 : endStart 15 a ≤ -263
    · exact Fifteen3.attained a (by omega) h3
    by_cases h4 : endStart 15 a ≤ -238
    · exact Fifteen4.attained a (by omega) h4
    by_cases h5 : endStart 15 a ≤ -213
    · exact Fifteen5.attained a (by omega) h5
    by_cases h6 : endStart 15 a ≤ -188
    · exact Fifteen6.attained a (by omega) h6
    by_cases h7 : endStart 15 a ≤ -163
    · exact Fifteen7.attained a (by omega) h7
    by_cases h8 : endStart 15 a ≤ -138
    · exact Fifteen8.attained a (by omega) h8
    by_cases h9 : endStart 15 a ≤ -113
    · exact Fifteen9.attained a (by omega) h9
    by_cases h10 : endStart 15 a ≤ -88
    · exact Fifteen10.attained a (by omega) h10
    by_cases h11 : endStart 15 a ≤ -63
    · exact Fifteen11.attained a (by omega) h11
    by_cases h12 : endStart 15 a ≤ -38
    · exact Fifteen12.attained a (by omega) h12
    by_cases h13 : endStart 15 a ≤ -13
    · exact Fifteen13.attained a (by omega) h13
    by_cases h14 : endStart 15 a ≤ 12
    · exact Fifteen14.attained a (by omega) h14
    by_cases h15 : endStart 15 a ≤ 37
    · exact Fifteen15.attained a (by omega) h15
    by_cases h16 : endStart 15 a ≤ 62
    · exact Fifteen16.attained a (by omega) h16
    by_cases h17 : endStart 15 a ≤ 87
    · exact Fifteen17.attained a (by omega) h17
    by_cases h18 : endStart 15 a ≤ 112
    · exact Fifteen18.attained a (by omega) h18
    by_cases h19 : endStart 15 a ≤ 137
    · exact Fifteen19.attained a (by omega) h19
    by_cases h20 : endStart 15 a ≤ 162
    · exact Fifteen20.attained a (by omega) h20
    by_cases h21 : endStart 15 a ≤ 187
    · exact Fifteen21.attained a (by omega) h21
    by_cases h22 : endStart 15 a ≤ 212
    · exact Fifteen22.attained a (by omega) h22
    by_cases h23 : endStart 15 a ≤ 237
    · exact Fifteen23.attained a (by omega) h23
    by_cases h24 : endStart 15 a ≤ 262
    · exact Fifteen24.attained a (by omega) h24
    by_cases h25 : endStart 15 a ≤ 287
    · exact Fifteen25.attained a (by omega) h25
    by_cases h26 : endStart 15 a ≤ 312
    · exact Fifteen26.attained a (by omega) h26
    by_cases h27 : endStart 15 a ≤ 337
    · exact Fifteen27.attained a (by omega) h27
    by_cases h28 : endStart 15 a ≤ 362
    · exact Fifteen28.attained a (by omega) h28
    by_cases h29 : endStart 15 a ≤ 387
    · exact Fifteen29.attained a (by omega) h29
    by_cases h30 : endStart 15 a ≤ 412
    · exact Fifteen30.attained a (by omega) h30
    by_cases h31 : endStart 15 a ≤ 437
    · exact Fifteen31.attained a (by omega) h31
    by_cases h32 : endStart 15 a ≤ 462
    · exact Fifteen32.attained a (by omega) h32
    by_cases h33 : endStart 15 a ≤ 487
    · exact Fifteen33.attained a (by omega) h33
    by_cases h34 : endStart 15 a ≤ 512
    · exact Fifteen34.attained a (by omega) h34
    by_cases h35 : endStart 15 a ≤ 537
    · exact Fifteen35.attained a (by omega) h35
    by_cases h36 : endStart 15 a ≤ 562
    · exact Fifteen36.attained a (by omega) h36
    by_cases h37 : endStart 15 a ≤ 587
    · exact Fifteen37.attained a (by omega) h37
    by_cases h38 : endStart 15 a ≤ 612
    · exact Fifteen38.attained a (by omega) h38
    by_cases h39 : endStart 15 a ≤ 637
    · exact Fifteen39.attained a (by omega) h39
    exact Fifteen40.attained a (by omega) (by omega)
  unfold fifteenCost
  split
  · obtain ⟨C,hi,_,rfl⟩ := hu
    have := Free.lower _ C hi
    omega
  have pos : 0 < endStart 15 a := by omega
  have lower := staircase_lower (by decide : 3 ≤ 15) pos hu
  rw [folded 15 a] at hu
  have low : 338 ≤ u := by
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
    have ne : u ≠ 338 := by
      rintro rfl
      rw [eq] at hu
      exact OddEdge.exclusion 15 333 176 (by decide) (by decide) (by decide) hu
    omega
  omega
end NumberCube
