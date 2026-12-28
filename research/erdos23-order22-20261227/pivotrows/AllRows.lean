import RowSplit
import NewRows444
import MixedList
/-! Union of the previously checked prefixes, pure relabelings and mixed checks. -/
namespace AllRows
open PrefixTree BaseCut
set_option maxRecDepth 32000
set_option maxHeartbeats 24000000
def left := NewRows444.left ++ MixedList.new13
def right := NewRows444.right ++ MixedList.new14
def small := left.map Joint.unpack
def large := right.map DirectJoint.unpack

theorem separate {xs ys : List Nat} (p : Nat → Bool) (old : xs.Nodup)
    (sorted : Joint.increasing 0 ys = true)
    (a : xs.all (fun m => !(p m)) = true) (b : ys.all p = true) :
    (xs ++ ys).Nodup := by
  rw [List.nodup_append]
  refine ⟨old,(Joint.ordered sorted).2,?_⟩
  intro x hx y hy eq
  subst y
  have hn := List.all_eq_true.mp a x hx
  simp [List.all_eq_true.mp b x hy] at hn

theorem distinct : small.length = 2735 ∧ small.Nodup ∧ large.length = 454 ∧ large.Nodup := by
  have old := NewRows444.exclusions
  have nd13 : left.Nodup := by
    apply separate RowSplit.pick13 (List.Nodup.of_map Joint.unpack old.2.1) <;> decide +kernel
  have nd14 : right.Nodup := by
    apply separate RowSplit.pick14 (List.Nodup.of_map DirectJoint.unpack old.2.2.2.1) <;> decide +kernel
  have different : large.Nodup := by
    have b : right.all (fun m => decide (m < 2^55)) = true := by decide +kernel
    apply List.Nodup.map_on _ nd14
    intro x hx y hy
    exact DirectJoint.inject (of_decide_eq_true (List.all_eq_true.mp b x hx))
      (of_decide_eq_true (List.all_eq_true.mp b y hy))
  exact ⟨by rw [small,List.length_map]; decide +kernel, Joint.distinct nd13 (by decide +kernel),
    by rw [large,List.length_map]; decide +kernel,different⟩

theorem exclusions :
    small.length = 2735 ∧ small.Nodup ∧ large.length = 454 ∧ large.Nodup ∧
    (∀ P ∈ small, ¬ ∃ H : Matrix 13, RangeTree.Peak H 8 36 54 ∧ PrefixTree.slice H 11 = P) ∧
    (∀ P ∈ large, ¬ ∃ H : Matrix 14, RangeTree.Peak H 7 36 56 ∧ PrefixTree.slice H 11 = P) := by
  obtain ⟨a,b,c,d⟩ := distinct
  refine ⟨a,b,c,d,?_,?_⟩
  · intro P hp
    rw [small,left,List.map_append,List.mem_append] at hp
    exact hp.elim (NewRows444.exclusions.2.2.2.2.1 P) (MixedList.reject13 P)
  · intro P hp
    rw [large,right,List.map_append,List.mem_append] at hp
    exact hp.elim (NewRows444.exclusions.2.2.2.2.2 P) (MixedList.reject14 P)
end AllRows
