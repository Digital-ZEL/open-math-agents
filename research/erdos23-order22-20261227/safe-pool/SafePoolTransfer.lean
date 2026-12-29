import Relay
/-! Totalize partial relabeling hints without trusting their targets. -/
namespace SafePool
set_option maxRecDepth 120000
set_option maxHeartbeats 6000000
open PrefixTree PoolLeaves PoolLinks ProofLeaves WalkLeaves TwoBooleans
variable {n : ℕ}
def pick (hint : Edges n → Option (Link n)) (E : Edges n) : Edges n :=
  match hint E with
  | none => E
  | some u => if valid {u.1} E u then u.1 else E

def pool (targets : Finset (Edges n)) (hint : Edges n → Option (Link n)) :=
  targets.image (pick hint)

theorem covers (targets : Finset (Edges n)) (hint : Edges n → Option (Link n)) :
    Represents targets (pool targets hint) := by
  intro E he
  refine ⟨pick hint E, Finset.mem_image_of_mem _ he, ?_⟩
  unfold pick
  cases hint E with
  | none => exact ⟨Equiv.refl _, rfl⟩
  | some u =>
    change ∃ p, permGraph E p = permGraph (if valid {u.1} E u then u.1 else E) (Equiv.refl _)
    split
    · rename_i h
      exact ⟨u.2, ((valid_iff _ _ _).mp h).2⟩
    · exact ⟨Equiv.refl _, rfl⟩

theorem size (targets : Finset (Edges n)) (hint : Edges n → Option (Link n)) :
    (pool targets hint).card ≤ targets.card := Finset.card_image_le

theorem emptyHints (targets : Finset (Edges n)) :
    pool targets (fun _ => none) = targets := by
  change targets.image id = targets
  exact Finset.image_id

theorem invalid (E : Edges n) (u : Link n) (h : valid {u.1} E u = false) :
    pick (fun _ => some u) E = E := by simp [pick,h]

theorem reuse (targets reps : Finset (Edges n)) (link : Edges n → Link n)
    (h : ∀ E ∈ targets, valid reps E (link E) = true) :
    pool targets (fun E => some (link E)) ⊆ reps := by
  intro F hf
  obtain ⟨E,he,rfl⟩ := Finset.mem_image.mp hf
  obtain ⟨mem,eq⟩ := (valid_iff _ _ _).mp (h E he)
  have good : valid {(link E).1} E (link E) = true :=
    (valid_iff _ _ _).mpr ⟨Finset.mem_singleton_self _,eq⟩
  simp only [pick,good,if_true]
  exact mem

theorem checked (s : Adaptive.Hints 13) (t : Adaptive.Hints 14)
    (l : Edges 13 → Option (Link 13)) (r : Edges 14 → Option (Link 14))
    (u : Edges 13 → Proposal 13) (v : Edges 14 → Proposal 14)
    (row : Edges 14 → Option Core14.Row)
    (small : every (pool (frontier Relay13Coverage.covered 0 8 36 54 11 s) l)
      (fun F => accept Finish64.hit 8 F (u F)) = true)
    (large : every (pool (frontier Relay14Union.large 0 7 36 56 11 t) r)
      (fun F => accept (packed14 (fun _ => row F)) 7 F (v F)) = true) :
    OMA.R_Erdos23_erdos_23_variants_n5_R2_H2_R1_H1_R2_H2_R1.H1 := by
  exact Relay14Rows.remaining s t _ _ (covers (frontier Relay13Coverage.covered 0 8 36 54 11 s) l) (covers (frontier Relay14Union.large 0 7 36 56 11 t) r)
    (fun F h => ⟨u F,(every_iff _ _).mp small F h⟩)
    (fun F h => ⟨v F,row F,(every_iff _ _).mp large F h⟩)
end SafePool

namespace SafePoolControl
open PrefixTree SafePool
def edge : Edges 3 := {(0,1)}
def other : Edges 3 := {(0,2)}
example : pick (fun _ => some (∅, Equiv.refl _)) edge = edge := by decide +kernel
example : (pool {edge,other} (fun _ => some (edge, Equiv.refl _))).card = 2 := by decide +kernel
example : (pool {edge,other} (fun E =>
    if E = edge then none else some (edge, Equiv.swap 1 2))).card = 1 := by decide +kernel
end SafePoolControl
