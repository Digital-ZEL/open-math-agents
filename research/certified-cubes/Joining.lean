import Mathlib.Data.Finset.Card
import Mathlib.Tactic.IntervalCases
import Mathlib.Data.Finset.Range

/- Group outer pairs by residue modulo r. A triple of differences d,p,h
can be developed by translation when p = d+h modulo 6r. -/
namespace NumberCube.Joining
open Finset

def jump (r d : ℕ) := if d < 3*r then 2*d else 2*d+1-6*r
def step (r d : ℕ) := if d < 3*r then d else d+1

def excluded (r : ℕ) : List ℕ :=
  [0,r,2*r,3*r,4*r,5*r,4*r-1,5*r-1,6*r-1] ++
    if r%2 = 0 then [r/2,r+r/2,2*r+r/2]
    else [3*r+r/2,4*r+r/2,5*r+r/2]

lemma small (x r : ℕ) (h : x < 6*r) (he : x%r = 0) :
    x = 0 ∨ x = r ∨ x = 2*r ∨ x = 3*r ∨ x = 4*r ∨ x = 5*r := by
  have hh : x/r < 6 := (Nat.div_lt_iff_lt_mul (by omega : 0 < r)).mpr h
  have hv := Nat.mod_add_div x r
  generalize x/r = k at *
  interval_cases k <;> omega

def Good (r d p h : ℕ) : Prop :=
  d < 6*r ∧ p < 6*r ∧ h < 6*r ∧
  d%r ≠ 0 ∧ p%r ≠ 0 ∧ h%r ≠ 0 ∧
  (d+h = p ∨ d+h = p+6*r)

instance (r d p h : ℕ) : Decidable (Good r d p h) := by unfold Good; infer_instance

lemma valid (r d : ℕ) (hr : 3 ≤ r) (hd : d < 6*r) (hx : d ∉ excluded r) :
    Good r d (jump r d) (step r d) := by
  simp only [excluded,List.mem_append,List.mem_cons,List.not_mem_nil,or_false] at hx
  have hp : jump r d < 6*r := by unfold jump; split <;> omega
  have ht : step r d < 6*r := by unfold step; split <;> omega
  refine ⟨hd,hp,ht,fun h => ?_,fun h => ?_,fun h => ?_,?_⟩
  · have := small d r hd h
    omega
  · have := small _ _ hp h
    split at hx <;> simp only [List.mem_cons,List.not_mem_nil,or_false] at hx <;>
      unfold jump at this <;> split at this <;> omega
  · have := small _ _ ht h
    unfold step at this
    split at this <;> omega
  · unfold jump step
    split <;> omega

def Works (r k : ℕ) (D : Finset ℕ) (p h : ℕ → ℕ) : Prop :=
  D.card = 6*r-6-k ∧ (∀ i ∈ D, Good r i (p i) (h i)) ∧
  (∀ i ∈ D, ∀ j ∈ D, p i = p j → i = j) ∧
  (∀ i ∈ D, ∀ j ∈ D, h i = h j → i = j)

instance (r k : ℕ) (D : Finset ℕ) (p h : ℕ → ℕ) : Decidable (Works r k D p h) := by
  unfold Works
  infer_instance

theorem supply (r k : ℕ) (hr : 3 ≤ r)
    (hk : (6 ≤ k ∧ k ≤ 11) ∨ (r = 3 ∧ k = 5)) :
    ∃ D p h, Works r k D p h := by
  rcases hk with h|⟨rfl,rfl⟩
  · have hc : (excluded r).toFinset.card ≤ 12 := by
      apply le_trans (List.toFinset_card_le _)
      unfold excluded
      split <;> simp
    have hs : 6*r-6-k ≤ ((range (6*r)) \ (excluded r).toFinset).card := by
      apply le_trans _ (le_card_sdiff _ _)
      rw [card_range]
      omega
    obtain ⟨D,hD,hn⟩ := exists_subset_card_eq hs
    refine ⟨D, jump r, step r, hn, ?_, ?_, ?_⟩
    · intro i hi
      obtain ⟨hlt,hx⟩ := mem_sdiff.mp (hD hi)
      exact valid r i hr (mem_range.mp hlt) (fun a => hx (List.mem_toFinset.mpr a))
    · intro i _ j _ he
      unfold jump at he
      split_ifs at he <;> omega
    · intro i _ j _ he
      unfold step at he
      split_ifs at he <;> omega
  · refine ⟨{1,2,4,5,7,8,10}, (fun i => if i = 10 then 5 else 2*i),
      (fun i => if i = 10 then 13 else i), ?_⟩
    decide +kernel

end NumberCube.Joining
