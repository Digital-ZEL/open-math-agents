import Twelve
import Distinct
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Algebra.BigOperators.Ring.Finset

/- Minimize support even among signed cubes, with no interval condition on
competitors. The optimum is attained with nonnegative entries and sums
from 0 to 3n²−1. -/
namespace NumberCube.Free
open Finset
variable {n : ℕ}

def lift (C : NumberCube.Box n) : Array3 ℤ n := fun x y z => C x y z

lemma lift_line (C : NumberCube.Box n) (l : Line n) :
    line (lift C) l = (NumberCube.line C l : ℤ) := by
  unfold line NumberCube.line lift
  split_ifs <;> simp

lemma lift_support (C : NumberCube.Box n) :
    support (lift C) = NumberCube.support C := by
  simp [support,NumberCube.support,lift,live,NumberCube.live]

def Achieves (n s : ℕ) : Prop :=
  (∃ C : Array3 ℤ n, (∀ x y z, 0 ≤ C x y z) ∧ support C = s ∧ Distinct C ∧
    ∃ e : Fin (3*n^2) ≃ Line n, ∀ k, line C (e k) = (k.val : ℤ)) ∧
  (∀ C : Array3 ℤ n, Distinct C → s ≤ support C)

theorem signed_minima (n : ℕ) (hl : 2 ≤ n) (hu : n ≤ 12) :
    Achieves n (if n = 3 then 14 else (6*n^2+1)/4) := by
  obtain ⟨⟨C,hC,hs⟩,_⟩ := NumberCube.to_twelve n hl hu
  have hinj := NumberCube.distinct hC
  obtain ⟨e,he⟩ := hC
  refine ⟨⟨lift C,?_,(lift_support C).trans hs,?_,e,?_⟩,min_support n⟩
  · intro x y z
    exact Int.natCast_nonneg _
  · intro a b hab
    rw [lift_line,lift_line] at hab
    exact hinj (by exact_mod_cast hab)
  · intro k
    rw [lift_line,he]

end NumberCube.Free
