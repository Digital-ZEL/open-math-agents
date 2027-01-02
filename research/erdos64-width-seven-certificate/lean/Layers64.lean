import Cache64
namespace Layers64
open Policy Exchange7 Trace64 Targets Successor64
variable {V S : Type} [Fintype V] (E : Rel V) (w : Nat)

/-- A retained representative may change both the labels and the ranking.
Cover is a local obligation for a given implementation. -/
def Cover (rep : Nat → S → (V → Prop) → Rel V → Prop) (priority : S → V → Nat)
    (done : Prop) :=
  ∀ i s P B v skip, rep i s P B → step E P B (priority s) v skip →
    emits E P v B skip w → Cache64.clear E P v →
    done ∨ ∃ t, rep (i+1) t (add P v) (putBan E P v B skip)

variable {rep : Nat → S → (V → Prop) → Rel V → Prop} {priority : S → V → Nat}
    {done : Prop}

theorem finish (G : Graph E) (degree : ∀ x, num (E x) = 3) (clean : avoids E)
    (cover : Cover E w rep priority done)
    (active : ∀ i s P B, rep i s P B → i ≠ 0 → ∃ u, live E P u)
    (m i : Nat) (s : S) (P : V → Prop) (B : Rel V) (L : List V)
    (kept : rep i s P B) (ok : safe E B) (ir : ∀ x, ¬ B x x)
    (r : route E w P L) (len : L.length = m) (pos : i + m ≠ 0) : done := by
  induction m generalizing i s P B L with
  | zero =>
    have eq := List.length_eq_zero_iff.mp len
    subst L
    obtain ⟨u,h⟩ := active _ _ _ _ kept (by omega)
    exact (h.1 (r.2 u)).elim
  | succ m ih =>
    let rank : OrderRule V := fun _ _ => priority s
    obtain ⟨T,size,path,f⟩ := Policy.normalize E P G rank w _ B ok L len r
    have legal := Trace64.lift E G degree clean rank w P B T path f
    have feasible := Pivot64.lift E G rank w P B T legal
    have run := Successor64.lift E P G rank w B T ir feasible
    cases T with
    | nil => simp at size
    | cons v vs =>
      obtain ⟨sk,st,em,_⟩ := run
      rcases cover i s P B v sk kept st em (Cache64.verified E G clean P v st.1) with d|⟨t,child⟩
      · exact d
      have eq : putBan E P v B sk = bans E P B v sk :=
        funext fun x => funext fun y => propext (em.2.2.2.2 x y)
      rw [eq] at child
      exact ih _ t _ _ vs child st.2.2.2.1 (fun x b => b.2.2.2.2.1 rfl)
        path.2.2 (by simpa using size) (by omega)

theorem verified [Nonempty V] (G : Graph E) (degree : ∀ x, num (E x) = 3)
    {n : Nat} (bags : Fin n → Finset V) (d : Bags.Decomp E w n bags)
    (root : ∃ s, rep 0 s (fun _ => False) (fun _ _ => False))
    (cover : Cover E w rep priority done)
    (active : ∀ i s P B, rep i s P B → i ≠ 0 → ∃ u, live E P u)
    (noCompletion : ¬ done) : ¬ avoids E := by
  intro clean
  obtain ⟨L,r⟩ := Bags.verified bags d
  obtain ⟨s,kept⟩ := root
  apply noCompletion
  refine finish E w G degree clean cover active L.length 0 s _ _ L kept
    (fun _ _ h => h.elim) (fun _ h => h) r rfl ?_
  cases L with
  | nil =>
    obtain ⟨u⟩ := (inferInstance : Nonempty V)
    exact (r.2 u).elim
  | cons => simp
end Layers64
