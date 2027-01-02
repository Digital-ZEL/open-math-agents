import Layers64
namespace Dispatch64
open scoped Classical
open Policy Exchange7 Trace64 Targets Pivot64 Successor64 Layers64
variable {V : Type} [Fintype V] (E : Rel V) (P : V → Prop) (r : V → Nat)
    (v : V) (sk : V → Prop)

-- The four calls made by advance, with an arbitrary strict order of live vertices.
def call (lo hi : Nat) :=
  (first r (forced E P) v ∧ lo = 0 ∧ hi = 1 ∧ sk = (fun _ => False)) ∨
  ((¬ ∃ u, forced E P u) ∧
    ((live E P v ∧ lo = 0 ∧ hi = 1 ∧ sk = (fun u => r u < r v)) ∨
     (live E P v ∧ lo = 2 ∧ hi = 2 ∧ sk = (fun _ => True)) ∨
     (¬ known E P v ∧ lo = 0 ∧ hi = 3 ∧ sk = (fun _ => True))))

theorem dispatch {B : Rel V} {lo hi : Nat}
    (st : step E P B r v sk) (fit : fits E P v lo hi)
    (lower : lo ≤ num (born E P v)) (_upper : num (born E P v) ≤ hi) :
    call E P r v sk lo hi := by
  rcases st.2.1 with ⟨f,q,s⟩|⟨nf,⟨l,_,s⟩|⟨nl,s⟩⟩
  · have a := f.1.1
    have small : num (born E P v) ≤ 1 := by
      exact Targets.one _ fun x y hx hy => q x y hx.2 hy.2 hx.1 hy.1
    rcases fit with ⟨x,y,_⟩|⟨x,_,_⟩|⟨_,_,z⟩
    · exact .inl ⟨f,x,y,s⟩
    · omega
    · exact (z (.inr a)).elim
  · have a := l.1.1
    rcases fit with ⟨x,y,_⟩|⟨_,_,_,z⟩|⟨_,_,z⟩
    · exact .inr ⟨nf,.inl ⟨a,x,y,s⟩⟩
    · obtain ⟨u,h,e⟩ := l.1.2
      have pos : 0 < num (target E P v) := Finset.card_pos.mpr
        ⟨u,Finset.mem_filter.mpr ⟨Finset.mem_univ _,e,h⟩⟩
      omega
    · exact (z (.inr a)).elim
  · rcases fit with ⟨_,_,f|l⟩|⟨x,y,a,_⟩|⟨x,y,z⟩
    · exact (nf ⟨v,f⟩).elim
    · exact (nl ⟨v,l⟩).elim
    · exact .inr ⟨nf,.inr (.inl ⟨a,x,y,s⟩)⟩
    · exact .inr ⟨nf,.inr (.inr ⟨z,x,y,s⟩)⟩

variable {S : Type} (w : Nat) (rep : Nat → S → (V → Prop) → Rel V → Prop)
    (label : S → V → Nat) (done : Prop)

/-- Local storage obligations. The representative supplies live vertex indices.
The successor condition is needed only for the actual target subset. -/
def Local :=
  ∀ i s Q B x skip lo hi,
    rep i s Q B →
    step E Q B (label s) x skip →
    emits E Q x B skip w →
    call E Q (label s) x skip lo hi →
    lo ≤ num (born E Q x) → num (born E Q x) ≤ hi →
    Cache64.clear E Q x →
    Mask64.Visits (mask (label s) (possible E Q B x skip lo))
      (mask (label s) (target E Q x)) (mask (label s) (possible E Q B x skip lo)) →
    (∀ u, possible E Q B x skip lo u →
      ((mask (label s) (target E Q x)).getLsbD (label s u) = true ↔ target E Q x u)) →
    done ∨ ∃ t, rep (i+1) t (add Q x) (putBan E Q x B skip)

theorem verified [Nonempty V] (G : Graph E) (degree : ∀ u, num (E u) = 3)
    {n : Nat} (bags : Fin n → Finset V) (d : Bags.Decomp E w n bags)
    (root : ∃ s, rep 0 s (fun _ => False) (fun _ _ => False))
    (indices : ∀ i s Q B, rep i s Q B →
       (∀ y, live E Q y → label s y < 128) ∧
       (∀ y z, live E Q y → live E Q z → label s y = label s z → y = z))
    (store : Local E w rep label done)
    (active : ∀ i s Q B, rep i s Q B → i ≠ 0 → ∃ u, live E Q u)
    (noCompletion : ¬ done) : ¬ avoids E := by
  refine Layers64.verified E w (priority := label) G degree bags d root ?_ active noCompletion
  intro i s Q B x skip kept st em clear
  obtain ⟨lo,hi,fit,a,b,sel,_⟩ := em.2.1
  have c := dispatch E Q (label s) x skip st fit a b
  obtain ⟨bound,inj⟩ := indices i s Q B kept
  obtain ⟨vis,correct⟩ := sel (label s) (fun u h => bound u h.1.1)
    (fun u t h k => inj u t h.1.1 k.1.1)
  exact store i s Q B x skip lo hi kept st em c a b clear vis correct
end Dispatch64
