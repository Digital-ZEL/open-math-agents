import Mathlib
/-! Sufficient two-cut inequality for any extension of a fixed prefix.
An edge is stored once. The arithmetic uses half the symmetric adjacency sum. -/
namespace PrefixCutBudget
open Finset
variable {V : Type} [DecidableEq V]

def price (J S : Finset V) := min (J ∩ S).card (1 + (J \ S).card)
def cost (E : Finset (V × V)) (S : Finset V) :=
  (E.filter fun e => e.1 ∈ S ↔ e.2 ∈ S).card
def independent (J : Finset V) (E : Finset (V × V)) :=
  ∀ e ∈ E, e.1 ∈ J → e.2 ∉ J
def bound (K S T : Finset V) (k : ℕ) :=
  min (K ∩ S).card (1 + (K ∩ T).card + k) +
  min (K ∩ T).card (1 + (K ∩ S).card + k)

theorem capCost {E X : Finset (V × V)} {S : Finset V} {b : ℕ}
    (sub : X ⊆ E) (limit : E.card ≤ b) (cross : ∀ e ∈ X, ¬(e.1 ∈ S ↔ e.2 ∈ S)) :
    cost E S ≤ b - X.card := by
  have h : E.filter (fun e => e.1 ∈ S ↔ e.2 ∈ S) ⊆ E \ X := by
    intro e he
    obtain ⟨hm,hs⟩ := mem_filter.mp he
    exact mem_sdiff.mpr ⟨hm,fun hx => cross e hx hs⟩
  exact (card_le_card h).trans (by rw [card_sdiff_of_subset sub]; omega)

theorem capPrice (J S T : Finset V) (k : ℕ) (late : (J \ (S ∪ T)).card ≤ k) :
    price J S ≤ min (J ∩ S).card (1 + (J ∩ T).card + k) := by
  have h : J \ S ⊆ (J ∩ T) ∪ (J \ (S ∪ T)) := by
    intro x hx
    obtain ⟨hj,hs⟩ := mem_sdiff.mp hx
    by_cases ht : x ∈ T
    · exact mem_union_left _ (mem_inter.mpr ⟨hj,ht⟩)
    · exact mem_union_right _ (mem_sdiff.mpr ⟨hj,fun h => (mem_union.mp h).elim hs ht⟩)
  have u := (card_le_card h).trans (card_union_le _ _)
  unfold price
  omega

theorem sufficient (P E X : Finset (V × V)) (S T J : Finset V) (a b k v : ℕ)
    (old : P ⊆ E) (fixed : X ⊆ P) (limit : E.card ≤ b)
    (xs : ∀ e ∈ X, ¬(e.1 ∈ S ↔ e.2 ∈ S))
    (xt : ∀ e ∈ X, ¬(e.1 ∈ T ↔ e.2 ∈ T))
    (prior : ∀ K ⊆ S ∪ T, independent K P → bound K S T k ≤ v)
    (margin : 2 * (b - X.card) + a * v < 36)
    (late : (J \ (S ∪ T)).card ≤ k) (free : independent J E) :
    cost E S + cost E T + a * (price J S + price J T) < 36 := by
  have h := prior (J ∩ (S ∪ T)) (inter_subset_right) (by
    intro e he h1 h2
    exact free e (old he) (mem_inter.mp h1).1 (mem_inter.mp h2).1)
  have eqS : J ∩ (S ∪ T) ∩ S = J ∩ S := by ext; simp
  have eqT : J ∩ (S ∪ T) ∩ T = J ∩ T := by ext; simp
  unfold bound at h
  rw [eqS,eqT] at h
  have hs := capPrice J S T k late
  have ht := capPrice J T S k (by rw [union_comm]; exact late)
  have fee := Nat.mul_le_mul_left a ((Nat.add_le_add hs ht).trans h)
  have s := capCost (Subset.trans fixed old) limit xs
  have t := capCost (Subset.trans fixed old) limit xt
  omega
end PrefixCutBudget
