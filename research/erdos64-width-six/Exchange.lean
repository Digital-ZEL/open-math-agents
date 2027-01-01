import Std
namespace Exchange
variable {V : Type} (E : V → V → Prop)

def live (P : V → Prop) (y : V) : Prop :=
  ¬ P y ∧ ∃ x, P x ∧ E x y

def slots (A : V → Prop) (w : Nat) : Prop :=
  ∃ f : V → Option (Fin w), (∀ x, A x → f x ≠ none) ∧
    ∀ x y, A x → A y → f x = f y → x = y

-- P is the current processed set. Q is any later prefix before v.
theorem certificate (P Q : V → Prop) (v : V) (w : Nat)
    (inc : ∀ x, P x → Q x) (active : live E P v) (later : ¬ Q v)
    (unique : ∀ x y, ¬ P x → ¬ P y → E v x → E v y → x = y)
    (old : slots (live E Q) w) :
    slots (live E (fun x => Q x ∨ x = v)) w := by
  classical
  obtain ⟨f, hsome, hinj⟩ := old
  let A := live E (fun x => Q x ∨ x = v)
  have hv : live E Q v := by
    obtain ⟨x,hx,he⟩ := active.2
    exact ⟨later,x,inc x hx,he⟩
  have fresh (x : V) (hx : A x) (h : ¬ live E Q x) : ¬ P x ∧ E v x := by
    obtain ⟨out,y,hy,he⟩ := hx
    refine ⟨fun hp => out (.inl (inc x hp)), ?_⟩
    rcases hy with hq | rfl
    · exact False.elim (h ⟨fun q => out (.inl q), y, hq, he⟩)
    · exact he
  let g := fun x => if live E Q x then x else v
  have into (x : V) : live E Q (g x) := by
    unfold g
    split
    · assumption
    · exact hv
  refine ⟨fun x => f (g x), fun x _ => hsome _ (into x), ?_⟩
  intro x y hx hy eq
  have same := hinj _ _ (into x) (into y) eq
  unfold g at same
  split at same <;> split at same
  · exact same
  · exact False.elim (hx.1 (.inr same))
  · exact False.elim (hy.1 (.inr same.symm))
  · rename_i nx ny
    exact unique x y (fresh x hx nx).1 (fresh y hy ny).1
      (fresh x hx nx).2 (fresh y hy ny).2
end Exchange
