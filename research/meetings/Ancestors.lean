import Merge

namespace NextSquare
open Function

def oddCandidate (z : ℕ) := z - (Nat.sqrt (z/2)+1)^2

def parents (z : ℕ) : List ℕ :=
  [2*z] ++ if f (oddCandidate z) = z then [oddCandidate z] else []

theorem parent_spec (z y : ℕ) : y ∈ parents z ↔ f y = z := by
  have twice : f (2*z) = z := by rw [f,if_pos (by omega)]; omega
  unfold parents
  rw [List.mem_append]
  constructor
  · rintro (h|h)
    · rw [List.mem_singleton] at h
      rwa [h]
    · split at h
      · rw [List.mem_singleton] at h
        rwa [h]
      · simp at h
  intro eq
  by_cases even : y%2 = 0
  · left
    rw [f,if_pos even] at eq
    rw [List.mem_singleton]
    omega
  right
  rw [f,if_neg even] at eq
  have lo := Nat.sqrt_le' y
  have hi : y < (Nat.sqrt y+1)^2 := Nat.lt_succ_sqrt' y
  have root : Nat.sqrt (z/2) = Nat.sqrt y := by
    apply Nat.le_antisymm
    · have hh : Nat.sqrt (z/2) < Nat.sqrt y + 1 := Nat.sqrt_lt'.mpr (by omega)
      omega
    · exact Nat.sqrt_le_sqrt (by omega)
  have cand : oddCandidate z = y := by unfold oddCandidate; rw [root]; omega
  rw [cand,if_pos (by rwa [f,if_neg even])]
  exact List.mem_singleton.mpr rfl

def ancestors : ℕ → ℕ → List ℕ
  | 0, z => [z]
  | d+1, z => z :: (parents z).flatMap (ancestors d)

theorem ancestor_spec (d z y : ℕ) :
    y ∈ ancestors d z ↔ ∃ j ≤ d, f^[j] y = z := by
  induction d generalizing z with
  | zero => simp [ancestors]
  | succ d ih =>
    rw [ancestors,List.mem_cons,List.mem_flatMap]
    constructor
    · rintro (rfl|⟨w,hw,h⟩)
      · exact ⟨0,by omega,rfl⟩
      obtain ⟨j,hj,eq⟩ := (ih w).mp h
      exact ⟨j+1,by omega,by rw [iterate_succ_apply',eq,(parent_spec z w).mp hw]⟩
    · rintro ⟨j,hj,eq⟩
      cases j with
      | zero => exact Or.inl eq
      | succ j =>
        rw [iterate_succ_apply'] at eq
        exact Or.inr ⟨_,(parent_spec _ _).mpr eq,(ih _).mpr ⟨j,by omega,rfl⟩⟩

def hit (d x : ℕ) : Bool :=
  (List.range (d+1)).any fun i =>
    (ancestors d (f^[i] x)).any fun y => decide
      ((0 < y ∧ y < (Nat.sqrt x)^2) ∨ (x < y ∧ y < (Nat.sqrt x+2)^2))

theorem hit_spec (d x : ℕ) : hit d x = true ↔ meets d x := by
  simp only [hit,List.any_eq_true,List.mem_range,ancestor_spec,decide_eq_true_eq]
  constructor
  · rintro ⟨i,hi,y,⟨j,hj,eq⟩,hy⟩
    exact ⟨y,i,j,hy,by omega,hj,eq.symm⟩
  · rintro ⟨y,i,j,hy,hi,hj,eq⟩
    exact ⟨i,by omega,y,⟨j,hj,eq.symm⟩,hy⟩

end NextSquare
