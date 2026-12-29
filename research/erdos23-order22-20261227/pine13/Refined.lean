import Crown
import Outside
/-! Strengthen the recursive screen without changing the starting inventory
or losing any successful proof from the earlier walk. -/
namespace Refined
open BaseCut PrefixTree Orderly ProofLeaves WalkLeaves BranchCut
variable {n a lo hi : ℕ}
set_option maxHeartbeats 8000000

def screen (z : Fin n) (lo hi a : ℕ) (s : Adaptive.Hints n) (k : ℕ) (E : Edges n) :=
  OpenSetBound.screen z lo hi a s k E && !(Crown.reject z a lo k E)

theorem preserve (z : Fin n) (a : ℕ) (test extra : ℕ → Edges n → Bool)
    (ok : Edges n → Bool) (r k : ℕ) (E : Edges n)
    (pass : Descent.run z a test ok r k E = true) :
    Descent.run z a (fun j F => test j F && extra j F) ok r k E = true := by
  induction r generalizing k E with
  | zero =>
    rw [Descent.run] at pass ⊢
    cases h : test k E <;> simp_all
  | succ r ih =>
    rw [Descent.run] at pass ⊢
    apply Bool.or_eq_true_iff.mpr
    rcases Bool.or_eq_true_iff.mp pass with fail|all
    · left
      cases h : test k E <;> simp_all
    right
    apply (every_iff _ _).mpr
    intro F hf
    exact ih _ _ ((every_iff _ _).mp all F hf)

def Ready (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ) (s : Adaptive.Hints n) (alt : Graph n → Bool) :=
  ∀ P ∈ enumerate a (OpenSetBound.screen z lo hi a s) k,
    P ∉ skip → ∃ u : Edges n → Proposal n, Descent.run z a (screen z lo hi a s)
      (fun E => accept alt a E (u E)) (n-k) k P = true

theorem reuse (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ)
    (s : Adaptive.Hints n) (alt : Graph n → Bool)
    (prev : Outside.Ready skip z a lo hi k s alt) :
    Ready skip z a lo hi k s alt := by
  intro P hp missing
  obtain ⟨u,h⟩ := prev P hp missing
  exact ⟨u,preserve z a _ (fun j F => !(Crown.reject z a lo j F)) _ _ _ _ h⟩

theorem cover {D : Matrix n → Prop} (z : Fin n) (hz : z.val = 0) (k : ℕ) (hk : k ≤ n)
    (s : Adaptive.Hints n) (alt : Graph n → Bool) (sound : ∀ g, alt g = true → D (rel g))
    (skip : List (Edges n))
    (missing : ∀ P ∈ skip, ∀ G : Matrix n, RangeTree.Peak G a lo hi → PrefixTree.slice G k = P → D G)
    (small : Ready skip z a lo hi k s alt) (H : Matrix n) (h : RangeTree.Band H a lo hi) :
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
  have stronger (j : ℕ) : screen z lo hi a s j (PrefixTree.slice (act H p) j) = true := by
    apply Bool.and_eq_true_iff.mpr
    refine ⟨valid j,?_⟩
    have no : Crown.reject z a lo j (PrefixTree.slice (act H p) j) = false := by
      apply Bool.eq_false_iff.mpr
      intro h
      exact Crown.exclude z hz j _ (hi := hi) h ⟨_,hp,rfl⟩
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
end Refined
