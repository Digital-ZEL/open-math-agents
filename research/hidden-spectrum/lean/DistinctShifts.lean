import ResidueGap

/- A general inequality for receivers of distinct integer labels.
The function f need not be a translation. A subset of a matching
may be used, without hypotheses on the remaining pairs. -/
namespace DistinctShifts
open Finset
open NumberCube.LastFour (smallest)
open NumberCube.ResidueGap (forced)
set_option maxHeartbeats 2000000

/-- The sharp second difference bound, with both equality sets and
    the parity obstruction for every integer-valued invariant. -/
theorem window (A U : Finset ℤ) (a : ℤ) (f : ℤ → ℤ)
    (sub : U ⊆ A) (low : ∀ b ∈ A, a ≤ b) (lo : ∀ b ∈ U, a ≤ f b)
    (inj : Set.InjOn f ↑U) (fresh : ∀ b ∈ U, f b ∉ A) :
    let k := (A.card : ℤ)
    let r := (U.card : ℤ)
    let d := ∑ b ∈ U, (f b - b)
    let margin := 2*(∑ b ∈ A, b)+d-k*(2*a+k-1)-r*r
    0 ≤ margin ∧ (margin = 0 →
      A \ U = Icc a (a+(k-r)-1) ∧ A ∪ U.image f = Icc a (a+(k+r)-1) ∧
      ∀ g : ℤ → ℤ, (∀ b ∈ U, g (f b) = g b) →
      (∑ b ∈ Icc a (a+(k+r)-1), g b) - (∑ b ∈ Icc a (a+(k-r)-1), g b) =
        2*∑ b ∈ U, g b) := by
  let k := (A.card : ℤ)
  let r := (U.card : ℤ)
  let B := U.image f
  let L := A \ U
  let R := A ∪ B
  have dj : Disjoint A B := by
    refine disjoint_left.mpr ?_
    intro b hb h
    obtain ⟨v,hv,rfl⟩ := mem_image.mp h
    exact fresh v hv hb
  have kl : (L.card : ℤ) = k-r := by
    have := card_sdiff_add_card_eq_card sub
    unfold L k r
    omega
  have kr : (R.card : ℤ) = k+r := by
    unfold R B
    rw [card_union_of_disjoint dj,card_image_of_injOn inj,Nat.cast_add]
  have ll : ∀ b ∈ L, a ≤ b := fun b h => low b (mem_sdiff.mp h).1
  have lr : ∀ b ∈ R, a ≤ b := by
    intro b hb
    rcases mem_union.mp hb with h|h
    · exact low b h
    obtain ⟨v,hv,rfl⟩ := mem_image.mp h
    exact lo v hv
  have sl (g : ℤ → ℤ) : (∑ b ∈ L, g b) + (∑ b ∈ U, g b) = ∑ b ∈ A, g b :=
    sum_sdiff sub
  have sr (g : ℤ → ℤ) : (∑ b ∈ R, g b) = (∑ b ∈ A, g b) + (∑ b ∈ U, g (f b)) := by
    unfold R B
    rw [sum_union dj,sum_image inj]
  have left := smallest L a (k-r) kl ll
  have right := smallest R a (k+r) kr lr
  have total : (∑ b ∈ L, b) + (∑ b ∈ R, b) = 2*(∑ b ∈ A, b)+(∑ b ∈ U, (f b - b)) := by
    rw [sum_sub_distrib]
    linarith only [sl (fun b => b),sr (fun b => b)]
  let M := 2*(∑ b ∈ A, b)+(∑ b ∈ U, (f b-b))-k*(2*a+k-1)-r*r
  have d : 2*M = (2*(∑ b ∈ L, b)-(k-r)*(2*a+(k-r)-1)) +
                 (2*(∑ b ∈ R, b)-(k+r)*(2*a+(k+r)-1)) := by
    unfold M
    linarith only [total]
  change 0 ≤ M ∧ (M = 0 → _)
  refine ⟨by omega,fun hm => ?_⟩
  have el := forced L a (k-r) kl ll (by omega)
  have er := forced R a (k+r) kr lr (by omega)
  refine ⟨el,er,?_⟩
  intro g hg
  have eg : (∑ b ∈ U, g (f b)) = ∑ b ∈ U, g b := sum_congr rfl hg
  change (∑ b ∈ Icc a (a+(k+r)-1), g b) - (∑ b ∈ Icc a (a+(k-r)-1), g b) = _
  rw [← el,← er]
  linarith only [sl g,sr g,eg]

end DistinctShifts
