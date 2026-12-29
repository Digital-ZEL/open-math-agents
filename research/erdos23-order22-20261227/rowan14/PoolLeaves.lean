import PoolWalk
/-! Factor the recursive walk into independent obligations on terminal graphs. -/
namespace PoolLeaves
open Finset BaseCut PrefixTree Orderly ProofLeaves WalkLeaves BranchCut
variable {n : ℕ}
set_option maxHeartbeats 6000000

def leaves (z : Fin n) (a : ℕ) (screen : ℕ → Edges n → Bool) :
    ℕ → ℕ → Edges n → Finset (Edges n)
  | 0, k, E => if screen k E then {E} else ∅
  | r+1, k, E => if screen k E then
      (Eligible.nextRows z a k E).biUnion (leaves z a screen r (k+1)) else ∅

theorem run_iff (z : Fin n) (a : ℕ) (screen : ℕ → Edges n → Bool)
    (ok : Edges n → Bool) (r k : ℕ) (E : Edges n) :
    Descent.run z a screen ok r k E = true ↔ ∀ F ∈ leaves z a screen r k E, ok F = true := by
  induction r generalizing k E with
  | zero => cases h : screen k E <;> simp [Descent.run,leaves,h]
  | succ r ih =>
    cases h : screen k E with
    | false => simp [Descent.run,leaves,h]
    | true =>
      rw [Descent.run,leaves,h]
      simp only [Bool.not_true,Bool.false_or,if_true,every_iff]
      constructor
      · intro pass F hf
        obtain ⟨G,hg,child⟩ := mem_biUnion.mp hf
        exact (ih _ _).mp (pass G hg) F child
      · intro pass G hg
        exact (ih _ _).mpr (fun F hf => pass F (mem_biUnion.mpr ⟨G,hg,hf⟩))

def frontier (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ) (s : Adaptive.Hints n) :=
  ((enumerate a (OpenSetBound.screen z lo hi a s) k).filter (fun E => E ∉ skip)).biUnion
    (leaves z a (PoolWalk.screen z lo hi a s) (n-k) k)

theorem independent (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ)
    (s : Adaptive.Hints n) (alt : Graph n → Bool) :
    PoolWalk.Ready skip z a lo hi k s alt ↔
    ∀ E ∈ frontier skip z a lo hi k s, ∃ u : Proposal n, accept alt a E u = true := by
  constructor
  · intro ready E he
    obtain ⟨P,hp,hl⟩ := mem_biUnion.mp he
    obtain ⟨m,fresh⟩ := mem_filter.mp hp
    obtain ⟨u,h⟩ := ready P m fresh
    exact ⟨u E,(run_iff _ _ _ _ _ _ _).mp h E hl⟩
  intro good P hp fresh
  have existsProposal (E : Edges n) :
      ∃ u : Proposal n, E ∈ frontier skip z a lo hi k s → accept alt a E u = true := by
    by_cases he : E ∈ frontier skip z a lo hi k s
    · obtain ⟨u,ok⟩ := good E he
      exact ⟨u,fun _ => ok⟩
    exact ⟨⟨Equiv.refl _,∅,fun _ => 0⟩,fun h => (he h).elim⟩
  choose u hu using existsProposal
  refine ⟨u,(run_iff _ _ _ _ _ _ _).mpr ?_⟩
  intro E he
  exact hu E (mem_biUnion.mpr ⟨P,mem_filter.mpr ⟨hp,fresh⟩,he⟩)

/-- A permutation is supplied per target. No correctness of a graph
canonicalization algorithm is assumed. -/
def Represents (targets reps : Finset (Edges n)) : Prop :=
  ∀ E ∈ targets, ∃ F ∈ reps, ∃ p, permGraph E p = permGraph F (Equiv.refl _)

theorem transport {E F : Edges n} {p : Equiv.Perm (Fin n)}
    (same : permGraph E p = permGraph F (Equiv.refl _))
    (u : Proposal n) (alt : Graph n → Bool) (a : ℕ) :
    accept alt a E {u with perm := u.perm.trans p} = accept alt a F u := by
  have eq : permGraph E (u.perm.trans p) = permGraph F u.perm := by
    funext i j
    exact congrFun (congrFun same (u.perm i)) (u.perm j)
  unfold accept
  simp only [eq]

theorem representatives (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ)
    (s : Adaptive.Hints n) (alt : Graph n → Bool) (reps : Finset (Edges n))
    (inside : reps ⊆ frontier skip z a lo hi k s)
    (cover : Represents (frontier skip z a lo hi k s) reps) :
    PoolWalk.Ready skip z a lo hi k s alt ↔ ∀ F ∈ reps, ∃ u : Proposal n, accept alt a F u = true := by
  rw [independent]
  constructor
  · exact fun h F hf => h F (inside hf)
  intro good E he
  obtain ⟨F,hf,p,eq⟩ := cover E he
  obtain ⟨u,hu⟩ := good F hf
  exact ⟨_,(transport eq u alt a).trans hu⟩
end PoolLeaves
