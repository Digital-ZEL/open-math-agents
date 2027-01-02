import Eligible64
import Guard64
namespace Audit64
open Read64 Stored64 Link64 Raw64 Policy Exchange7 Targets Trace64 Omit64

deriving instance DecidableEq for Raw64.Move
structure Path (r : Rows) where
  i : Idx r
  j : Idx r
  tail : List (Idx r)

def excludes (r : Rows) (m : Move) (p : Path r) :=
  (decide (p.i.val = m.pivot) && m.targets.getLsbD p.j.val &&
    Stored64.check r p.i p.j p.tail 1) ||
  Guard64.pairCheck r m.pivot m.targets p.i p.j p.tail

abbrev Evidence := Key → (r : Rows) → List (Path r)
def row (r : Rows) (listed : List Move) (paths : List (Path r)) :=
  decide ((Byte64.front r).length ≤ 7) &&
  (Eligible64.moves r).all (fun m => decide (m ∈ listed) || paths.any (excludes r m))

def layer (choose : Run64.Choices) (proofs : Evidence) (keys : List Key) :=
  keys.all fun k =>
    let r := (Codec64.parse k).rows
    row r (choose k) (proofs k r)

variable {V : Type} [Fintype V] {E : Rel V} {P : V → Prop} {B : Rel V}
theorem reject (a : Codec64.Layout (visible E P B)) (idx : V → Nat)
    (lab : ∀ u : Known E P, idx u.val = (a.index u).val)
    (v : V) (sk A : V → Prop) (f : Nat) (c : candidate E P B idx v sk A f 7)
    (p : Path a.rows)
    (ok : excludes a.rows (record E P idx v sk A f a.rows.length) p = true) :
    obstruction E P v A := by
  let m := record E P idx v sk A f a.rows.length
  have name (i : Idx a.rows) : idx (vertex a i) = i.val := by
    unfold vertex; rw [lab,a.left]
  have pv (i : Idx a.rows) : vertex a i = v ↔ i.val = m.pivot := by
    by_cases h : known E P v
    · have eq : m.pivot = idx v := if_pos h
      rw [eq,← name i]
      exact ⟨congrArg idx,Tally64.inj a idx lab (a.name i) ⟨v,h⟩⟩
    · have eq : m.pivot = a.rows.length := if_neg h
      exact iff_of_false (fun e => h (e ▸ (a.name i).property)) (eq.symm ▸ i.isLt.ne)
  have hit (i : Idx a.rows) : m.targets.getLsbD i.val = true → A (vertex a i) := by
    rw [← name i]
    exact (Tally64.bits a idx lab A (fun x h => .inr (c.2.1 x h).1.1) (a.name i)).mp
  rcases Bool.or_eq_true_iff.mp ok with one|two
  · simp only [Bool.and_eq_true,decide_eq_true_eq] at one
    exact Stored64.verified a v A ⟨p.i,p.j,p.tail,.inl ⟨(pv _).mpr one.1.1,hit _ one.1.2,one.2⟩⟩
  · exact Guard64.verified a v A m.pivot m.targets (fun i => (pv i).mp) hit _ _ _ two

theorem verified [Nonempty V] (G : Graph E) (degree : ∀ u, num (E u) = 3)
    {n : Nat} (bags : Fin n → Finset V) (d : Bags.Decomp E 7 n bags)
    (layers : Layers) (choose : Run64.Choices) (proofs : Evidence)
    (cert : Cert64.Proofs) (last : Nat)
    (init : [] ∈ layers 0) (nt : nonterminal layers)
    (empty : ∀ i, last ≤ i → layers i = [])
    (all : ∀ i, i < last → Cert64.accepted layers (Run64.program choose) cert i = true)
    (audit : ∀ i, i < last → layer choose proofs (layers i) = true) : ¬ avoids E := by
  apply Omit64.verified E 7 layers choose G degree bags d cert last init nt empty all
  intro i s Q C v sk A f rep c
  have lt : i < last := by
    by_contra! ge
    have h := rep.1
    rw [empty i ge] at h
    simp at h
  have ok := List.all_eq_true.mp (audit i lt) s.1 rep.1
  obtain ⟨w,moves⟩ := Bool.and_eq_true_iff.mp ok
  have mem := Eligible64.verified G layers i s v sk A f rep (of_decide_eq_true w) c
  have result := List.all_eq_true.mp moves _ mem
  rcases Bool.or_eq_true_iff.mp result with listed|exc
  · exact .inl (of_decide_eq_true listed)
  right
  obtain ⟨_,a,e,lab⟩ := rep
  change (proofs s.1 (Codec64.parse s.1).rows).any
    (excludes _ (record E Q s.2 v sk A f (Codec64.parse s.1).rows.length)) = true at exc
  rw [← e,Codec64.roundtrip] at exc
  obtain ⟨p,_,h⟩ := List.any_eq_true.mp exc
  exact reject a s.2 lab v sk A f c p h
end Audit64
