import DuoWalk
import ColumnPool
/-! Search the reduced family at each node. Neither side needs a selector as input. -/
namespace PoolWalk
open BaseCut PrefixTree Orderly ProofLeaves WalkLeaves BranchCut
variable {n : ℕ}
set_option maxHeartbeats 4000000

def screen (z : Fin n) (lo hi a : ℕ) (s : Adaptive.Hints n) (k : ℕ) (E : Edges n) :=
  Refined.screen z lo hi a s k E && !(ColumnPool.reject z a lo k E)

def Ready (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ) (s : Adaptive.Hints n) (alt : Graph n → Bool) :=
  ∀ P ∈ enumerate a (OpenSetBound.screen z lo hi a s) k,
    P ∉ skip → ∃ u : Edges n → Proposal n, Descent.run z a (screen z lo hi a s)
      (fun E => accept alt a E (u E)) (n-k) k P = true

theorem equivalent (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ)
    (s : Adaptive.Hints n) (alt : Graph n → Bool) :
    Ready skip z a lo hi k s alt ↔ ∃ pick, DuoWalk.Ready pick skip z a lo hi k s alt := by
  constructor
  · intro h
    have localPick (j : ℕ) (F : Edges n) :
        ∃ R, Duo.reject z a lo j F R = ColumnPool.reject z a lo j F := by
      cases eq : ColumnPool.reject z a lo j F with
      | true => exact (ColumnPool.exactTest z a lo j F).mp eq
      | false =>
        refine ⟨∅,Bool.eq_false_iff.mpr (fun h => ?_)⟩
        have yes := (ColumnPool.exactTest z a lo j F).mpr ⟨_,h⟩
        simp [eq] at yes
    choose pick hp using localPick
    have same : DuoWalk.screen pick z lo hi a s = screen z lo hi a s := by
      funext j F
      simp only [DuoWalk.screen,screen,hp]
    refine ⟨pick,?_⟩
    unfold DuoWalk.Ready
    rw [same]
    exact h
  rintro ⟨pick,prev⟩ P hp missing
  obtain ⟨u,h⟩ := prev P hp missing
  have eq : (fun j F => DuoWalk.screen pick z lo hi a s j F && !(ColumnPool.reject z a lo j F)) =
      screen z lo hi a s := by
    funext j F
    have sub (r : Duo.reject z a lo j F (pick j F) = true) :
        ColumnPool.reject z a lo j F = true := (ColumnPool.exactTest z a lo j F).mpr ⟨_,r⟩
    unfold DuoWalk.screen screen
    cases p : Duo.reject z a lo j F (pick j F) with
    | false => simp
    | true => simp [sub p]
  have newer := Refined.preserve z a _ (fun j F => !(ColumnPool.reject z a lo j F)) _ _ _ _ h
  rw [eq] at newer
  exact ⟨u,newer⟩
end PoolWalk
