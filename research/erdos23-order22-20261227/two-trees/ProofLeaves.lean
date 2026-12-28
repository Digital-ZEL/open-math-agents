import RangeTree
import BranchFixed
/-! A terminal witness may consist of a packed row checked by a supplied
predicate or an ordinary weighted cut evaluated by the branching checker.
A labeling can be supplied separately on each leaf. -/
namespace ProofLeaves
open BaseCut Orderly PrefixTree BranchCut Finset
variable {n a lo hi : ℕ}

def permGraph (E : Edges n) (p : Equiv.Perm (Fin n)) : Graph n :=
  fun x y => decide ((p x,p y) ∈ E ∨ (p y,p x) ∈ E)

theorem decode (E : Edges n) (p : Equiv.Perm (Fin n)) :
    rel (permGraph E p) = act (adj E) p := by
  funext x y
  simp [rel,permGraph,act,adj]

def Ready (D : Matrix n → Prop) (a lo hi : ℕ) (tests : ℕ → List (Equiv.Perm (Fin n))) :=
  ∀ E ∈ enumerate a (RangeTree.screen lo hi a tests) n,
    ∃ p, D (act (adj E) p) ∨ ∃ C w, test (permGraph E p) a C w = true

theorem reach {D : Matrix n → Prop} {tests : ℕ → List (Equiv.Perm (Fin n))}
    (checked : Ready D a lo hi tests) (H : Matrix n) (h : RangeTree.Band H a lo hi) :
    ∃ p, D (act H p) ∨ Weights (act H p) a := by
  obtain ⟨p,E,mem,eq,_⟩ := RangeTree.complete H h tests
  obtain ⟨q,hq⟩ := checked E mem
  refine ⟨q.trans p,?_⟩
  change D (act (act H p) q) ∨ Weights (act (act H p) q) a
  rw [← eq]
  exact hq.imp_right fun t => by
    rw [← decode]
    exact (exactTest _ _).mp t

/-- A fully executable finite check given a checker for alternative rows
and an arbitrary proposal function. A false result only rejects this proposal. -/
structure Proposal (n : ℕ) where
  perm : Equiv.Perm (Fin n)
  cuts : Finset (Part n)
  weight : Part n → ℕ

def accept (alternative : Graph n → Bool) (a : ℕ) (E : Edges n) (u : Proposal n) :=
  let g := permGraph E u.perm
  alternative g || test g a u.cuts u.weight

def run (alternative : Graph n → Bool) (a lo hi : ℕ)
    (tests : ℕ → List (Equiv.Perm (Fin n))) (proposal : Edges n → Proposal n) : Bool :=
  decide (∀ E ∈ enumerate a (RangeTree.screen lo hi a tests) n,
    accept alternative a E (proposal E) = true)

theorem certified {D : Matrix n → Prop} (alternative : Graph n → Bool)
    (valid : ∀ g, alternative g = true → D (rel g))
    {tests : ℕ → List (Equiv.Perm (Fin n))} (proposal : Edges n → Proposal n)
    (h : run alternative a lo hi tests proposal = true) : Ready D a lo hi tests := by
  intro E he
  have t := of_decide_eq_true h E he
  refine ⟨(proposal E).perm,?_⟩
  rcases Bool.or_eq_true_iff.mp t with u|v
  · left
    rw [← decode]
    exact valid _ u
  · exact Or.inr ⟨_,_,v⟩
end ProofLeaves
