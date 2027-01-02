import Link64
import Witness64
namespace Cert64
open Link64 Witness64
-- Each output includes its own number of represented vertices.
abbrev Child := (n : Nat) × Raw n
abbrev Program := Key → List Child
structure Link (n : Nat) where
  dest : Nat
  perm : Fin n → Fin n
  inverse : Fin n → Fin n
abbrev Proofs := Nat → Key → (c : Child) → Link c.1

def generated (run : Program) : Generator := fun k n H =>
  ∃ g : Raw n, (⟨n,g⟩ : Child) ∈ run k ∧ graph g = H

def checkOne (next : List Key) (c : Child) (r : Link c.1) : Bool :=
  if h : r.dest < next.length then check c.2 r.perm r.inverse next[r.dest]
  else false

def accepted (layers : Layers) (run : Program) (cert : Proofs) (i : Nat) :=
  (layers i).all fun k => (run k).all fun c => checkOne (layers (i+1)) c (cert i k c)

theorem coverage (layers : Layers) (run : Program) (cert : Proofs)
    (all : ∀ i, accepted layers run cert i = true) : linked layers (generated run) := by
  intro i k mem n H out
  obtain ⟨g,child,rfl⟩ := out
  have ok := List.all_eq_true.mp (List.all_eq_true.mp (all i) k mem) _ child
  unfold checkOne at ok
  split at ok
  next h =>
    obtain ⟨layout,e⟩ := Witness64.verified _ _ _ _ ok
    exact ⟨⟨_,h⟩,layout,e⟩
  next => contradiction

theorem verified {V : Type} (E : Policy.Rel V) [Fintype V] [Nonempty V]
    (G : Policy.Graph E) (degree : ∀ u, Targets.num (E u) = 3)
    {w n : Nat} (bags : Fin n → Finset V) (d : Bags.Decomp E w n bags)
    (layers : Layers) (run : Program) (cert : Proofs) (last : Nat)
    (init : [] ∈ layers 0) (nt : nonterminal layers)
    (empty : ∀ i, last ≤ i → layers i = [])
    (all : ∀ i, i < last → accepted layers run cert i = true)
    (moves : generates E w layers (generated run)) : ¬ Trace64.avoids E := by
  apply Link64.verified E G degree bags d layers (generated run) init nt _ moves
  apply coverage layers run cert
  intro i
  by_cases h : i < last
  · exact all i h
  · simp [accepted,empty i (by omega)]
end Cert64
