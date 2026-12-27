import Glue
import CrossingDefs

namespace NumberCube.Geometry
open Joining
/-- One common symbol, and pairs from the center and the r clusters. -/
abbrev Alphabet (r k : ℕ) := Option (PairIx r k × Fin 2)

variable {r b k : ℕ}

def halfBit (i : ℕ) : Fin 2 := ⟨i%2,by omega⟩

def middle (r : ℕ) {b : ℕ} (i : Fin (2*b+5)) : Alphabet r (b+2) :=
  if h : i.val < 2*b+4 then some (.inl ⟨i.val/2,by omega⟩,halfBit i.val) else none

def outside (k : ℕ) (t : Fin r) (i : Fin 13) : Alphabet r k :=
  if h : i.val < 12 then some (.inr ⟨t.val+r*(i.val/2),by
    have h1 := Nat.mul_le_mul_left r (show i.val/2+1 ≤ 6 by omega)
    rw [Nat.mul_add,Nat.mul_one,Nat.mul_comm r 6] at h1
    omega⟩,halfBit i.val) else none

theorem mid_inj : Function.Injective (middle r (b := b)) := by
  intro i j he
  unfold middle at he
  split_ifs at he <;> simp [halfBit,Fin.ext_iff] at he <;> apply Fin.ext <;> omega

theorem out_inj (k : ℕ) (t : Fin r) : Function.Injective (outside k t) := by
  intro i j he
  have hr : 0 < r := Nat.zero_lt_of_lt t.isLt
  unfold outside at he
  split_ifs at he <;> simp [halfBit,Fin.ext_iff] at he
  · have hh := he.1.resolve_right (by omega)
    apply Fin.ext
    omega
  · apply Fin.ext
    omega

/-- A pair of fixed coordinates is local to the center or to a single cluster.
The common symbol is compatible with every piece. -/
def belongs (g : Option ℕ) : Alphabet r k → Prop
  | none => True
  | some (.inl _,_) => g = none
  | some (.inr i,_) => g = some (i.val%r)

def localPair (g : Option ℕ) (p : Alphabet r k × Alphabet r k) : Prop :=
  belongs g p.1 ∧ belongs g p.2

theorem home_unique {x : Alphabet r k} {g h : Option ℕ}
    (a : belongs g x) (b : belongs h x) (hx : x ≠ none) : g = h := by
  rcases x with _|⟨i,c⟩
  · contradiction
  cases i <;> exact a.trans b.symm

theorem local_unique {p : Alphabet r k × Alphabet r k} {g h : Option ℕ}
    (a : localPair g p) (b : localPair h p) (hp : p ≠ (none,none)) : g = h := by
  by_cases h1 : p.1 = none
  · exact home_unique a.2 b.2 (fun e => hp (Prod.ext h1 e))
  · exact home_unique a.1 b.1 h1

theorem mid_home (r : ℕ) (i : Fin (2*b+5)) : belongs none (middle r i) := by
  unfold middle
  split <;> simp [belongs]

theorem out_home (k : ℕ) (t : Fin r) (i : Fin 13) :
    belongs (some t.val) (outside k t i) := by
  unfold outside
  split <;> simp [belongs,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt t.isLt]

theorem same_home {U : Type} (f : U → Alphabet r k) (g : Option ℕ)
    (hh : ∀ i, belongs g (f i)) (p : Pt U) (d : Fin 3) :
    localPair g (pr d (act f f f p)) := by
  rw [act_proj]
  exact ⟨hh _,hh _⟩

theorem out_nonempty (k : ℕ) (t : Fin r) (p : Pt (Fin 13)) (d : Fin 3)
    (hp : pr d p ≠ (12,12)) :
    pr d (act (outside k t) (outside k t) (outside k t) p) ≠ (none,none) := by
  rw [act_proj]
  have h : outside k t 12 = none := by simp [outside]
  intro he
  apply hp
  exact Prod.ext (out_inj k t ((congrArg Prod.fst he).trans h.symm))
    (out_inj k t ((congrArg Prod.snd he).trans h.symm))

def spoke (i : PairIx r k) (x : Fin 2) : Alphabet r k := some (i,x)

theorem spoke_inj (i : PairIx r k) : Function.Injective (spoke i) := by
  intro x y h
  simpa [spoke] using h

theorem cross_local {i j : PairIx r k} (hc : Cross i j) (a b : Fin 2) (g : Option ℕ) :
    ¬localPair g (spoke i a, spoke j b) := by
  rcases i with i|i <;> rcases j with j|j <;>
    simp [Cross,localPair,spoke,belongs] at * <;> grind

end NumberCube.Geometry
