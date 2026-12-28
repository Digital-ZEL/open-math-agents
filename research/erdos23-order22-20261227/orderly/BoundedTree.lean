import Canonical22
import Capacity
/-! The only graph checks here are on terminal records of the capacity-pruned trees. -/
namespace BoundedTree
open Orderly BaseCut PrefixTree Canonical22
def Leaves {n : ℕ} (a : ℕ) (tests : ℕ → List (Equiv.Perm (Fin n))) (D : Matrix n → Prop) :=
  ∀ E ∈ enumerate a (screen a tests) n, Input (adj E) a → ∃ p, D (act (adj E) p)

theorem verify {n a : ℕ} {tests : ℕ → List (Equiv.Perm (Fin n))} {D : Matrix n → Prop}
    (ok : Leaves a tests D) : Verify a D := by
  intro H d
  have claim := ok _ (screened d tests)
  rw [full d.1] at claim
  exact claim d.1

theorem remaining {s : ℕ → List (Equiv.Perm (Fin 13))}
    {t : ℕ → List (Equiv.Perm (Fin 14))}
    (small : Leaves 8 s Single13) (large : Leaves 7 t Single14)
    (reg : CutSeven27.Regular) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 :=
  Canonical22.remaining (verify small) (verify large) reg
end BoundedTree
