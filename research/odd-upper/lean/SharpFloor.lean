import Odd

namespace NumberCube

/-- A common lower bound with the odd-side correction expressed in the original units. -/
def correctedFloor (n : ℕ) (a : ℤ) : ℕ :=
  let N := 3*n^2
  let t := endStart n a
  if t ≤ 0 then N/2
  else max ((N+1)/2 + if N%2 = 1 ∧ 4*t = (N:ℤ)+29 then 1 else 0)
    ((5*n^2+2)/3 - allowance n a)

/-- This lower bound holds even if the entries have arbitrary signs. -/
theorem corrected_floor_lower {n s : ℕ} {a : ℤ} (hn : 3 ≤ n)
    (hs : s ∈ fixedSupport n a) : correctedFloor n a ≤ s := by
  unfold correctedFloor
  dsimp only
  split
  · obtain ⟨C,hi,_,rfl⟩ := hs
    have := Free.lower _ C hi
    omega
  have pos : 0 < endStart n a := by omega
  have lower := staircase_lower hn pos hs
  rw [folded n a] at hs
  have low : (3*n^2+1)/2 ≤ s := by
    obtain ⟨C,hi,hr,rfl⟩ := hs
    have z : ¬ ∃ l, Free.line C l = 0 := by
      rintro ⟨l,hl⟩
      have h := Finset.mem_image_of_mem (Free.line C) (Finset.mem_univ l)
      rw [hr,Finset.mem_Icc] at h
      omega
    have e := Free.charged C hi
    rw [Free.nozero z] at e
    omega
  apply max_le _ (by omega)
  split
  · have large : 9 ≤ n^2 := by simpa using Nat.pow_le_pow_left hn 2
    let q := (3*n^2)/2 - 4
    have hq : 2 ≤ q := by unfold q; omega
    have size : 3*n^2 = 2*q+9 := by unfold q; omega
    have top : 2*endStart n a = (q:ℤ)+19 := by omega
    have hne : s ≠ q+5 := by
      intro h
      rw [h] at hs
      exact OddEdge.exclusion n q _ hq size top hs
    omega
  omega
end NumberCube
