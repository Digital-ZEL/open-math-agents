import Targets
namespace Trace64
open Policy Exchange7 Targets
variable {V : Type} (E : Rel V)

/-- A path with specified final vertex and nonempty vertex list. -/
def path : List V → V → Prop
  | [], _ => False
  | [a], b => a = b
  | a::c::xs, b => E a c ∧ path (c::xs) b

def forbidden (n : Nat) := n = 4 ∨ n = 8 ∨ n = 16 ∨ n = 32

/-- Closing a simple path by one edge produces the indicated cycle.
There is no chordlessness requirement. -/
def avoids := ∀ a b xs, (a::xs).Nodup → path E (a::xs) b →
  E b a → ¬ forbidden (a::xs).length

def old (P : V → Prop) : Rel V := fun x y => E x y ∧ (P x ∨ P y)

theorem actual (P : V → Prop) (p : List V) (b : V) (h : path (old E P) p b) :
    path E p b := by
  induction p with
  | nil => exact h
  | cons x xs ih =>
    cases xs with
    | nil => exact h
    | cons y ys => exact ⟨h.1.1, ih h.2⟩

def tests (P : V → Prop) (v : V) : Prop :=
  (∀ u, target E P v u →
    ¬ ∃ a b c, P a ∧ P b ∧ P c ∧ E u a ∧ E u b ∧ E u c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c) ∧
  (∀ u xs, target E P v u → (v::xs).Nodup → path (old E P) (v::xs) u →
    ¬ forbidden (xs.length + 1)) ∧
  (∀ u t xs, target E P v u → target E P v t → v ∉ u::xs → (u::xs).Nodup →
    path (old E P) (u::xs) t → ¬ forbidden (xs.length + 2))

theorem sound (G : Graph E) (clean : avoids E) (P : V → Prop) (v : V)
    (outside : ¬ P v) : tests E P v := by
  refine ⟨?_,?_,?_⟩
  · rintro u hu ⟨a,b,c,ha,hb,hc,ea,eb,ec,ab,ac,bc⟩
    rcases G.cap ea eb ec (G.sym hu.1) with h|h|h|h|h|h
    · exact ab h
    · exact ac h
    · exact outside (h ▸ ha)
    · exact bc h
    · exact outside (h ▸ hb)
    · exact outside (h ▸ hc)
  · intro u xs hu nd h
    exact clean v u xs nd (actual E P _ _ h) (G.sym hu.1)
  · intro u t xs hu ht miss nd h
    exact clean v t (u::xs) (List.nodup_cons.mpr ⟨miss,nd⟩)
      ⟨hu.1,actual E P _ _ h⟩ (G.sym ht.1)

variable [Fintype V]
def legal (rank : OrderRule V) (w : Nat) : (V → Prop) → Rel V → List V → Prop
  | _, _, [] => True
  | P, B, v::vs => counts E P v w ∧ tests E P v ∧
      ∃ skip, step E P B (rank P B) v skip ∧
        legal rank w (add P v) (bans E P B v skip) vs

theorem lift (G : Graph E) (degree : ∀ x, num (E x) = 3) (clean : avoids E)
    (rank : OrderRule V) (w : Nat) (P : V → Prop) (B : Rel V) (L : List V)
    (r : route E w P L) (f : follows E rank P B L) : legal E rank w P B L := by
  induction L generalizing P B with
  | nil => exact trivial
  | cons v vs ih =>
    obtain ⟨skip,a,tail⟩ := f
    exact ⟨Targets.verified E P v G (degree v) a (now E r.2.2),
      sound E G clean P v r.2.1, skip,a,ih _ _ r.2.2 tail⟩

theorem verified (G : Graph E) (degree : ∀ x, num (E x) = 3) (clean : avoids E)
    (rank : OrderRule V) {w n : Nat} (B : Fin n → Finset V) (d : Bags.Decomp E w n B) :
    ∃ T, route E w (fun _ => False) T ∧
      legal E rank w (fun _ => False) (fun _ _ => False) T := by
  obtain ⟨L,r,f⟩ := Policy.verified E G rank B d
  exact ⟨L,r,lift E G degree clean rank w _ _ L r f⟩
end Trace64
