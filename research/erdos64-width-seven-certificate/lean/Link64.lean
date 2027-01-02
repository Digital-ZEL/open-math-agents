import Dispatch64
import Codec64
namespace Link64
open scoped Classical
open Policy Exchange7 Trace64 Targets Pivot64 Successor64
abbrev Key := List Codec64.Byte
abbrev Layers := Nat → List Key
abbrev Generator := Key → (n : Nat) → Codec64.Graph (Fin n) → Prop
variable {V W : Type}
-- Transport the actual permutation recorded by the producer across any
-- marked-graph isomorphism from a mathematical state to a raw child.
theorem transport {G : Codec64.Graph V} {H : Codec64.Graph W}
    (h : Codec64.isomorphic G H) (b : Codec64.Layout H) :
    ∃ a : Codec64.Layout G, a.rows = b.rows := by
  obtain ⟨f,g,gf,fg,act,ed,ban⟩ := h
  refine ⟨⟨b.rows,b.bound,fun i => g (b.name i),fun v => b.index (f v),
    ?_,?_,?_,?_,?_⟩,rfl⟩
  · intro i; simp only [fg,b.left]
  · intro v; simp only [b.right,gf]
  · intro i; rw [act,fg,b.status]
  · intro i j; rw [ed,fg,fg,b.adj]
  · intro i j; rw [ban,fg,fg,b.forbidden]

variable (E : Rel V)
abbrev Known (P : V → Prop) := {x // known E P x}
noncomputable def visible (P : V → Prop) (B : Rel V) : Codec64.Graph (Known E P) where
  active x := decide (live E P x.val)
  edge x y := old E P x.val y.val
  ban x y := B x.val y.val

def rep (layers : Layers) (i : Nat) (s : Key × (V → Nat)) (P : V → Prop) (B : Rel V) :=
  s.1 ∈ layers i ∧ ∃ a : Codec64.Layout (visible E P B), Codec64.encode a.rows = s.1 ∧
    ∀ x : Known E P, s.2 x.val = (a.index x).val

theorem indices {layers : Layers} {i : Nat} {s : Key × (V → Nat)} {P : V → Prop} {B : Rel V}
    (h : rep E layers i s P B) :
    (∀ y, live E P y → s.2 y < 128) ∧
    (∀ y z, live E P y → live E P z → s.2 y = s.2 z → y = z) := by
  obtain ⟨_,a,_,lab⟩ := h
  constructor
  · intro y hy
    rw [lab ⟨y,.inr hy⟩]
    have := a.bound
    omega
  · intro y z hy hz eq
    rw [lab ⟨y,.inr hy⟩,lab ⟨z,.inr hz⟩] at eq
    have e := congrArg a.name (Fin.ext eq)
    rw [a.right,a.right] at e
    exact congrArg Subtype.val e

def nonterminal (layers : Layers) :=
  ∀ i k, k ∈ layers i → i ≠ 0 →
    ∃ j : Fin (Codec64.parse k).rows.length, ((Codec64.parse k).rows.get j).active = true

theorem active {layers : Layers} (nt : nonterminal layers) {i : Nat}
    {s : Key × (V → Nat)} {P : V → Prop} {B : Rel V}
    (h : rep E layers i s P B) (pos : i ≠ 0) : ∃ u, live E P u := by
  obtain ⟨mem,a,eq,_⟩ := h
  have hit := nt i s.1 mem pos
  rw [← eq, Codec64.roundtrip] at hit
  obtain ⟨j,hj⟩ := hit
  refine ⟨(a.name j).val,?_⟩
  exact of_decide_eq_true ((a.status j).trans hj)

theorem root {layers : Layers} (init : [] ∈ layers 0) :
    ∃ s, rep E layers 0 s (fun _ => False) (fun _ _ => False) := by
  have no (x : Known E (fun _ => False)) : False := by
    rcases x.property with h|⟨_,_,h,_⟩ <;> exact h
  refine ⟨([],fun _ => 0),init,⟨[],by decide,fun i => Fin.elim0 i,fun x => (no x).elim,
    fun i => Fin.elim0 i,fun x => (no x).elim,fun i => Fin.elim0 i,
    fun i => Fin.elim0 i,fun i => Fin.elim0 i⟩,rfl,fun x => (no x).elim⟩

-- The storage check mentions only keys, raw children and their permutations.
-- It does not quantify over the hypothetical counterexample graph.
def linked (layers : Layers) (gen : Generator) :=
  ∀ i k, k ∈ layers i → ∀ n H, gen k n H →
    ∃ (j : Fin (layers (i+1)).length) (a : Codec64.Layout H),
      Codec64.encode a.rows = (layers (i+1)).get j

theorem retain {layers : Layers} {gen : Generator} (cert : linked layers gen)
    {i : Nat} {k : Key} (mem : k ∈ layers i) {P : V → Prop} {B : Rel V}
    {n : Nat} {H : Codec64.Graph (Fin n)} (out : gen k n H)
    (iso : Codec64.isomorphic (visible E P B) H) :
    ∃ t, rep E layers (i+1) t P B := by
  obtain ⟨j,b,eq⟩ := cert i k mem n H out
  obtain ⟨a,rows⟩ := transport iso b
  let label : V → Nat := fun x => if h : known E P x then (a.index ⟨x,h⟩).val else 0
  refine ⟨((layers (i+1)).get j,label),List.get_mem _ _,a,?_,?_⟩
  · exact (congrArg Codec64.encode rows).trans eq
  · intro x
    simp only [label,dif_pos x.property]

variable [Fintype V]
-- The remaining semantic obligation is about the move generator before packing.
def generates (w : Nat) (layers : Layers) (gen : Generator) :=
  ∀ i s Q B x skip lo hi,
    rep E layers i s Q B →
    step E Q B s.2 x skip →
    emits E Q x B skip w →
    Dispatch64.call E Q s.2 x skip lo hi →
    lo ≤ num (born E Q x) → num (born E Q x) ≤ hi →
    Cache64.clear E Q x →
    Mask64.Visits (mask s.2 (possible E Q B x skip lo))
      (mask s.2 (target E Q x)) (mask s.2 (possible E Q B x skip lo)) →
    (∀ u, possible E Q B x skip lo u →
      ((mask s.2 (target E Q x)).getLsbD (s.2 u) = true ↔ target E Q x u)) →
    ∃ n H, gen s.1 n H ∧ Codec64.isomorphic
      (visible E (add Q x) (putBan E Q x B skip)) H

theorem verified [Nonempty V] (G : Graph E) (degree : ∀ u, num (E u) = 3)
    {w n : Nat} (bags : Fin n → Finset V) (d : Bags.Decomp E w n bags)
    (layers : Layers) (gen : Generator) (init : [] ∈ layers 0)
    (nt : nonterminal layers) (cert : linked layers gen) (moves : generates E w layers gen) :
    ¬ avoids E := by
  apply Dispatch64.verified E w (rep E layers) Prod.snd False G degree bags d (root E init)
    (fun _ _ _ _ h => indices E h) _ (fun _ _ _ _ h => active E nt h) (fun h => h)
  intro i s Q B x skip lo hi kept st em c a b clear vis correct
  obtain ⟨m,H,out,iso⟩ := moves i s Q B x skip lo hi kept st em c a b clear vis correct
  exact .inr (retain E cert kept.1 out iso)
end Link64
