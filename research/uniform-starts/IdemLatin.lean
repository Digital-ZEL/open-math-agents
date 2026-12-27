import Prescribed

namespace NumberCube.Frame

private def Latin {A : Type} (L : A → A → A) : Prop :=
  (∀ x, L x x = x) ∧ (∀ x, Function.Bijective (L x)) ∧
  (∀ y, Function.Bijective (fun x => L x y))

/-- Doubling is invertible in an odd cyclic group. -/
private lemma double_bij {n : ℕ} [NeZero n] (ho : n % 2 = 1) :
    Function.Bijective (fun x : Fin n => x+x) := by
  have val (x : Fin n) : (x+x).val =
      if x.val+x.val < n then x.val+x.val else x.val+x.val-n := by
    rw [Fin.val_add]
    split
    · exact Nat.mod_eq_of_lt (by omega)
    · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
  apply Finite.injective_iff_bijective.mp
  intro x y he
  have h : (x+x).val = (y+y).val := congrArg Fin.val he
  rw [val, val] at h
  apply Fin.ext
  split_ifs at h <;> omega

/-- Take midpoints. The cells (x,x+1) give an off-diagonal transversal,
since their doubled entries are precisely the elements 2x+1. -/
private lemma odd_square (n : ℕ) (hn : 1 < n) (ho : n % 2 = 1) :
    ∃ (L : Fin n → Fin n → Fin n) (s : Equiv.Perm (Fin n)), Latin L ∧
      (∀ x, s x ≠ x) ∧ Function.Bijective (fun x => L x (s x)) := by
  have : NeZero n := ⟨by omega⟩
  let d := Equiv.ofBijective (fun x : Fin n => x+x) (double_bij ho)
  let L := fun x y : Fin n => d.symm (x+y)
  let s := Equiv.addRight (1 : Fin n)
  refine ⟨L,s,⟨?_,?_,?_⟩,?_,?_⟩
  · exact fun x => d.symm_apply_apply x
  · exact fun x => d.symm.bijective.comp (Equiv.addLeft x).bijective
  · exact fun y => d.symm.bijective.comp (Equiv.addRight y).bijective
  · intro x hx
    have h : (1 : Fin n) = 0 := add_left_cancel
      (show x+1 = x+0 from hx.trans (add_zero x).symm)
    have := congrArg Fin.val h
    rw [Fin.val_one', Fin.val_zero, Nat.mod_eq_of_lt hn] at this
    contradiction
  · change Function.Bijective (fun x : Fin n => d.symm (x+(x+1)))
    simp only [← add_assoc]
    exact d.symm.bijective.comp (s.bijective.comp d.bijective)

section Prolong
variable {A : Type} [Fintype A] [DecidableEq A]

private def move (f : A → A) (t : A) : Option A → Option A
  | none => some (f t)
  | some y => if t = y then none else some (f y)

private lemma move_bij (f : A → A) (hf : Function.Bijective f) (t : A) :
    Function.Bijective (move f t) := by
  have e : move f t = Option.map f ∘ (Equiv.swap none (some t)) := by
    funext y
    cases y with
    | none => simp [move]
    | some y =>
      by_cases h : t = y
      · subst y
        simp [move]
      · have he : some y ≠ some t := fun eq => h (Option.some.inj eq).symm
        simp [move,h,Equiv.swap_apply_of_ne_of_ne (by simp : some y ≠ none) he]
  rw [e]
  exact (Finite.injective_iff_bijective.mp (Option.map_injective hf.1)).comp
    (Equiv.swap none (some t)).bijective

private def prolong (L : A → A → A) (s : Equiv.Perm A) : Option A → Option A → Option A
  | none, none => none
  | none, some y => some (L (s.symm y) y)
  | some x, none => some (L x (s x))
  | some x, some y => if s x = y then none else some (L x y)

/-- Put the new symbol in the transversal, moving the displaced symbols
to the new row and column. The old diagonal is untouched. -/
private lemma prolong_latin (L : A → A → A) (s : Equiv.Perm A) (hL : Latin L)
    (hs : ∀ x, s x ≠ x) (ht : Function.Bijective (fun x => L x (s x))) :
    Latin (prolong L s) := by
  refine ⟨?_,?_,?_⟩
  · rintro (_|x)
    · rfl
    · simp [prolong,hs,hL.1]
  · rintro (_|x)
    · have e : prolong L s none = Option.map ((fun x => L x (s x)) ∘ s.symm) := by
        funext y
        cases y <;> simp [prolong]
      rw [e]
      exact Finite.injective_iff_bijective.mp (Option.map_injective (ht.comp s.symm.bijective).1)
    · have e : prolong L s (some x) = move (L x) (s x) := by
        funext y
        cases y <;> rfl
      rw [e]
      exact move_bij _ (hL.2.1 x) _
  · rintro (_|y)
    · have e : (fun x => prolong L s x none) = Option.map (fun x => L x (s x)) := by
        funext x
        cases x <;> rfl
      rw [e]
      exact Finite.injective_iff_bijective.mp (Option.map_injective ht.1)
    · have e : (fun x => prolong L s x (some y)) = move (fun x => L x y) (s.symm y) := by
        funext x
        cases x with
        | none => rfl
        | some x =>
          have eq : s.symm y = x ↔ s x = y := s.symm_apply_eq.trans eq_comm
          simp only [prolong,move,eq]
      rw [e]
      exact move_bij _ (hL.2.2 y) _

end Prolong

/-- Every order at least three admits an idempotent Latin square. -/
theorem idem_latin (m : ℕ) (hm : 3 ≤ m) :
    ∃ L : Fin m → Fin m → Fin m, (∀ x, L x x = x) ∧
      (∀ x, Function.Bijective (L x)) ∧ (∀ y, Function.Bijective (fun x => L x y)) := by
  by_cases ho : m % 2 = 1
  · obtain ⟨L,_,hL,_⟩ := odd_square m (by omega) ho
    exact ⟨L,hL⟩
  obtain ⟨L,s,hL,hs,ht⟩ := odd_square (m-1) (by omega) (by omega)
  have h := prolong_latin L s hL hs ht
  let e : Option (Fin (m-1)) ≃ Fin m := Fintype.equivFinOfCardEq (by
    rw [Fintype.card_option,Fintype.card_fin]
    omega)
  refine ⟨fun x y => e (prolong L s (e.symm x) (e.symm y)), ?_, ?_, ?_⟩
  · intro x
    exact (congrArg e (h.1 (e.symm x))).trans (e.apply_symm_apply x)
  · exact fun x => e.bijective.comp ((h.2.1 (e.symm x)).comp e.symm.bijective)
  · exact fun y => e.bijective.comp ((h.2.2 (e.symm y)).comp e.symm.bijective)

end NumberCube.Frame
