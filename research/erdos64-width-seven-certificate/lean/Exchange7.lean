import Std
namespace Exchange7
variable {V : Type} (E : V → V → Prop)

def live (P : V → Prop) (y : V) : Prop :=
  ¬ P y ∧ ∃ x, P x ∧ E x y

def known (P : V → Prop) (y : V) : Prop := P y ∨ live E P y

def slots (A : V → Prop) (w : Nat) : Prop :=
  ∃ f : V → Option (Fin w), (∀ x, A x → f x ≠ none) ∧
    ∀ x y, A x → A y → f x = f y → x = y

-- P is the current processed set. Q is any later prefix before v.
theorem certificate (P Q : V → Prop) (v : V) (w : Nat)
    (inc : ∀ x, P x → Q x) (active : live E P v) (later : ¬ Q v)
    (unique : ∀ x y, ¬ known E P x → ¬ known E P y → E v x → E v y → x = y)
    (old : slots (live E Q) w) :
    slots (live E (fun x => Q x ∨ x = v)) w := by
  classical
  obtain ⟨f, hsome, hinj⟩ := old
  let A := live E (fun x => Q x ∨ x = v)
  have hv : live E Q v := by
    obtain ⟨x,hx,he⟩ := active.2
    exact ⟨later,x,inc x hx,he⟩
  have fresh (x : V) (hx : A x) (h : ¬ live E Q x) : ¬ known E P x ∧ E v x := by
    obtain ⟨out,y,hy,he⟩ := hx
    refine ⟨?_, ?_⟩
    · intro hk
      rcases hk with hp | ⟨_,u,hu,heu⟩
      · exact out (.inl (inc x hp))
      · exact h ⟨fun q => out (.inl q),u,inc u hu,heu⟩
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

def add (Q : V → Prop) (v : V) := fun x => Q x ∨ x = v

/-- Every prefix respects the width bound, with no repeated vertices.
At the end all vertices have been processed. -/
def route (w : Nat) (Q : V → Prop) : List V → Prop
  | [] => slots (live E Q) w ∧ ∀ x, Q x
  | u::us => slots (live E Q) w ∧ ¬ Q u ∧ route w (add Q u) us

theorem now {w : Nat} {Q : V → Prop} {L : List V}
    (h : route E w Q L) : slots (live E Q) w := by
  cases L <;> exact h.1

theorem move [DecidableEq V] (P : V → Prop) (v : V) (w : Nat)
    (active : live E P v)
    (unique : ∀ x y, ¬ known E P x → ¬ known E P y → E v x → E v y → x = y)
    (L : List V) (Q : V → Prop)
    (inc : ∀ x, P x → Q x) (later : ¬ Q v)
    (old : route E w Q L) : route E w (add Q v) (L.erase v) := by
  induction L generalizing Q with
  | nil => exact False.elim (later (old.2 v))
  | cons u us ih =>
    obtain ⟨width, outside, tail⟩ := old
    by_cases eq : u = v
    · subst u
      simpa using tail
    · have perm : add (add Q v) u = add (add Q u) v := by
        funext x
        apply propext
        simp only [add]
        exact or_assoc.trans ((or_congr_right or_comm).trans or_assoc.symm)
      have step := ih (add Q u) (fun x hx => .inl (inc x hx))
        (fun h => h.elim later (fun h' => eq h'.symm)) tail
      have cut := certificate E P Q v w inc active later unique width
      rw [← perm] at step
      have hne : ¬ add Q v u := fun h => h.elim outside eq
      have result : route E w (add Q v) (u :: us.erase v) := ⟨cut,hne,step⟩
      simpa [List.erase_cons,eq,Ne.symm eq] using result

theorem verified [DecidableEq V] (P : V → Prop) (v : V) (w : Nat)
    (active : live E P v)
    (unique : ∀ x y, ¬ known E P x → ¬ known E P y → E v x → E v y → x = y)
    (L : List V) (old : route E w P L) :
    route E w P (v :: L.erase v) :=
  ⟨now E old,active.1,move E P v w active unique L P (fun _ h => h) active.1 old⟩
end Exchange7
