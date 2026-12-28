import Odd
import Seventeen1
import Seventeen2
import Seventeen3
import Seventeen4
import Seventeen5
import Seventeen6
import Seventeen7
import Seventeen8
import Seventeen9
import Seventeen10
import Seventeen11
import Seventeen12
import Seventeen13
import Seventeen14
import Seventeen15
import Seventeen16
import Seventeen17
import Seventeen18
import Seventeen19
import Seventeen20
import Seventeen21
import Seventeen22
import Seventeen23
import Seventeen24
import Seventeen25
import Seventeen26
import Seventeen27
import Seventeen28
import Seventeen29
import Seventeen30
import Seventeen31
import Seventeen32
import Seventeen33
import Seventeen34
import Seventeen35
import Seventeen36
import Seventeen37
import Seventeen38
import Seventeen39
import Seventeen40
import Seventeen41
import Seventeen42
import Seventeen43
import Seventeen44
import Seventeen45
import Seventeen46
import Seventeen47
import Seventeen48
import Seventeen49
import Seventeen50
import Seventeen51
import Seventeen52
import Seventeen53
import Seventeen54
import Seventeen55
import Seventeen56
import Seventeen57
import Seventeen58
import Seventeen59
import Seventeen60
import Seventeen61
import Seventeen62
import Seventeen63
import Seventeen64
import Seventeen65
import Seventeen66
import Seventeen67
import Seventeen68
import Seventeen69
import Seventeen70
import Seventeen71
import Seventeen72
import Seventeen73
import Seventeen74
import Seventeen75
import Seventeen76

namespace NumberCube
def seventeenCost (a : ℤ) : ℕ :=
  if endStart 17 a ≤ 0 then 433 else if endStart 17 a = 224 then 435
  else max 434 (482 - allowance 17 a)

/-- Exact minimum support at every integer first sum on side seventeen. -/
theorem seventeen_all (a : ℤ) : IsLeast (fixedSupport 17 a) (seventeenCost a) := by
  by_cases far : 859 ≤ endStart 17 a
  · have val : allowance 17 a = 0 := by norm_num [allowance]; omega
    have eq : seventeenCost a = 482 := by unfold seventeenCost; split_ifs <;> omega
    rw [eq]
    exact tail_minimum 17 (by decide) a (by norm_num; omega)
  refine ⟨?_,fun u hu => ?_⟩
  · have lo : -433 ≤ endStart 17 a := by norm_num [endStart]; omega
    by_cases h1 : endStart 17 a ≤ -417
    · exact Seventeen1.attained a (by omega) h1
    by_cases h2 : endStart 17 a ≤ -400
    · exact Seventeen2.attained a (by omega) h2
    by_cases h3 : endStart 17 a ≤ -383
    · exact Seventeen3.attained a (by omega) h3
    by_cases h4 : endStart 17 a ≤ -366
    · exact Seventeen4.attained a (by omega) h4
    by_cases h5 : endStart 17 a ≤ -349
    · exact Seventeen5.attained a (by omega) h5
    by_cases h6 : endStart 17 a ≤ -332
    · exact Seventeen6.attained a (by omega) h6
    by_cases h7 : endStart 17 a ≤ -315
    · exact Seventeen7.attained a (by omega) h7
    by_cases h8 : endStart 17 a ≤ -298
    · exact Seventeen8.attained a (by omega) h8
    by_cases h9 : endStart 17 a ≤ -281
    · exact Seventeen9.attained a (by omega) h9
    by_cases h10 : endStart 17 a ≤ -264
    · exact Seventeen10.attained a (by omega) h10
    by_cases h11 : endStart 17 a ≤ -247
    · exact Seventeen11.attained a (by omega) h11
    by_cases h12 : endStart 17 a ≤ -230
    · exact Seventeen12.attained a (by omega) h12
    by_cases h13 : endStart 17 a ≤ -213
    · exact Seventeen13.attained a (by omega) h13
    by_cases h14 : endStart 17 a ≤ -196
    · exact Seventeen14.attained a (by omega) h14
    by_cases h15 : endStart 17 a ≤ -179
    · exact Seventeen15.attained a (by omega) h15
    by_cases h16 : endStart 17 a ≤ -162
    · exact Seventeen16.attained a (by omega) h16
    by_cases h17 : endStart 17 a ≤ -145
    · exact Seventeen17.attained a (by omega) h17
    by_cases h18 : endStart 17 a ≤ -128
    · exact Seventeen18.attained a (by omega) h18
    by_cases h19 : endStart 17 a ≤ -111
    · exact Seventeen19.attained a (by omega) h19
    by_cases h20 : endStart 17 a ≤ -94
    · exact Seventeen20.attained a (by omega) h20
    by_cases h21 : endStart 17 a ≤ -77
    · exact Seventeen21.attained a (by omega) h21
    by_cases h22 : endStart 17 a ≤ -60
    · exact Seventeen22.attained a (by omega) h22
    by_cases h23 : endStart 17 a ≤ -43
    · exact Seventeen23.attained a (by omega) h23
    by_cases h24 : endStart 17 a ≤ -26
    · exact Seventeen24.attained a (by omega) h24
    by_cases h25 : endStart 17 a ≤ -9
    · exact Seventeen25.attained a (by omega) h25
    by_cases h26 : endStart 17 a ≤ 8
    · exact Seventeen26.attained a (by omega) h26
    by_cases h27 : endStart 17 a ≤ 25
    · exact Seventeen27.attained a (by omega) h27
    by_cases h28 : endStart 17 a ≤ 42
    · exact Seventeen28.attained a (by omega) h28
    by_cases h29 : endStart 17 a ≤ 59
    · exact Seventeen29.attained a (by omega) h29
    by_cases h30 : endStart 17 a ≤ 76
    · exact Seventeen30.attained a (by omega) h30
    by_cases h31 : endStart 17 a ≤ 93
    · exact Seventeen31.attained a (by omega) h31
    by_cases h32 : endStart 17 a ≤ 110
    · exact Seventeen32.attained a (by omega) h32
    by_cases h33 : endStart 17 a ≤ 127
    · exact Seventeen33.attained a (by omega) h33
    by_cases h34 : endStart 17 a ≤ 144
    · exact Seventeen34.attained a (by omega) h34
    by_cases h35 : endStart 17 a ≤ 161
    · exact Seventeen35.attained a (by omega) h35
    by_cases h36 : endStart 17 a ≤ 178
    · exact Seventeen36.attained a (by omega) h36
    by_cases h37 : endStart 17 a ≤ 195
    · exact Seventeen37.attained a (by omega) h37
    by_cases h38 : endStart 17 a ≤ 212
    · exact Seventeen38.attained a (by omega) h38
    by_cases h39 : endStart 17 a ≤ 229
    · exact Seventeen39.attained a (by omega) h39
    by_cases h40 : endStart 17 a ≤ 246
    · exact Seventeen40.attained a (by omega) h40
    by_cases h41 : endStart 17 a ≤ 263
    · exact Seventeen41.attained a (by omega) h41
    by_cases h42 : endStart 17 a ≤ 280
    · exact Seventeen42.attained a (by omega) h42
    by_cases h43 : endStart 17 a ≤ 297
    · exact Seventeen43.attained a (by omega) h43
    by_cases h44 : endStart 17 a ≤ 314
    · exact Seventeen44.attained a (by omega) h44
    by_cases h45 : endStart 17 a ≤ 331
    · exact Seventeen45.attained a (by omega) h45
    by_cases h46 : endStart 17 a ≤ 348
    · exact Seventeen46.attained a (by omega) h46
    by_cases h47 : endStart 17 a ≤ 365
    · exact Seventeen47.attained a (by omega) h47
    by_cases h48 : endStart 17 a ≤ 382
    · exact Seventeen48.attained a (by omega) h48
    by_cases h49 : endStart 17 a ≤ 399
    · exact Seventeen49.attained a (by omega) h49
    by_cases h50 : endStart 17 a ≤ 416
    · exact Seventeen50.attained a (by omega) h50
    by_cases h51 : endStart 17 a ≤ 433
    · exact Seventeen51.attained a (by omega) h51
    by_cases h52 : endStart 17 a ≤ 450
    · exact Seventeen52.attained a (by omega) h52
    by_cases h53 : endStart 17 a ≤ 467
    · exact Seventeen53.attained a (by omega) h53
    by_cases h54 : endStart 17 a ≤ 484
    · exact Seventeen54.attained a (by omega) h54
    by_cases h55 : endStart 17 a ≤ 501
    · exact Seventeen55.attained a (by omega) h55
    by_cases h56 : endStart 17 a ≤ 518
    · exact Seventeen56.attained a (by omega) h56
    by_cases h57 : endStart 17 a ≤ 535
    · exact Seventeen57.attained a (by omega) h57
    by_cases h58 : endStart 17 a ≤ 552
    · exact Seventeen58.attained a (by omega) h58
    by_cases h59 : endStart 17 a ≤ 569
    · exact Seventeen59.attained a (by omega) h59
    by_cases h60 : endStart 17 a ≤ 586
    · exact Seventeen60.attained a (by omega) h60
    by_cases h61 : endStart 17 a ≤ 603
    · exact Seventeen61.attained a (by omega) h61
    by_cases h62 : endStart 17 a ≤ 620
    · exact Seventeen62.attained a (by omega) h62
    by_cases h63 : endStart 17 a ≤ 637
    · exact Seventeen63.attained a (by omega) h63
    by_cases h64 : endStart 17 a ≤ 654
    · exact Seventeen64.attained a (by omega) h64
    by_cases h65 : endStart 17 a ≤ 671
    · exact Seventeen65.attained a (by omega) h65
    by_cases h66 : endStart 17 a ≤ 688
    · exact Seventeen66.attained a (by omega) h66
    by_cases h67 : endStart 17 a ≤ 705
    · exact Seventeen67.attained a (by omega) h67
    by_cases h68 : endStart 17 a ≤ 722
    · exact Seventeen68.attained a (by omega) h68
    by_cases h69 : endStart 17 a ≤ 739
    · exact Seventeen69.attained a (by omega) h69
    by_cases h70 : endStart 17 a ≤ 756
    · exact Seventeen70.attained a (by omega) h70
    by_cases h71 : endStart 17 a ≤ 773
    · exact Seventeen71.attained a (by omega) h71
    by_cases h72 : endStart 17 a ≤ 790
    · exact Seventeen72.attained a (by omega) h72
    by_cases h73 : endStart 17 a ≤ 807
    · exact Seventeen73.attained a (by omega) h73
    by_cases h74 : endStart 17 a ≤ 824
    · exact Seventeen74.attained a (by omega) h74
    by_cases h75 : endStart 17 a ≤ 841
    · exact Seventeen75.attained a (by omega) h75
    exact Seventeen76.attained a (by omega) (by omega)
  unfold seventeenCost
  split
  · obtain ⟨C,hi,_,rfl⟩ := hu
    have := Free.lower _ C hi
    omega
  have pos : 0 < endStart 17 a := by omega
  have lower := staircase_lower (by decide : 3 ≤ 17) pos hu
  rw [folded 17 a] at hu
  have low : 434 ≤ u := by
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
    have ne : u ≠ 434 := by
      rintro rfl
      rw [eq] at hu
      exact OddEdge.exclusion 17 429 224 (by decide) (by decide) (by decide) hu
    omega
  omega
end NumberCube
