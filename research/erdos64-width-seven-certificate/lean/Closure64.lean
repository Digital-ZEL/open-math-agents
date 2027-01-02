import Lift64
import Remaining64

namespace Closure64
open Bundle64 Joined64 Link64 Policy Trace64 Targets Remaining64

def covers (a b : List Key) : Prop :=
  ∀ k ∈ a, activeKey k = true ∧ ready k b

def closedOver (a : List Key) : Prop :=
  ∃ b : List Key, (∀ k ∈ a, k ∈ b) ∧ covers b b

theorem widen {a b c : List Key} (sub : ∀ k ∈ b, k ∈ c)
    (h : covers a b) : covers a c := by
  intro k mem
  exact ⟨(h k mem).1,Lift64.promote sub (h k mem).2⟩

theorem merge {a b c : List Key} (left : covers a c) (right : covers b c) :
    covers (a ++ b) c := by
  intro k mem
  exact (List.mem_append.mp mem).elim (left k) (right k)

theorem empty : closedOver [] := by
  exact ⟨[],fun _ h => h,fun _ h => by contradiction⟩

theorem prepend {a b : List Key} (step : covers a b) (rest : closedOver b) :
    closedOver a := by
  obtain ⟨c,sub,h⟩ := rest
  exact ⟨a ++ c,fun _ hx => List.mem_append_left _ hx,
    merge (widen (fun _ hx => List.mem_append_right _ (sub _ hx)) step)
      (widen (fun _ hx => List.mem_append_right _ hx) h)⟩

theorem ofCheck (xs : List Page) (h : check xs = true) :
    closedOver (keys xs 0) := by
  induction xs with
  | nil => exact empty
  | cons p ps ih =>
    exact prepend (fun k mem => sound (p::ps) h 0 k mem)
      (ih (by rw [check,Bool.and_eq_true] at h; exact h.2))

def repeatPage (b : List Key) : Layers
  | 0 => keys0
  | _+1 => b

/-- A closed set of active states suffices, even without a final empty page. -/
theorem verified {V : Type} [Fintype V] [Nonempty V] (E : Rel V) (G : Policy.Graph E)
    (degree : ∀ u, num (E u) = 3) {n : Nat} (bags : Fin n → Finset V)
    (d : Bags.Decomp E 7 n bags) (h : closedOver keys1) : ¬ avoids E := by
  obtain ⟨b,sub,hb⟩ := h
  apply Bundle64.verified E G degree bags d (repeatPage b) (by change [] ∈ keys0; decide)
  · intro i k mem nz
    cases i with
    | zero => contradiction
    | succ i =>
      obtain ⟨j,_,hj⟩ := List.any_eq_true.mp (hb k mem).1
      exact ⟨j,hj⟩
  · intro i k mem
    cases i with
    | zero => exact Lift64.promote sub (step0 k mem)
    | succ i => exact (hb k mem).2
end Closure64
