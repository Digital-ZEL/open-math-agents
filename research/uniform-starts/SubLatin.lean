import Prescribed

namespace NumberCube.Frame

namespace SubConstruction
open Sum

private def HasSub (m : ℕ) : Prop :=
  ∃ L : Fin m → Fin m → Fin m, (∀ i j, i.val < 2 → j.val < 2 → (L i j).val < 2) ∧
    (∀ i, Function.Bijective (L i)) ∧ (∀ j, Function.Bijective (fun i => L i j))

private lemma transport {m : ℕ} {A : Type} (e : A ≃ Fin m) (L : A → A → A)
    (hs : ∀ i j, (e i).val < 2 → (e j).val < 2 → (e (L i j)).val < 2)
    (hr : ∀ i, Function.Bijective (L i)) (hc : ∀ j, Function.Bijective (fun i => L i j)) :
    HasSub m := by
  refine ⟨fun i j => e (L (e.symm i) (e.symm j)), ?_, ?_, ?_⟩
  · intro i j hi hj
    exact hs (e.symm i) (e.symm j) (by simpa) (by simpa)
  · exact fun i => e.bijective.comp ((hr (e.symm i)).comp e.symm.bijective)
  · exact fun j => e.bijective.comp ((hc (e.symm j)).comp e.symm.bijective)

/-- In the product group the elements numbered zero and one form a subgroup. -/
private lemma even_square (n : ℕ) (hn : 0 < n) : HasSub (n*2) := by
  have : NeZero n := ⟨by omega⟩
  refine transport finProdFinEquiv (fun p q : Fin n × Fin 2 => p+q) ?_
    (fun i => (Equiv.addLeft i).bijective) (fun j => (Equiv.addRight j).bijective)
  rintro ⟨x,s⟩ ⟨y,t⟩ hx hy
  change s.val + 2*x.val < 2 at hx
  change t.val + 2*y.val < 2 at hy
  change (s+t).val + 2*(x+y).val < 2
  have h0 : x = 0 := Fin.ext (by rw [Fin.val_zero]; omega)
  have h1 : y = 0 := Fin.ext (by rw [Fin.val_zero]; omega)
  rw [h0, h1, zero_add, Fin.val_zero, mul_zero, add_zero]
  exact (s+t).isLt

/-- Move two old outputs into new positions, using the new symbols in their place. -/
private def moveTwo {A : Type} [DecidableEq A] (f : A → A) (p q : A) :
    (Fin 2 ⊕ A) → (Fin 2 ⊕ A)
  | inl t => inr (f (if t = 0 then p else q))
  | inr i => if i = p then inl 0 else if i = q then inl 1 else inr (f i)

private lemma moveTwo_bij {A : Type} [Fintype A] [DecidableEq A] (f : A → A)
    (hf : Function.Bijective f) (p q : A) (hne : q ≠ p) : Function.Bijective (moveTwo f p q) := by
  apply Finite.surjective_iff_bijective.mp
  rintro (t|z)
  · fin_cases t
    · exact ⟨inr p, by simp [moveTwo]⟩
    · exact ⟨inr q, by simp [moveTwo,hne]⟩
  obtain ⟨i,rfl⟩ := hf.2 z
  by_cases hp : i = p
  · exact ⟨inl 0, by simp [moveTwo,hp]⟩
  by_cases hq : i = q
  · exact ⟨inl 1, by simp [moveTwo,hq]⟩
  exact ⟨inr i, by simp [moveTwo,hp,hq]⟩

variable {n : ℕ} [NeZero n]

omit [NeZero n] in
private lemma double_sub_bij (ho : n % 2 = 1) :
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
  rw [val,val] at h
  apply Fin.ext
  split_ifs at h <;> omega

private lemma step_ne (hn : 1 < n) (x : Fin n) : x+1 ≠ x := by
  intro he
  have h : (1 : Fin n) = 0 := add_left_cancel
    (show x+1 = x+0 from he.trans (add_zero x).symm)
  have := congrArg Fin.val h
  rw [Fin.val_one', Fin.val_zero, Nat.mod_eq_of_lt hn] at this
  contradiction

/-- When n is odd, the two transversals (x,x) and (x,x+1) of the cyclic
square have labels 2x and 2x+1. Replace them by two new symbols. -/
private def enlarge : (Fin 2 ⊕ Fin n) → (Fin 2 ⊕ Fin n) → (Fin 2 ⊕ Fin n)
  | inl t, inl u => inl (t+u)
  | inl t, inr y => inr ((if t = 0 then y else y-1) + y)
  | inr x, inl u => inr (x + (if u = 0 then x else x+1))
  | inr x, inr y => if y = x then inl 0 else if y = x+1 then inl 1 else inr (x+y)

private lemma rows (hn : 1 < n) (ho : n % 2 = 1) (i : Fin 2 ⊕ Fin n) :
    Function.Bijective (enlarge i) := by
  rcases i with t|x
  · let f := fun y : Fin n => (if t = 0 then y else y-1) + y
    have hf : Function.Bijective f := by
      by_cases he : t = 0
      · simpa only [f,he,if_pos] using double_sub_bij ho
      · simp only [f,if_neg he,sub_add_eq_add_sub]
        exact (Equiv.subRight (1 : Fin n)).bijective.comp (double_sub_bij ho)
    have e : enlarge (inl t : Fin 2 ⊕ Fin n) = Sum.map (t+·) f := by
      funext j
      cases j <;> rfl
    rw [e]
    exact Finite.injective_iff_bijective.mp
      (Sum.map_injective.mpr ⟨(Equiv.addLeft t).injective,hf.1⟩)
  · have e : enlarge (inr x) = moveTwo (x+·) x (x+1) := by
      funext j
      cases j <;> rfl
    rw [e]
    exact moveTwo_bij _ (Equiv.addLeft x).bijective _ _ (step_ne hn x)

private lemma cols (hn : 1 < n) (ho : n % 2 = 1) (j : Fin 2 ⊕ Fin n) :
    Function.Bijective (fun i => enlarge i j) := by
  rcases j with t|y
  · let f := fun x : Fin n => x + (if t = 0 then x else x+1)
    have hf : Function.Bijective f := by
      by_cases he : t = 0
      · simpa only [f,he,if_pos] using double_sub_bij ho
      · simp only [f,if_neg he,← add_assoc]
        exact (Equiv.addRight (1 : Fin n)).bijective.comp (double_sub_bij ho)
    have e : (fun i : Fin 2 ⊕ Fin n => enlarge i (inl t)) = Sum.map (·+t) f := by
      funext i
      cases i <;> rfl
    rw [e]
    exact Finite.injective_iff_bijective.mp
      (Sum.map_injective.mpr ⟨(Equiv.addRight t).injective,hf.1⟩)
  · have e : (fun i => enlarge i (inr y)) = moveTwo (·+y) y (y-1) := by
      funext i
      cases i with
      | inl t => rfl
      | inr x =>
        have h1 : y = x ↔ x = y := eq_comm
        have h2 : y = x+1 ↔ x = y-1 := eq_comm.trans eq_sub_iff_add_eq.symm
        simp only [enlarge,moveTwo,h1,h2]
    rw [e]
    exact moveTwo_bij _ (Equiv.addRight y).bijective _ _
      (fun he => step_ne hn y (sub_eq_iff_eq_add.mp he).symm)

private lemma odd_sub_square (n : ℕ) (hn : 1 < n) (ho : n % 2 = 1) : HasSub (2+n) := by
  have : NeZero n := ⟨by omega⟩
  refine transport finSumFinEquiv enlarge ?_ (rows hn ho) (cols hn ho)
  rintro (i|x) (j|y) hi hj
  · rw [enlarge,finSumFinEquiv_apply_left,Fin.val_castAdd]
    exact (i+j).isLt
  · rw [finSumFinEquiv_apply_right,Fin.val_natAdd] at hj
    omega
  · rw [finSumFinEquiv_apply_right,Fin.val_natAdd] at hi
    omega
  · rw [finSumFinEquiv_apply_right,Fin.val_natAdd] at hi
    omega

end SubConstruction

/-- A Latin square containing a prescribed two-by-two subsquare exists
at every order at least four. -/
theorem sub_latin (m : ℕ) (hm : 4 ≤ m) :
    ∃ L : Fin m → Fin m → Fin m, (∀ i j, i.val < 2 → j.val < 2 → (L i j).val < 2) ∧
      (∀ i, Function.Bijective (L i)) ∧ (∀ j, Function.Bijective (fun i => L i j)) := by
  change SubConstruction.HasSub m
  by_cases h : m % 2 = 0
  · have e : m/2*2 = m := by omega
    exact e ▸ SubConstruction.even_square (m/2) (by omega)
  have e : 2+(m-2) = m := by omega
  exact e ▸ SubConstruction.odd_sub_square (m-2) (by omega) (by omega)

end NumberCube.Frame
