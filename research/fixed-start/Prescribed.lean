import Threshold
import TwoShape
import NoCycle
import TwoWitness
import Overlap

namespace NumberCube
open Finset

/-- Supports attainable at an explicitly prescribed first line sum. -/
def fixedSupport (n : ℕ) (a : ℤ) : Set ℕ :=
  {s | ∃ C : Free.Array3 ℤ n, Free.Distinct C ∧
      univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1) ∧ Free.support C = s}

/-- If the positive interval starts at 3, the six remaining cells could
only form a cycle with label sum 34. The cycle obstruction rules this out. -/
theorem exclude_three (C : Free.Array3 ℤ 2) (hi : Free.Distinct C)
    (hr : univ.image (Free.line C) = Icc (3:ℤ) 14) (hs : Free.support C = 6) : False := by
  have hb (l : Line 2) : 3 ≤ Free.line C l ∧ Free.line C l ≤ 14 := by
    apply mem_Icc.mp
    rw [← hr]
    exact mem_image_of_mem _ (mem_univ l)
  obtain ⟨a,b,c,d,e,f,hp⟩ := two_shape C hi (fun l => by have := hb l; omega) hs
  apply no_cycle_three a b c d e f
  · exact hp.nodup_iff.mpr (List.Nodup.map hi (nodup_toList _))
  · intro x hx
    obtain ⟨l,_,rfl⟩ := List.mem_map.mp (hp.mem_iff.mp hx)
    exact hb l
  · have hsum := hp.sum_eq
    rw [sum_map_toList] at hsum
    have hinj : Set.InjOn (Free.line C) ↑(univ : Finset (Line 2)) := hi.injOn
    have ht : ∑ l, Free.line C l = 102 := by
      have hu : (∑ x ∈ Icc (3:ℤ) 14, x) = 102 := by decide +kernel
      rw [← hr,sum_image hinj] at hu
      exact hu
    rw [ht] at hsum
    simp only [List.sum_cons,List.sum_nil] at hsum
    omega

lemma right_end {C : Free.Array3 ℤ 2} {a : ℤ} (hi : Free.Distinct C)
    (hr : univ.image (Free.line C) = Icc a (a+11)) (hs : Free.support C = 6) :
    a ≤ 2 := by
  have hh := start_limit (s := 6) (a := a) hi
    (by norm_num; convert hr using 2; ring) hs (by decide) (by decide)
  by_contra! h
  have eq : a = 3 := by omega
  subst a
  exact exclude_three C hi hr hs

theorem two_bounds {C : Free.Array3 ℤ 2} {a : ℤ} (hi : Free.Distinct C)
    (hr : univ.image (Free.line C) = Icc a (a+11)) (hs : Free.support C = 6) :
    -13 ≤ a ∧ a ≤ 2 := by
  obtain ⟨D,hd,hv,hc⟩ := reflect_interval hi hr
  rw [show -a = -(a+11)+11 by omega] at hv
  have ht := right_end hd hv (hc.trans hs)
  exact ⟨by omega,right_end hi hr hs⟩

/-- The exact minimum at order two for every signed starting integer. -/
theorem two_minimum (a : ℤ) : IsLeast (fixedSupport 2 a)
    (if -13 ≤ a ∧ a ≤ 2 then 6 else 7) := by
  have eq : a+3*((2:ℕ):ℤ)^2-1 = a+11 := by norm_num; ring
  constructor
  · obtain ⟨C,hi,hr,hs⟩ := two_witness a
    exact ⟨C,hi,by rw [eq]; exact hr,hs⟩
  · rintro _ ⟨C,hi,hr,rfl⟩
    rw [eq] at hr
    have hl := Free.lower 2 C hi
    by_cases hs : Free.support C = 6
    · rw [if_pos (two_bounds hi hr hs),hs]
    split <;> omega

end NumberCube
