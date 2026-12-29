import PoolLinks
/-! Local transitions prove an outer cover. Each group of roots can use a
different table and different relabelings, even if groups overlap. -/
namespace PoolShards
open PrefixTree PoolLeaves PoolLinks WalkLeaves Finset
variable {n m : ℕ}
set_option maxHeartbeats 6000000

def chain (a : ℕ) (keep : ℕ → Edges n → Bool) (k : ℕ)
    (levels : ℕ → Finset (Edges n)) : Bool :=
  decide (∅ ∈ levels 0 ∧ ∀ j ∈ range k, ∀ E ∈ levels j,
    ∀ F ∈ grow E j a, keep (j+1) F = true → F ∈ levels (j+1))

theorem outer (a : ℕ) (keep : ℕ → Edges n → Bool) (k : ℕ)
    (levels : ℕ → Finset (Edges n)) (pass : chain a keep k levels = true) :
    ∀ j ≤ k, enumerate a keep j ⊆ levels j := by
  obtain ⟨base,step⟩ := of_decide_eq_true pass
  intro j
  induction j with
  | zero =>
    intro _ E he
    have eq : E = ∅ := by simpa [enumerate] using he
    exact eq.symm ▸ base
  | succ j ih =>
    intro h F hf
    rw [enumerate] at hf
    obtain ⟨h1,h2⟩ := mem_filter.mp hf
    obtain ⟨E,he,child⟩ := mem_biUnion.mp h1
    exact step j (mem_range.mpr h) E (ih (by omega) he) F child h2

def assigned (skip : List (Edges n)) (last : Finset (Edges n))
    (roots : Fin m → Finset (Edges n)) :=
  decide (∀ P ∈ last, P ∉ skip → ∃ i, P ∈ roots i)

def part (z : Fin n) (a lo hi k : ℕ) (s : Adaptive.Hints n)
    (roots reps : Finset (Edges n)) (link : Edges n → Link n) :=
  every roots (Descent.run z a (PoolWalk.screen z lo hi a s)
    (fun E => valid reps E (link E)) (n-k) k)

theorem assemble (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ)
    (s : Adaptive.Hints n) (levels : ℕ → Finset (Edges n))
    (roots reps : Fin m → Finset (Edges n)) (link : Fin m → Edges n → Link n)
    (steps : chain a (OpenSetBound.screen z lo hi a s) k levels = true)
    (placed : assigned skip (levels k) roots = true)
    (walks : ∀ i, part z a lo hi k s (roots i) (reps i) (link i) = true) :
    Represents (frontier skip z a lo hi k s) (univ.biUnion reps) := by
  intro E he
  obtain ⟨P,hp,leaf⟩ := mem_biUnion.mp he
  obtain ⟨base,fresh⟩ := mem_filter.mp hp
  obtain ⟨i,hi'⟩ := of_decide_eq_true placed P (outer _ _ _ _ steps k le_rfl base) fresh
  have pass := (every_iff _ _).mp (walks i) P hi'
  have hit := (run_iff _ _ _ _ _ _ _).mp pass E leaf
  obtain ⟨belongs,same⟩ := (valid_iff _ _ _).mp hit
  exact ⟨_,mem_biUnion.mpr ⟨i,mem_univ i,belongs⟩,_,same⟩
end PoolShards
