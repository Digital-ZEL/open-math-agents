import PoolLeaves
import TwoBooleans
/-! Each representative can choose a packed row independently. If two
witnesses request different rows for one graph, either successful row works. -/
namespace PoolTable
open PrefixTree BranchCut ProofLeaves TwoBooleans PoolLeaves
variable {n : ℕ}

def Solved (a : ℕ) (alt : Graph n → Bool) (reps : Finset (Edges n)) :=
  ∀ F ∈ reps, ∃ u : Proposal n, accept alt a F u = true

theorem sufficient (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ)
    (s : Adaptive.Hints n) (alt : Graph n → Bool) (reps : Finset (Edges n))
    (cover : Represents (frontier skip z a lo hi k s) reps)
    (solved : Solved a alt reps) :
    PoolWalk.Ready skip z a lo hi k s alt := by
  rw [independent]
  intro E he
  obtain ⟨F,hf,p,eq⟩ := cover E he
  obtain ⟨u,hu⟩ := solved F hf
  exact ⟨_,(transport eq u alt a).trans hu⟩

def Local14 (reps : Finset (Edges 14)) :=
  ∀ F ∈ reps, ∃ u : Proposal 14, ∃ row : Option Core14.Row,
    accept (packed14 (fun _ => row)) 7 F u = true

theorem lookup (reps : Finset (Edges 14)) :
    Local14 reps ↔ ∃ right : Graph 14 → Option Core14.Row, Solved 7 (packed14 right) reps := by
  constructor
  · intro localRows
    have chooseOne (g : Graph 14) : ∃ v : Option Core14.Row,
        ∀ w : Option Core14.Row, packed14 (fun _ => w) g = true →
          packed14 (fun _ => v) g = true := by
      by_cases h : ∃ w, packed14 (fun _ => w) g = true
      · obtain ⟨w,hw⟩ := h
        exact ⟨w,fun _ _ => hw⟩
      exact ⟨none,fun w hw => (h ⟨w,hw⟩).elim⟩
    choose right valid using chooseOne
    refine ⟨right,?_⟩
    intro F hf
    obtain ⟨u,w,ok⟩ := localRows F hf
    refine ⟨u,Bool.or_eq_true_iff.mpr ?_⟩
    exact (Bool.or_eq_true_iff.mp ok).imp_left (valid (permGraph F u.perm) w)
  rintro ⟨right,solved⟩ F hf
  obtain ⟨u,h⟩ := solved F hf
  exact ⟨u,right (permGraph F u.perm),h⟩
end PoolTable
