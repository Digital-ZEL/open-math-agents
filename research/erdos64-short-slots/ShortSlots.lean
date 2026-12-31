import Std
namespace ShortSlots

-- At a star with a two-step access, h is its hub.
-- The guard for a different slot only needs to inspect length three.
def Guard (S : Nat → Nat → Prop) (D : Nat → Nat → Prop) (h : Nat) :=
  ∀ b, S 3 b → ¬ D h b

def SameMask (S T : Nat → Nat → Prop) :=
  ∀ i, 2 ≤ i → i ≤ 6 → ((∃ b, S i b) ↔ (∃ b, T i b))

def SafePair (S T : Nat → Nat → Prop) :=
  ∀ i j a b, S i a → T j b → i+j ≠ 4 ∧ i+j ≠ 8

theorem certificate :
    (∀ k g : Nat, 3528*(g-1) ≤ 2180*k+1 →
      (k ≤ 37 → g < 24) ∧ (k ≤ 76 → g < 48)) ∧
    (∀ S T U V D : Nat → Nat → Prop, ∀ h i j a b : Nat,
      SafePair S T → SameMask S U → SameMask T V →
      (U 2 a → a = h) → Guard V D h →
      U i a → V j b → 2 ≤ i → i ≤ j → i+j ≤ 8 →
      i+j ≠ 4 ∧ i+j ≠ 8 ∧
      (∀ r : Nat, 3 ≤ r → i+j+r = 8 → r = 3 ∧ ¬D a b)) := by
  constructor
  · intro k g bound
    omega
  · intro S T U V D h i j a b safe left right two guard ui vj lo ord hi
    obtain ⟨x,hx⟩ := (left i lo (by omega)).mpr ⟨a,ui⟩
    obtain ⟨y,hy⟩ := (right j (by omega) (by omega)).mpr ⟨b,vj⟩
    obtain ⟨h4,h8⟩ := safe i j x y hx hy
    refine ⟨h4,h8,?_⟩
    intro r low total
    have ei : i = 2 := by omega
    have ej : j = 3 := by omega
    subst i
    subst j
    rw [two ui]
    exact ⟨by omega, guard b vj⟩
end ShortSlots
