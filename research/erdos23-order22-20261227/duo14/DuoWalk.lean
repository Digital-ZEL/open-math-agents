import Duo
import Refined
/-! The selector is arbitrary. A failed selection cannot eliminate a true peak. -/
namespace DuoWalk
open BaseCut PrefixTree Orderly ProofLeaves WalkLeaves BranchCut
variable {n a lo hi : ℕ}
set_option maxHeartbeats 8000000

abbrev Selector (n : ℕ) := ℕ → Edges n → Finset (Fin n)

def screen (pick : Selector n) (z : Fin n) (lo hi a : ℕ) (s : Adaptive.Hints n) (k : ℕ) (E : Edges n) :=
  Refined.screen z lo hi a s k E && !(Duo.reject z a lo k E (pick k E))

def Ready (pick : Selector n) (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ) (s : Adaptive.Hints n) (alt : Graph n → Bool) :=
  ∀ P ∈ enumerate a (OpenSetBound.screen z lo hi a s) k,
    P ∉ skip → ∃ u : Edges n → Proposal n, Descent.run z a (screen pick z lo hi a s)
      (fun E => accept alt a E (u E)) (n-k) k P = true

theorem reuse (pick : Selector n) (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ)
    (s : Adaptive.Hints n) (alt : Graph n → Bool)
    (prev : Refined.Ready skip z a lo hi k s alt) :
    Ready pick skip z a lo hi k s alt := by
  intro P hp missing
  obtain ⟨u,h⟩ := prev P hp missing
  exact ⟨u,Refined.preserve z a _ (fun j F => !(Duo.reject z a lo j F (pick j F))) _ _ _ _ h⟩

theorem cover (pick : Selector n) {D : Matrix n → Prop} (z : Fin n) (hz : z.val = 0) (k : ℕ) (hk : k ≤ n)
    (s : Adaptive.Hints n) (alt : Graph n → Bool) (sound : ∀ g, alt g = true → D (rel g))
    (skip : List (Edges n))
    (missing : ∀ P ∈ skip, ∀ G : Matrix n, RangeTree.Peak G a lo hi → PrefixTree.slice G k = P → D G)
    (small : Ready pick skip z a lo hi k s alt) (H : Matrix n) (h : RangeTree.Band H a lo hi) :
    ∃ p, D (act H p) ∨ Weights (act H p) a := by
  obtain ⟨p,hp⟩ := RangeTree.covers H h
  have valid (j : ℕ) :
      OpenSetBound.screen z lo hi a s j (PrefixTree.slice (act H p) j) = true := by
    exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
        ⟨Star.safe hp z hz s j,Trim.safe hp j⟩,TailBound.safe hp j⟩,
        Strong.safe hp z hz j⟩,Fork.safe hp z hz j⟩,OpenSetBound.safe hp z hz j⟩
  by_cases keep : PrefixTree.slice (act H p) k ∈ skip
  · exact ⟨p,Or.inl (missing _ keep _ hp rfl)⟩
  obtain ⟨u,pass⟩ := small _ (RangeTree.path hp.1 _ (fun j _ => valid j) k hk) keep
  have stronger (j : ℕ) : screen pick z lo hi a s j (PrefixTree.slice (act H p) j) = true := by
    apply Bool.and_eq_true_iff.mpr
    refine ⟨Bool.and_eq_true_iff.mpr ⟨valid j,?_⟩,?_⟩
    · have no : Crown.reject z a lo j (PrefixTree.slice (act H p) j) = false := by
        apply Bool.eq_false_iff.mpr
        intro h
        exact Crown.exclude z hz j _ (hi := hi) h ⟨_,hp,rfl⟩
      simp [no]
    have no : Duo.reject z a lo j (PrefixTree.slice (act H p) j) (pick j (PrefixTree.slice (act H p) j)) = false := by
      apply Bool.eq_false_iff.mpr
      intro h
      exact Duo.exclude z hz j _ _ (hi := hi) h ⟨_,hp,rfl⟩
    simp [no]
  have hit := Descent.follow hp z hz _ _ stronger (n-k) k (by omega) pass
  let E := PrefixTree.slice (act H p) n
  let q := (u E).perm
  refine ⟨q.trans p,?_⟩
  change D (act (act H p) q) ∨ Weights (act (act H p) q) a
  have eq : adj E = act H p := RangeTree.full hp.1
  rw [← eq,← decode]
  rcases Bool.or_eq_true_iff.mp hit with row|cert
  · exact Or.inl (sound _ row)
  · exact Or.inr ((exactTest _ _).mp ⟨_,_,cert⟩)
end DuoWalk
