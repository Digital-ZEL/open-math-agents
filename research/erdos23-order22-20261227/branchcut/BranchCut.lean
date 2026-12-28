import MaxCert
/-! A checked upper bound on the fee of every independent subset of U. -/
namespace BranchCut
open BaseCut Finset
variable {n : ℕ}
abbrev Graph (n : ℕ) := Fin n → Fin n → Bool
def rel (g : Graph n) : Matrix n := fun x y => g x y = true
def hot (g : Graph n) (U : Part n) :=
  U.filter fun x => ∃ y ∈ U, g x y = true

def check (g : Graph n) (ok : Part n → Bool) : ℕ → Part n → Bool
  | 0, U => ok U
  | k+1, U =>
    if ok U then true
    else if h : (hot g U).Nonempty then
      let x := (hot g U).min' h
      check g ok k (U.erase x) && check g ok k (U.filter fun y => g x y = false)
    else false

theorem bound (g : Graph n) (ok : Part n → Bool)
    (down : ∀ J U, J ⊆ U → ok U = true → ok J = true)
    (k : ℕ) (U : Part n) (pass : check g ok k U = true)
    (J : Part n) (sub : J ⊆ U) (ind : free (rel g) J) : ok J = true := by
  induction k generalizing U with
  | zero => exact down J U sub pass
  | succ k ih =>
    rw [check] at pass
    split at pass
    · exact down J U sub (by assumption)
    split at pass
    · rename_i h
      let x := (hot g U).min' h
      obtain ⟨l,r⟩ := Bool.and_eq_true _ _ |>.mp pass
      by_cases hx : x ∈ J
      · apply ih _ r
        intro y hy
        exact mem_filter.mpr ⟨sub hy, Bool.eq_false_iff.mpr (ind x hx y hy)⟩
      · apply ih _ l
        exact fun y hy => mem_erase.mpr ⟨by rintro rfl; exact hx hy, sub hy⟩
    · contradiction

def loss (g : Graph n) (S : Part n) :=
  ∑ x, ∑ y, if g x y = true ∧ (x ∈ S ↔ y ∈ S) then 1 else (0 : ℕ)
lemma loss_eq (g : Graph n) (S : Part n) : loss g S = cost (rel g) S := by
  unfold loss cost rel
  congr 1
  funext x
  congr 1
  funext y
  split <;> rfl

def fee (a : ℕ) (C : Finset (Part n)) (w : Part n → ℕ) (J : Part n) :=
  ∑ S ∈ C, w S * (a * (2 * price J S))

def test (g : Graph n) (a : ℕ) (C : Finset (Part n)) (w : Part n → ℕ) :=
  let fixed := ∑ S ∈ C, w S * loss g S
  let cap := ∑ S ∈ C, w S * 36
  check g (fun J => decide (fixed + fee a C w J < cap)) n univ

theorem sound (g : Graph n) (a : ℕ) (C : Finset (Part n)) (w : Part n → ℕ)
    (pass : test g a C w = true) : Weights (rel g) a := by
  refine ⟨C,w,?_⟩
  intro J h
  unfold test at pass
  dsimp only at pass
  have d := bound g _ ?_ n univ pass J (subset_univ _) h
  · simp only [decide_eq_true_eq,loss_eq] at d
    simp only [Nat.mul_add,sum_add_distrib]
    exact d
  · intro K U sub
    simp only [decide_eq_true_eq]
    intro hu
    refine lt_of_le_of_lt (Nat.add_le_add_left ?_ _) hu
    exact sum_le_sum fun S _ => Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _
      (Nat.mul_le_mul_left _ (BaseCut.mono sub S)))
end BranchCut
