import Run64
namespace Omit64
open scoped Classical
open Policy Exchange7 Targets Trace64 Pivot64 Link64 Raw64 Successor64
variable {V : Type} [Fintype V] (E : Rel V) (P : V → Prop) (B : Rel V)
  (idx : V → Nat) (v : V) (sk A : V → Prop)

-- A is an arbitrary proposed set of existing targets. Branch conditions
-- depend on the revealed graph, never on unknown edges between live vertices.
def dispatch :=
  (first idx (forced E P) v ∧ sk = (fun _ => False)) ∨
  ((¬ ∃ u, forced E P u) ∧
    ((live E P v ∧ (∃ u, A u) ∧ (∀ u, A u → idx v < idx u) ∧
        sk = (fun u => idx u < idx v)) ∨
     (live E P v ∧ (¬ ∃ u, A u) ∧ sk = (fun _ => True)) ∨
     (¬ known E P v ∧ sk = (fun _ => True))))

def candidate (fresh w : Nat) :=
  dispatch E P idx v sk A ∧
  (∀ u, A u → survivor E P v u ∧ ¬ saturated E P u ∧ (live E P v → ¬ B v u)) ∧
  num A + fresh = 3 - num (seen E P v) ∧
  fresh ≤ w - num (survivor E P v)

def obstruction :=
  (∃ u xs, A u ∧ (v::xs).Nodup ∧ path (old E P) (v::xs) u ∧ forbidden (xs.length+1)) ∨
  (∃ u t xs, A u ∧ A t ∧ v ∉ u::xs ∧ (u::xs).Nodup ∧
    path (old E P) (u::xs) t ∧ forbidden (xs.length+2))

noncomputable def record (fresh size : Nat) : Move :=
  ⟨if known E P v then idx v else size, mask idx A,
    mask idx (fun x => live E P x ∧ sk x),
    if known E P v then 0 else 1,fresh⟩

variable {E P B idx v sk}
theorem needed (G : Graph E) {w : Nat} (s : step E P B idx v sk)
    (e : emits E P v B sk w)
    (inj : ∀ x y, live E P x → live E P y → idx x = idx y → x = y) :
    candidate E P B idx v sk (target E P v) (num (born E P v)) w := by
  obtain ⟨lo,hi,_,_,_,sub,_,le,_,upper,eq,_⟩ := e.1
  refine ⟨?_,fun u h => ⟨(sub u h).1,(sub u h).2.2.1,fun _ => (sub u h).2.1⟩,
    by omega,by omega⟩
  rcases s.2.1 with ⟨h,_,r⟩|⟨nf,⟨l,_,r⟩|⟨nl,r⟩⟩
  · exact .inl ⟨h,r⟩
  · obtain ⟨u,hu,edge⟩ := l.1.2
    refine .inr ⟨nf,.inl ⟨l.1.1,⟨u,edge,hu⟩,?_,r⟩⟩
    intro t ht
    have before := l.2 t ⟨ht.2,v,l.1.1,G.sym ht.1⟩
    have distinct : idx t ≠ idx v := fun eq => (sub t ht).1.2 (inj _ _ ht.2 l.1.1 eq)
    omega
  · by_cases livev : live E P v
    · exact .inr ⟨nf,.inr (.inl ⟨livev,fun ⟨u,h⟩ => nl ⟨v,livev,u,h.2,h.1⟩,r⟩)⟩
    · exact .inr ⟨nf,.inr (.inr ⟨fun h => h.elim s.1 livev,r⟩)⟩

theorem safe (t : tests E P v) : ¬ obstruction E P v (target E P v) := by
  rintro (⟨u,xs,h,nd,p,f⟩|⟨u,z,xs,h,k,miss,nd,p,f⟩)
  · exact t.2.1 u xs h nd p f
  · exact t.2.2 u z xs h k miss nd p f

variable (E) (w : Nat) (layers : Layers) (choose : Run64.Choices)
def screened :=
  ∀ i s Q C x skip T f, rep E layers i s Q C →
    candidate E Q C s.2 x skip T f w →
    record E Q s.2 x skip T f (Codec64.parse s.1).rows.length ∈ choose s.1 ∨
    obstruction E Q x T

theorem selection (G : Graph E) (clean : avoids E)
    (audit : screened E w layers choose) : Run64.includes E w layers choose := by
  intro i s Q C x skip lo hi kept st em _ _ _ _ _ _
  have c := needed G st em (indices E kept).2
  exact (audit i s Q C x skip _ _ kept c).resolve_right (safe (sound E G clean Q x st.1))

theorem verified [Nonempty V] (G : Graph E) (degree : ∀ u, num (E u) = 3)
    {n : Nat} (bags : Fin n → Finset V) (d : Bags.Decomp E w n bags)
    (cert : Cert64.Proofs) (last : Nat)
    (init : [] ∈ layers 0) (nt : nonterminal layers)
    (empty : ∀ i, last ≤ i → layers i = [])
    (all : ∀ i, i < last → Cert64.accepted layers (Run64.program choose) cert i = true)
    (audit : screened E w layers choose) : ¬ avoids E := by
  intro clean
  have keep := selection E w layers choose G clean audit
  exact Run64.verified E w layers choose G degree bags d cert last init nt empty all keep clean
end Omit64
