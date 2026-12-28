import EmptyMasks
import WalkRest
/-! All selected prefixes without a child in the no-hint screen. -/
namespace Certified
open BaseCut PrefixTree DirectJoint
set_option maxHeartbeats 8000000
set_option maxRecDepth 32000
def keys := Joint.masks ++ extra13
def small := keys.map Joint.unpack
def large := extra14.map unpack

theorem exclusions :
    small.length = 1461 ∧ small.Nodup ∧ large.length = 8 ∧ large.Nodup ∧
    (∀ P ∈ small, ¬ ∃ H : Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = P) ∧
    (∀ P ∈ large, ¬ ∃ H : Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = P) := by
  have sorted : Joint.increasing 0 Joint.masks = true := by decide +kernel
  have nd : keys.Nodup := by
    rw [keys,List.nodup_append]
    refine ⟨(Joint.ordered sorted).2, (Joint.ordered (lo := 0) (by decide +kernel)).2, ?_⟩
    have clean : Joint.masks.all (fun m => !(extra13.contains m)) = true := by decide +kernel
    intro x hx y hy eq
    subst y
    have t := List.all_eq_true.mp clean x hx
    simp [hy] at t
  have different : large.Nodup := by
    have h : Joint.increasing 0 extra14 = true := by decide +kernel
    have b : extra14.all (fun m => decide (m < 2^55)) = true := by decide +kernel
    apply List.Nodup.map_on _ (Joint.ordered h).2
    intro x hx y hy
    exact inject (of_decide_eq_true (List.all_eq_true.mp b x hx))
      (of_decide_eq_true (List.all_eq_true.mp b y hy))
  refine ⟨by rw [small,List.length_map]; decide +kernel,Joint.distinct nd (by decide +kernel),
    by rw [large,List.length_map]; decide +kernel,different,?_,reject14⟩
  intro P hp
  rw [small,keys,List.map_append,List.mem_append] at hp
  exact hp.elim (Joint.exclusions.2.2 P) (reject13 P)
end Certified
