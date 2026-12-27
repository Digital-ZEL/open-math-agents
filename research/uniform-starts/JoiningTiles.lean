import Piece
import Latin3
import AffineShift

namespace NumberCube.Frame
open Finset
variable {n u v s r : ℕ} {P Q : Line n → Prop}

def Complete (n s : ℕ) : Prop := ∀ a : ℤ, ∃ C : Free.Array3 ℤ n,
  Free.Distinct C ∧ univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1) ∧
  Free.support C ≤ s ∧ (0 ≤ a → ∀ i j k, 0 ≤ C i j k)

lemma tile_full (H : Complete n s) : Tile n 0 s := by
  intro a
  obtain ⟨C,_,hr,hs,hp⟩ := H a
  refine ⟨C,fun x y z _ => ⟨Or.inl x.isLt,Or.inl x.isLt,Or.inl y.isLt⟩,?_,hs,hp⟩
  intro t hl hu
  have ht : t ∈ univ.image (Free.line C) := by
    rw [hr,mem_Icc]
    simp only [Nat.zero_mul,Nat.sub_zero,Nat.cast_mul] at hu
    rw [pow_two]
    omega
  obtain ⟨l,_,he⟩ := mem_image.mp ht
  exact ⟨l,Or.inl l.2.1.isLt,he⟩

lemma full_two : Complete 2 7 := by
  intro a
  obtain ⟨C,hi,hr,hs,hp⟩ := overlap_start 2 (by decide) a
  norm_num at hs
  exact ⟨C,hi,hr,by omega,hp⟩

lemma full_three : Complete 3 15 := by
  intro a
  exact latin_thirds 1 (by decide) a

lemma complete_of_piece (h : Piece P (n*n) s) : Complete n s := by
  intro a
  obtain ⟨C,_,ht,hs,hp⟩ := h a
  have hc : (Icc a (a+3*(n:ℤ)^2-1)).card = (univ : Finset (Line n)).card := by
    rw [Int.card_Icc,card_univ]
    simp only [Line,Fintype.card_prod,Fintype.card_fin]
    rw [show a+3*(n:ℤ)^2-1+1-a = ((3*n*n:ℕ):ℤ) by push_cast; ring,Int.toNat_natCast,mul_assoc]
  have hr : univ.image (Free.line C) = Icc a (a+3*(n:ℤ)^2-1) := by
    symm
    refine eq_of_subset_of_card_le ?_ (card_image_le.trans_eq hc.symm)
    intro x hx
    rw [mem_Icc,pow_two] at hx
    obtain ⟨l,_,he⟩ := ht x hx.1 (by rw [Nat.cast_mul]; omega)
    exact mem_image.mpr ⟨l,mem_univ _,he⟩
  refine ⟨C,?_,hr,hs,hp⟩
  apply Set.injOn_univ.mp
  rw [← coe_univ,← card_image_iff,hr]
  exact hc

lemma no_spill {C : Free.Array3 ℤ n}
    (h : ∀ x y z, C x y z ≠ 0 → P (0,y,z) ∧ P (1,x,z) ∧ P (2,x,y))
    (l : Line n) (hl : ¬ P l) : Free.line C l = 0 := by
  rcases l with ⟨d,i,j⟩
  fin_cases d
  · exact sum_eq_zero (s := univ) (fun k _ => by_contra fun hn => hl (h k i j hn).1)
  · exact sum_eq_zero (s := univ) (fun k _ => by_contra fun hn => hl (h i k j hn).2.1)
  · exact sum_eq_zero (s := univ) (fun k _ => by_contra fun hn => hl (h i j k hn).2.2)

lemma combine (h : Piece P u s) (k : Piece Q v r) (dis : ∀ l, P l → ¬Q l) :
    Piece (fun l => P l ∨ Q l) (u+v) (s+r) := by
  intro a
  obtain ⟨C,hc,ht,hs,hp⟩ := h a
  obtain ⟨D,hd,hw,hr,hq⟩ := k (a + 3*(u:ℤ))
  let E := fun x y z => C x y z + D x y z
  have add (l : Line n) : Free.line E l = Free.line C l + Free.line D l := by
    unfold E Free.line
    split_ifs <;> rw [sum_add_distrib]
  refine ⟨E,?_,?_,?_,?_⟩
  · intro x y z he
    by_cases h₀ : C x y z = 0
    · obtain ⟨h₁,h₂,h₃⟩ := hd x y z (by simpa [E,h₀] using he)
      exact ⟨.inr h₁,.inr h₂,.inr h₃⟩
    obtain ⟨h₁,h₂,h₃⟩ := hc x y z h₀
    exact ⟨.inl h₁,.inl h₂,.inl h₃⟩
  · intro t hl hu
    by_cases hm : t < a + 3*(u:ℤ)
    · obtain ⟨l,h₁,h₂⟩ := ht t hl hm
      exact ⟨l,.inl h₁,by rw [add,h₂,no_spill hd l (dis l h₁),add_zero]⟩
    obtain ⟨l,h₁,h₂⟩ := hw t (by omega) (by omega)
    exact ⟨l,.inr h₁,by rw [add,h₂,no_spill hc l (fun e => dis l e h₁),zero_add]⟩
  · have h₀ (x y z) : Free.live (E x y z) ≤ Free.live (C x y z) + Free.live (D x y z) := by
      unfold Free.live E
      split_ifs <;> omega
    have hsum := sum_le_sum (s := univ) fun x _ => sum_le_sum (s := univ) fun y _ =>
      sum_le_sum (s := univ) fun z _ => h₀ x y z
    simp only [sum_add_distrib] at hsum
    exact hsum.trans (Nat.add_le_add hs hr)
  · exact fun ha i j l => add_nonneg (hp ha i j l) (hq (by omega) i j l)

lemma family {ι : Type} (D : Finset ι) (L : ι → Line n → Prop) (w k : ι → ℕ)
    (h : ∀ i, Piece (L i) (w i) (k i))
    (dis : ∀ i j l, L i l → L j l → i = j) :
    Piece (fun l => ∃ i ∈ D, L i l) (∑ i ∈ D, w i) (∑ i ∈ D, k i) := by
  classical
  induction D using Finset.induction_on with
  | empty =>
    intro a
    simp only [sum_empty]
    refine ⟨fun _ _ _ => 0,by simp,fun t hl hu => by omega,?_,by simp⟩
    simp [Free.support,Free.live]
  | @insert i D hi ih =>
    rw [sum_insert hi,sum_insert hi]
    have hh : (fun l => ∃ j ∈ insert i D, L j l) =
        (fun l => L i l ∨ ∃ j ∈ D, L j l) := by ext; simp
    rw [hh]
    refine combine (h i) ih ?_
    rintro l hil ⟨j,hj,hjl⟩
    exact hi (dis i j l hil hjl ▸ hj)

end NumberCube.Frame
