import PrefixCutBudget
/-! The first proposed weights can fail when two earlier edges are omitted from the record. -/
namespace LateControl
open Finset PrefixCutBudget
abbrev V := Fin 13
def left : Finset V := {1,2,3,4,5}
def right : Finset V := {0,6,7,8,9,10}
def recorded : Finset (V × V) := ({0,6,7,8,9} : Finset V) ×ˢ left
def graph : Finset (V × V) := insert (0,10) (insert (6,10) recorded)
def witness : Finset V := {0,6,7,8,9,11,12}
def adj (i j : V) := (i,j) ∈ graph ∨ (j,i) ∈ graph
instance (i j : V) : Decidable (adj i j) := by unfold adj; infer_instance
set_option maxHeartbeats 5000000
theorem boundary :
    recorded ⊂ graph ∧ graph.card = 27 ∧
    (∀ i : V, ¬ adj i i) ∧
    (∀ i : V, (univ.filter (adj i)).card < 8) ∧
    (∀ i j k : V, adj i j → adj i k → ¬ adj j k) ∧
    (∀ i ∈ witness, ∀ j ∈ witness, ¬ adj i j) ∧
    cost graph left + 2 * cost graph right +
      8 * (price witness left + 2 * price witness right) = 54 := by decide +kernel
end LateControl
