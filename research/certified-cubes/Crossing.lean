import CrossingDefs
import Mathlib.Data.Nat.ModEq
import Mathlib.Algebra.Group.Fin.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum

namespace NumberCube.Joining
open Finset

section
variable {r k : ℕ} {A : Type}

/-- On a given projection, choose a fresh eligible difference per center pair. -/
private theorem gaps [Fintype A] (hr : 3 ≤ r) (hk : k ≤ 11)
    (hc : Fintype.card A = 6*r-6-k) (f : A → Fin (6*r)) :
    ∃ g : Fin k → Fin (6*r), Function.Injective g ∧
      (∀ a b, f a ≠ g b) ∧ (∀ b, (g b).val % r ≠ 0) := by
  let bad := [0,r,2*r,3*r,4*r,5*r].toFinset
  let used := univ.image (fun a => (f a).val)
  have hb : bad.card ≤ 6 := List.toFinset_card_le _
  have hu : used.card ≤ 6*r-6-k := by
    apply le_trans card_image_le
    rw [card_univ,hc]
  have h₁ := le_card_sdiff bad (range (6*r))
  rw [card_range] at h₁
  have h₂ : k ≤ ((range (6*r) \ bad) \ used).card :=
    le_trans (by omega) (le_card_sdiff _ _)
  obtain ⟨G,hG,hcard⟩ := exists_subset_card_eq h₂
  let e : Fin k ≃ G := Fintype.equivOfCardEq (by rw [Fintype.card_fin,Fintype.card_coe,hcard])
  have hv (b : Fin k) := mem_sdiff.mp (hG (e b).property)
  have he (b : Fin k) := mem_sdiff.mp (hv b).1
  have hlt (b : Fin k) := mem_range.mp (he b).1
  refine ⟨fun b => ⟨(e b).val,hlt b⟩, ?_, ?_, ?_⟩
  · intro b c eq
    exact e.injective (Subtype.ext (congrArg Fin.val eq))
  · intro a b eq
    exact (hv b).2 (mem_image.mpr ⟨a,mem_univ a,congrArg Fin.val eq⟩)
  · intro b h
    apply (he b).2
    simpa [bad] using small _ r (hlt b) h

private theorem different (i d : Fin (6*r)) (hd : d.val % r ≠ 0) :
    Cross (k := k) (.inr i) (.inr (i+d)) := by
  change i.val % r ≠ (i+d).val % r
  rw [Fin.val_add,Nat.mod_mod_of_dvd _ (dvd_mul_left _ _)]
  intro he
  have hh : i.val + d.val ≡ i.val + 0 [MOD r] := he.symm
  apply hd
  simpa [Nat.ModEq] using Nat.ModEq.add_left_cancel' _ hh

private theorem shiftEq {n : ℕ} (i d j p : Fin n) :
    (i = j ∧ i + d = j + p) ↔ (i = j ∧ d = p) := by
  constructor
  · rintro ⟨rfl, h⟩
    exact ⟨rfl,add_left_cancel h⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨rfl,rfl⟩

private abbrev Ix (r k : ℕ) (A : Type) := Fin (6*r) × (A ⊕ Fin k ⊕ Fin k ⊕ Fin k)

private def row (d p : A → Fin (6*r)) (u v w : Fin k → Fin (6*r)) :
    Ix r k A → PairIx r k × PairIx r k × PairIx r k
  | (i, .inl a) => (.inr i,.inr (i + d a),.inr (i + p a))
  | (i, .inr (.inl b)) => (.inl b,.inr i,.inr (i + u b))
  | (i, .inr (.inr (.inl b))) => (.inr i,.inl b,.inr (i + v b))
  | (i, .inr (.inr (.inr b))) => (.inr i,.inr (i + w b),.inl b)

variable (d p h : A → Fin (6*r)) (u v w : Fin k → Fin (6*r))
local notation "R" => row d p u v w

private theorem xy (hd : Function.Injective d) (hw : Function.Injective w)
    (hdw : ∀ a b, d a ≠ w b) : Function.Injective (fun t => ((R t).1,(R t).2.1)) := by
  rintro ⟨i,a|b|c|e⟩ ⟨j,f|g|l|m⟩ <;> simp [row,shiftEq,hd.eq_iff,hw.eq_iff,hdw]
  · exact fun hb hi => ⟨hi,hb⟩
  · exact fun _ he => hdw f e he.symm

private theorem xz (hp : Function.Injective p) (hv : Function.Injective v)
    (hpv : ∀ a b, p a ≠ v b) : Function.Injective (fun t => ((R t).1,(R t).2.2)) := by
  rintro ⟨i,a|b|c|e⟩ ⟨j,f|g|l|m⟩ <;> simp [row,shiftEq,hp.eq_iff,hv.eq_iff,hpv]
  · rintro rfl hi
    exact ⟨add_right_cancel hi,rfl⟩
  · exact fun _ he => hpv f c he.symm

private theorem yz (hh : Function.Injective h) (hu : Function.Injective u)
    (hhu : ∀ a b, h a ≠ u b) (rel : ∀ a, p a = d a + h a) :
    Function.Injective (fun t => ((R t).2.1,(R t).2.2)) := by
  rintro ⟨i,a|b|c|e⟩ ⟨j,f|g|l|m⟩ <;>
    simp [row,rel,← add_assoc,shiftEq,hh.eq_iff,hu.eq_iff,hhu]
  · rintro hi rfl
    exact ⟨add_right_cancel hi,rfl⟩
  · exact fun _ he => hhu f b he.symm
  · rintro rfl hi
    exact ⟨add_right_cancel hi,rfl⟩
  · rintro hi rfl
    exact ⟨add_right_cancel hi,rfl⟩

private theorem allCross
    (hd : ∀ a, (d a).val % r ≠ 0) (hp : ∀ a, (p a).val % r ≠ 0)
    (hh : ∀ a, (h a).val % r ≠ 0) (rel : ∀ a, p a = d a + h a)
    (hu : ∀ b, (u b).val % r ≠ 0) (hv : ∀ b, (v b).val % r ≠ 0)
    (hw : ∀ b, (w b).val % r ≠ 0) (t : Ix r k A) :
    Cross (R t).1 (R t).2.1 ∧ Cross (R t).1 (R t).2.2 ∧ Cross (R t).2.1 (R t).2.2 := by
  rcases t with ⟨i,a|b|c|e⟩ <;> simp only [row]
  · refine ⟨different i _ (hd a),different i _ (hp a),?_⟩
    rw [rel,← add_assoc]
    exact different _ _ (hh a)
  · exact ⟨trivial,trivial,different i _ (hu b)⟩
  · exact ⟨trivial,different i _ (hv c),trivial⟩
  · exact ⟨different i _ (hw e),trivial,trivial⟩

end

/-- Translate the difference rows, then insert a center pair on each omitted axis
using fresh differences on the opposite projection. -/
theorem crossing (r k : ℕ) (hr : 3 ≤ r) (hk : k ≤ 11) (hw : ∃ D p h, Works r k D p h) :
    ∃ x y z : Fin (6*r*(6*r-6-k+3*k)) → PairIx r k,
      (∀ i, Cross (x i) (y i) ∧ Cross (x i) (z i) ∧ Cross (y i) (z i)) ∧
      Function.Injective (fun i => (x i,y i)) ∧
      Function.Injective (fun i => (x i,z i)) ∧
      Function.Injective (fun i => (y i,z i)) := by
  obtain ⟨D,P,H,hcard,hgood,hP,hH⟩ := hw
  have hg (a : D) := hgood a.val a.property
  let d : D → Fin (6*r) := fun a => ⟨a.val,(hg a).1⟩
  let p : D → Fin (6*r) := fun a => ⟨P a.val,(hg a).2.1⟩
  let h : D → Fin (6*r) := fun a => ⟨H a.val,(hg a).2.2.1⟩
  have hd : Function.Injective d := fun _ _ he => Subtype.ext (congrArg Fin.val he)
  have hp : Function.Injective p := fun a b he =>
    Subtype.ext (hP _ a.property _ b.property (congrArg Fin.val he))
  have hh : Function.Injective h := fun a b he =>
    Subtype.ext (hH _ a.property _ b.property (congrArg Fin.val he))
  have rel (a : D) : p a = d a + h a := by
    apply Fin.ext
    rw [Fin.val_add]
    change P a.val = (a.val + H a.val) % (6*r)
    rcases (hg a).2.2.2.2.2.2 with he|he
    · rw [he,Nat.mod_eq_of_lt (hg a).2.1]
    · rw [he,Nat.add_mod_right,Nat.mod_eq_of_lt (hg a).2.1]
  have hc : Fintype.card D = 6*r-6-k := (Fintype.card_coe _).trans hcard
  obtain ⟨u,hu,hhu,hu'⟩ := gaps hr hk hc h
  obtain ⟨v,hv,hpv,hv'⟩ := gaps hr hk hc p
  obtain ⟨w,hw,hdw,hw'⟩ := gaps hr hk hc d
  have he : Fintype.card (Fin (6*r*(6*r-6-k+3*k))) = Fintype.card (Ix r k D) := by
    simp only [Ix,Fintype.card_prod,Fintype.card_sum,Fintype.card_fin,hc]
    congr 1
    omega
  let e := Fintype.equivOfCardEq he
  let R := row d p u v w
  refine ⟨fun i => (R (e i)).1,fun i => (R (e i)).2.1,fun i => (R (e i)).2.2,?_,
    (xy d p u v w hd hw hdw).comp e.injective,
    (xz d p u v w hp hv hpv).comp e.injective,
    (yz d p h u v w hh hu hhu rel).comp e.injective⟩
  intro i
  exact allCross d p h u v w (fun a => (hg a).2.2.2.1) (fun a => (hg a).2.2.2.2.1)
    (fun a => (hg a).2.2.2.2.2.1) rel hu' hv' hw' (e i)

end NumberCube.Joining
