import UniformStarts

namespace NumberCube.ThetaDiff
open Finset
set_option maxHeartbeats 4500000

def inner (r : ℕ) := [0,r,2*r,3*r,4*r,5*r]
def eligible (r : ℕ) := range (6*r) \ (inner r).toFinset
def second (r d : ℕ) := if d < 3*r then 2*d else 2*d+1-6*r
def third (r d : ℕ) := if d < 3*r then d else d+1

def forbidden (r : ℕ) :=
  inner r ++ [4*r-1,5*r-1,6*r-1] ++
    (if r%2 = 0 then [r/2,3*r/2,5*r/2] else [(7*r-1)/2,(9*r-1)/2,(11*r-1)/2])
def available (r : ℕ) := range (6*r) \ (forbidden r).toFinset

private theorem card_eligible {r : ℕ} (hr : 3 ≤ r) : #(eligible r) = 6*r-6 := by
  have h : (inner r).toFinset ⊆ range (6*r) := by
    intro d hd
    simp [inner] at hd
    rw [mem_range]
    omega
  have hn : (inner r).Nodup := by simp [inner]; omega
  rw [eligible,card_sdiff_of_subset h,card_range,List.toFinset_card_of_nodup hn]
  rfl

private theorem enough {r : ℕ} : 6*r-12 ≤ #(available r) := by
  have h := List.toFinset_card_le (forbidden r)
  have e : (forbidden r).length = 12 := by unfold forbidden; split <;> rfl
  have k := le_card_sdiff (forbidden r).toFinset (range (6*r))
  rw [card_range] at k
  unfold available
  omega

private theorem valid {r d : ℕ} (hr : 3 ≤ r) (h : d ∈ available r) :
    d ∈ eligible r ∧ second r d ∈ eligible r ∧ third r d ∈ eligible r ∧
    (d + third r d = second r d ∨ d + third r d = second r d + 6*r) := by
  unfold available forbidden at h
  unfold eligible second third
  split_ifs at * <;> simp [inner] at h ⊢ <;> omega

private theorem distinct {r d e : ℕ} (h : d ∈ available r) (k : e ∈ available r)
    (same : second r d = second r e ∨ third r d = third r e) : d = e := by
  have a := mem_range.mp (mem_sdiff.mp h).1
  have b := mem_range.mp (mem_sdiff.mp k).1
  unfold second third at same
  split_ifs at same <;> omega

/-- Chosen translates leave exactly one unused difference per center pair
    in each of the three coordinate projections. -/
theorem residual (r k : ℕ) (hr : 3 ≤ r) (hl : 6 ≤ k) (hu : k ≤ 12) :
    ∃ S : Finset ℕ, #S = 6*r-6-k ∧ S ⊆ eligible r ∧
      S.image (second r) ⊆ eligible r ∧ S.image (third r) ⊆ eligible r ∧
      (∀ d ∈ S, d + third r d = second r d ∨ d + third r d = second r d + 6*r) ∧
      Set.InjOn (second r) ↑S ∧ Set.InjOn (third r) ↑S ∧
      #(eligible r \ S) = k ∧ #(eligible r \ S.image (second r)) = k ∧
      #(eligible r \ S.image (third r)) = k := by
  have he : 6*r-6-k ≤ #(available r) := by have := enough (r := r); omega
  obtain ⟨S,sub,card⟩ := exists_subset_card_eq he
  have a : S ⊆ eligible r := fun d hd => (valid hr (sub hd)).1
  have b : S.image (second r) ⊆ eligible r := by
    intro d hd
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hd
    exact (valid hr (sub hx)).2.1
  have c : S.image (third r) ⊆ eligible r := by
    intro d hd
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hd
    exact (valid hr (sub hx)).2.2.1
  have ib : Set.InjOn (second r) ↑S :=
    fun _ hd _ he eq => distinct (sub hd) (sub he) (.inl eq)
  have ic : Set.InjOn (third r) ↑S :=
    fun _ hd _ he eq => distinct (sub hd) (sub he) (.inr eq)
  refine ⟨S,card,a,b,c,fun _ hd => (valid hr (sub hd)).2.2.2,ib,ic,?_⟩
  rw [card_sdiff_of_subset a,card_sdiff_of_subset b,card_sdiff_of_subset c,
      card_image_of_injOn ib,card_image_of_injOn ic,card_eligible hr,card]
  omega

end NumberCube.ThetaDiff
