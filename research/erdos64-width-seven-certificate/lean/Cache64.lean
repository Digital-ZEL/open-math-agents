import Successor64
namespace Cache64
open Policy Exchange7 Trace64 Filters64 Targets Successor64
variable {V : Type} (E : Rel V)

-- A history for a single fixed revealed graph and exclusion context.
-- A row write, a symmetric exact hit, a one-way exact hit, or deletion.
inductive History (off : Nat) (avoid : V → Prop) : Rel V → Prop
| empty : History off avoid (fun _ _ => False)
| row {C : Rel V} {u : V} {A R : V → Prop} :
    History off avoid C → ¬ A u → (∀ z, avoid z → ¬ A z) →
    (∀ y, R y → Short E A u y (16-off)) →
    History off avoid (fun x y => C x y ∨ (x = u ∧ R y))
| insert {C : Rel V} {u v : V} {A : V → Prop} (both : Prop) :
    History off avoid C → ¬ A u → ¬ A v → (∀ z, avoid z → ¬ A z) →
    Exact E A u v (32-off) →
    History off avoid (fun x y => C x y ∨ (x = u ∧ y = v) ∨ (both ∧ x = v ∧ y = u))
| restrict {C D : Rel V} : History off avoid C → (∀ x y, D x y → C x y) → History off avoid D

theorem justified {off : Nat} {avoid : V → Prop} {C : Rel V} (h : History E off avoid C) :
    ∀ x y, C x y → Reject E x y off avoid := by
  induction h with
  | empty => exact fun _ _ f => f.elim
  | row _ out miss hits ih =>
    rintro x y (prior|⟨rfl,h⟩)
    · exact ih _ _ prior
    · exact .inl ⟨_,out,miss,hits y h⟩
  | insert _ _ a b miss hit ih =>
    rintro x y (prior|⟨rfl,rfl⟩|⟨_,rfl,rfl⟩)
    · exact ih _ _ prior
    · exact .inr ⟨_,a,b,miss,.inl hit⟩
    · exact .inr ⟨_,b,a,miss,.inr hit⟩
  | restrict _ sub ih => exact fun x y d => ih x y (sub x y d)

def clear (P : V → Prop) (v : V) :=
  (∀ C, History (old E P) 1 (fun _ => False) C →
     ∀ u, target E P v u → ¬ C v u) ∧
  (∀ D, History (old E P) 2 (fun x => x = v) D →
     ∀ u t, target E P v u → target E P v t → u ≠ t → ¬ D u t)

theorem verified (G : Graph E) (clean : avoids E) (P : V → Prop) (v : V)
    (out : ¬ P v) : clear E P v := by
  obtain ⟨a,b⟩ := Filters64.verified E G P v (Trace64.sound E G clean P v out)
  exact ⟨fun _ h u t e => a u t (justified _ h v u e),
    fun _ h u t tu tt ne e => b u t tu tt ne (justified _ h u t e)⟩
end Cache64
