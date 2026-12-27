import Cube

/- For n = 2q + 5 the outer part uses q pairs on each axis.
   Distinct differences in all three projections give disjoint cyclic
   families of 2 × 2 × 2 blocks. Each projection must leave three gaps. -/
namespace NumberCube.Bands
open Finset

def second (q d : ℕ) : ℕ :=
  if 2*d < q then 2*d else 2*d-q+(1-q%2)

def delta (q d : ℕ) : ℕ :=
  if 2*d < q then d else d+(1-q%2)

lemma residue (q d : ℕ) (hq : 3 ≤ q) (hd : d < q-3) :
    second q d < q ∧ delta q d < q ∧
    (second q d = d + delta q d ∨ second q d + q = d + delta q d) := by
  unfold second delta
  split <;> omega

lemma inj_second (q : ℕ) : Set.InjOn (second q) ↑(range (q-3)) := by
  intro a ha b hb e
  simp only [mem_coe,mem_range] at ha hb
  unfold second at e
  split_ifs at e <;> omega

lemma inj_delta (q : ℕ) : Set.InjOn (delta q) ↑(range (q-3)) := by
  intro a ha b hb e
  simp only [mem_coe,mem_range] at ha hb
  unfold delta at e
  split_ifs at e <;> omega

lemma missing (q : ℕ) (hq : 3 ≤ q) (f : ℕ → ℕ)
    (hf : Set.InjOn f ↑(range (q-3))) (hu : ∀ d < q-3, f d < q) :
    (range q \ (range (q-3)).image f).card = 3 := by
  have hs : (range (q-3)).image f ⊆ range q := by
    intro x hx
    obtain ⟨d,hd,rfl⟩ := mem_image.mp hx
    exact mem_range.mpr (hu d (mem_range.mp hd))
  rw [card_sdiff_of_subset hs,card_image_of_injOn hf,card_range,card_range]
  omega

theorem three_gaps (q : ℕ) (hq : 3 ≤ q) :
    (∀ d < q-3, second q d < q ∧ delta q d < q ∧
      (second q d = d + delta q d ∨ second q d + q = d + delta q d)) ∧
    (range q \ range (q-3)).card = 3 ∧
    (range q \ (range (q-3)).image (second q)).card = 3 ∧
    (range q \ (range (q-3)).image (delta q)).card = 3 ∧
    2*(37 + 6*(q*(q-3) + 6*q) + 4*(3*q)) + 1 = 3*(2*q+5)^2 := by
  refine ⟨fun d hd => residue q d hq hd, ?_,
    missing q hq _ (inj_second q) (fun d hd => (residue q d hq hd).1),
    missing q hq _ (inj_delta q) (fun d hd => (residue q d hq hd).2.1),?_⟩
  · simpa using missing q hq id (fun _ _ _ _ h => h) (fun d hd => by simp; omega)
  · obtain ⟨r,hr⟩ := Nat.exists_eq_add_of_le hq
    rw [hr, Nat.add_sub_cancel_left]
    ring

end NumberCube.Bands
