import PoolLeaves
/-! A Boolean check for a proposed relabeling of each surviving leaf.
The traversal does not construct the union of the leaf sets. -/
namespace PoolLinks
open PrefixTree ProofLeaves PoolLeaves
variable {n : ℕ}
set_option maxHeartbeats 5000000

abbrev Link (n : ℕ) := Edges n × Equiv.Perm (Fin n)

def valid (reps : Finset (Edges n)) (E : Edges n) (u : Link n) :=
  decide (u.1 ∈ reps ∧ ∀ i j, permGraph E u.2 i j = permGraph u.1 (Equiv.refl _) i j)

theorem valid_iff (reps : Finset (Edges n)) (E : Edges n) (u : Link n) :
    valid reps E u = true ↔ u.1 ∈ reps ∧ permGraph E u.2 = permGraph u.1 (Equiv.refl _) := by
  simp only [valid,decide_eq_true_eq,funext_iff]

def check (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ)
    (s : Adaptive.Hints n) (reps : Finset (Edges n)) (link : Edges n → Link n) :=
  WalkLeaves.every ((enumerate a (OpenSetBound.screen z lo hi a s) k).filter fun P => P ∉ skip)
    (Descent.run z a (PoolWalk.screen z lo hi a s) (fun E => valid reps E (link E)) (n-k) k)

theorem check_iff (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ)
    (s : Adaptive.Hints n) (reps : Finset (Edges n)) (link : Edges n → Link n) :
    check skip z a lo hi k s reps link = true ↔
    ∀ E ∈ frontier skip z a lo hi k s, valid reps E (link E) = true := by
  rw [check,WalkLeaves.every_iff]
  constructor
  · intro pass E he
    obtain ⟨P,hp,h⟩ := Finset.mem_biUnion.mp he
    exact (run_iff _ _ _ _ _ _ _).mp (pass P hp) E h
  intro ok P hp
  exact (run_iff _ _ _ _ _ _ _).mpr (fun E he => ok E (Finset.mem_biUnion.mpr ⟨P,hp,he⟩))

theorem complete (skip : List (Edges n)) (z : Fin n) (a lo hi k : ℕ)
    (s : Adaptive.Hints n) (reps : Finset (Edges n)) :
    Represents (frontier skip z a lo hi k s) reps ↔
      ∃ link, check skip z a lo hi k s reps link = true := by
  constructor
  · intro cover
    have one (E : Edges n) : ∃ u : Link n,
        E ∈ frontier skip z a lo hi k s → valid reps E u = true := by
      by_cases h : E ∈ frontier skip z a lo hi k s
      · obtain ⟨F,hf,p,eq⟩ := cover E h
        exact ⟨(F,p),fun _ => (valid_iff _ _ _).mpr ⟨hf,eq⟩⟩
      exact ⟨(∅,Equiv.refl _),fun m => (h m).elim⟩
    choose link hl using one
    exact ⟨link,(check_iff _ _ _ _ _ _ _ _ _).mpr hl⟩
  rintro ⟨link,pass⟩ E he
  obtain ⟨hf,eq⟩ := (valid_iff _ _ _).mp ((check_iff _ _ _ _ _ _ _ _ _).mp pass E he)
  exact ⟨_,hf,_,eq⟩
end PoolLinks
