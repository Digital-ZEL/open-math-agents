import PoolLinks
/-! The graph with edge 01 maps to the graph with edge 02. Inverting this
particular permutation instead gives the graph with edge 12. -/
namespace LinkControl
open PoolLinks PrefixTree
def target : Edges 3 := {(1,0)}
def representative : Edges 3 := {(2,0)}
def cycle : Equiv.Perm (Fin 3) :=
  (Equiv.swap 0 1).trans (Equiv.swap 0 2)
theorem orientation :
    cycle 0 = 1 ∧ cycle 1 = 2 ∧ cycle 2 = 0 ∧
    valid {representative} target (representative,cycle) = true ∧
    valid {representative} target (representative,cycle.symm) = false ∧
    valid {representative} representative (representative,Equiv.refl _) = true := by
  decide +kernel
end LinkControl
