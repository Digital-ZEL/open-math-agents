import Group00
import Group01
import Group02
import Group03
import Group04
import Group05
import Group06
import Group07
import Group08
import Group09
import Group10
import Group11
import Group12
import Group13
import Group14
import Group15
import Group16
import Group17
import Group18
import Group19
import Group20
import Group21
import Group22
import Group23
import Group24
import Group25
import Group26
import Group27
import Group28
import Group29
import Group30
import Group31
/-! Assemble the checked rows, certifying distinct masks by a linear scan. -/
namespace Census79
set_option maxRecDepth 50000
set_option maxHeartbeats 90000000
def rows : List (Nat × Core13.Row) := [
Group00.rows,
Group01.rows,
Group02.rows,
Group03.rows,
Group04.rows,
Group05.rows,
Group06.rows,
Group07.rows,
Group08.rows,
Group09.rows,
Group10.rows,
Group11.rows,
Group12.rows,
Group13.rows,
Group14.rows,
Group15.rows,
Group16.rows,
Group17.rows,
Group18.rows,
Group19.rows,
Group20.rows,
Group21.rows,
Group22.rows,
Group23.rows,
Group24.rows,
Group25.rows,
Group26.rows,
Group27.rows,
Group28.rows,
Group29.rows,
Group30.rows,
Group31.rows].flatten

def increasing : Nat → List Nat → Bool
  | _, [] => true
  | lo, x::xs => decide (lo ≤ x) && increasing (x+1) xs

theorem ordered {xs : List Nat} {lo : Nat} (h : increasing lo xs = true) :
    (∀ x ∈ xs, lo ≤ x) ∧ xs.Nodup := by
  induction xs generalizing lo with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨le,rest⟩ := Bool.and_eq_true_iff.mp h
    have bound := of_decide_eq_true le
    obtain ⟨lower,nd⟩ := ih rest
    constructor
    · intro y hy
      rcases List.mem_cons.mp hy with rfl|mem
      · exact bound
      exact Nat.le_trans bound (Nat.le_of_succ_le (lower y mem))
    · exact List.nodup_cons.mpr ⟨fun mem => Nat.not_succ_le_self x (lower x mem),nd⟩

theorem verified : rows.length = 3045 ∧ (rows.map Prod.fst).Nodup ∧
    rows.all Aligned.valid = true := by
  refine ⟨?_,(ordered (lo := 0) ?_).2,?_⟩
  · decide +kernel
  · decide +kernel
  · simp only [rows,List.all_flatten,List.all_cons,List.all_nil,
      Group00.checked,
      Group01.checked,
      Group02.checked,
      Group03.checked,
      Group04.checked,
      Group05.checked,
      Group06.checked,
      Group07.checked,
      Group08.checked,
      Group09.checked,
      Group10.checked,
      Group11.checked,
      Group12.checked,
      Group13.checked,
      Group14.checked,
      Group15.checked,
      Group16.checked,
      Group17.checked,
      Group18.checked,
      Group19.checked,
      Group20.checked,
      Group21.checked,
      Group22.checked,
      Group23.checked,
      Group24.checked,
      Group25.checked,
      Group26.checked,
      Group27.checked,
      Group28.checked,
      Group29.checked,
      Group30.checked,
      Group31.checked,Bool.true_and]
end Census79
