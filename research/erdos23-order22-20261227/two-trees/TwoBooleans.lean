import WalkLeaves
import TwoTrees
/-! End-to-end finite interface. Proposers may be arbitrary. Every packed hit is
checked against the current graph, including its labeling. A missing or invalid
hit falls through to the branching checker. -/
namespace TwoBooleans
open BranchCut PrefixTree ProofLeaves WalkLeaves
variable {n : ℕ}

def packed13 (lookup : Graph 13 → Option Core13.Row) (g : Graph 13) : Bool :=
  match lookup g with
  | none => false
  | some r => decide (∀ x y, g x y = Core13.edge r.g x y) && Quick13.good r

def packed14 (lookup : Graph 14 → Option Core14.Row) (g : Graph 14) : Bool :=
  match lookup g with
  | none => false
  | some r => decide (∀ x y, g x y = Core14.edge r.g x y) && Quick14.good r

theorem sound13 (lookup : Graph 13 → Option Core13.Row) (g : Graph 13)
    (ok : packed13 lookup g = true) : TwoTrees.Row13 (rel g) := by
  unfold packed13 at ok
  split at ok
  · contradiction
  · rename_i r _
    obtain ⟨e,h⟩ := Bool.and_eq_true_iff.mp ok
    exact ⟨r,h,fun x y => by rw [rel,of_decide_eq_true e x y]⟩

theorem sound14 (lookup : Graph 14 → Option Core14.Row) (g : Graph 14)
    (ok : packed14 lookup g = true) : TwoTrees.Row14 (rel g) := by
  unfold packed14 at ok
  split at ok
  · contradiction
  · rename_i r _
    obtain ⟨e,h⟩ := Bool.and_eq_true_iff.mp ok
    exact ⟨r,h,fun x y => by rw [rel,of_decide_eq_true e x y]⟩

def audit (a hi : ℕ) (symmetry : ℕ → List (Equiv.Perm (Fin n)))
    (alt : Graph n → Bool) (supply : Edges n → Proposal n) : Bool :=
  walk a (RangeTree.screen 36 hi a symmetry) (fun E => accept alt a E (supply E)) n 0 ∅

theorem remaining (s : ℕ → List (Equiv.Perm (Fin 13)))
    (t : ℕ → List (Equiv.Perm (Fin 14)))
    (left : Graph 13 → Option Core13.Row) (right : Graph 14 → Option Core14.Row)
    (u : Edges 13 → Proposal 13) (v : Edges 14 → Proposal 14)
    (small : audit 8 54 s (packed13 left) u = true)
    (large : audit 7 56 t (packed14 right) v = true) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 :=
  TwoTrees.remaining (checked _ (sound13 left) s u small) (checked _ (sound14 right) t v large)
end TwoBooleans
