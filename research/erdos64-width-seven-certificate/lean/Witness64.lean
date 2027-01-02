import Packed64
namespace Witness64
open Codec64
variable {n : Nat}
structure Raw (n : Nat) where
  live : Fin n → Bool
  edge : Fin n → Fin n → Bool
  ban : Fin n → Fin n → Bool

def graph (g : Raw n) : Graph (Fin n) :=
  ⟨g.live,fun i j => g.edge i j = true,fun i j => g.ban i j = true⟩

def prev (h : n ≤ 126) (p : Fin n → Fin n) (r : Fin n → Fin n → Bool) (j : Fin n) :=
  ((List.finRange n).filter (fun i => decide (i < j) && r (p i) (p j))).map
    (fun i => (⟨i.val,Nat.lt_of_lt_of_le i.isLt h⟩ : Index))

def key (g : Raw n) (h : n ≤ 126) (p : Fin n → Fin n) :=
  encode (List.ofFn fun j => ⟨g.live (p j), prev h p g.edge j,prev h p g.ban j⟩)

def check (g : Raw n) (p q : Fin n → Fin n) (k : List Byte) : Bool :=
  if h : n ≤ 126 then
    decide (∀ i, q (p i) = i ∧ p (q i) = i ∧ g.edge i i = false ∧ g.ban i i = false ∧
       ∀ j, g.edge i j = g.edge j i ∧ g.ban i j = g.ban j i) && decide (key g h p = k)
  else false

theorem dc (P : Prop) (d : Decidable P) : @decide P d = true ↔ P := @decide_eq_true_iff P d

theorem verified (g : Raw n) (p q : Fin n → Fin n) (k : List Byte)
    (ok : check g p q k = true) :
    ∃ a : Layout (graph g), encode a.rows = k := by
  unfold check at ok
  split at ok
  next h =>
    simp only [Bool.and_eq_true,decide_eq_true_eq] at ok
    obtain ⟨good,eq⟩ := ok
    let order : Packed64.Order (graph g) n :=
      ⟨h,p,q,fun i => (good i).1,fun i => (good i).2.1,by
        rintro R (rfl|rfl) x y e
        · exact ((good x).2.2.2.2 y).1.symm.trans e
        · exact ((good x).2.2.2.2 y).2.symm.trans e,by
        rintro R (rfl|rfl) x e
        · exact Bool.false_ne_true ((good x).2.2.1.symm.trans e)
        · exact Bool.false_ne_true ((good x).2.2.2.1.symm.trans e)⟩
    refine ⟨Packed64.layout order,?_⟩
    change encode (List.ofFn (Packed64.row order)) = k
    rw [← eq]
    unfold key
    congr 2
    funext j
    simp [Packed64.row,Packed64.prev,order,graph,prev]
    constructor <;> congr 2 <;> funext i <;> apply Bool.eq_iff_iff.mpr <;> simp <;> apply dc
  next => contradiction

def star : Raw 4 := ⟨fun i => decide (i ≠ 0),fun i j =>
  decide ((i = 0 ∧ j ≠ 0) ∨ (j = 0 ∧ i ≠ 0)),fun _ _ => false⟩
def perm (i : Fin 4) : Fin 4 := i + 1
def inv (i : Fin 4) : Fin 4 := i + 3
theorem first : check star perm inv [1,1,1,0,4,5,6] = true := by decide
theorem damaged : check star perm inv [1,1,1,0,4,5,5] = false := by decide
end Witness64
