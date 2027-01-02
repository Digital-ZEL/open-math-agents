import Link64
namespace Number64
open Policy Exchange7 Link64 Targets
open scoped Classical
variable {V : Type} [Fintype V] (E : Rel V) (P : V → Prop) (v : V)

theorem knownStep (G : Graph E) (x : V) :
    known E (add P v) x ↔ known E P x ∨ x = v ∨ born E P v x := by
  unfold known
  rw [Policy.frontier E P G]
  unfold add born known
  tauto

theorem verified (G : Graph E) (B : Rel V) (a : Codec64.Layout (visible E P B)) :
    ∃ lab : V → Nat, ∀ extra : Nat, extra = (if known E P v then 0 else 1) →
      let n := a.rows.length + extra + num (born E P v)
      (∀ u : Known E P, lab u.val = (a.index u).val) ∧
      (∀ x, ¬ known E P x → a.rows.length ≤ lab x) ∧
      (¬ known E P v → lab v = a.rows.length) ∧
      (∀ x, known E (add P v) x → lab x < n) ∧
      (∀ x y, known E (add P v) x → known E (add P v) y → lab x = lab y → x = y) ∧
      (∀ i, i < n → ∃ x, known E (add P v) x ∧ lab x = i) := by
  let F := Finset.univ.filter (born E P v)
  let base := a.rows.length + (if known E P v then 0 else 1)
  let lab := fun x => if h : known E P x then (a.index ⟨x,h⟩).val
    else if h : x ∈ F then base + (F.equivFin ⟨x,h⟩).val else a.rows.length
  have orig (u : Known E P) : lab u.val = (a.index u).val := by
    simp [lab,u.property]
  have out (x : V) (h : ¬known E P x) : a.rows.length ≤ lab x := by
    simp only [lab,dif_neg h]
    unfold base
    split <;> omega
  have piv (h : ¬known E P v) : lab v = a.rows.length := by
    have no : v ∉ F := fun m => G.ir v (Finset.mem_filter.mp m).2.1
    simp [lab,h,no]
  have fresh (x : V) (h : x ∈ F) : lab x = base + (F.equivFin ⟨x,h⟩).val := by
    simp [lab,(Finset.mem_filter.mp h).2.2,h]
  have kind (x : V) (h : known E (add P v) x) :
      known E P x ∨ (x = v ∧ ¬known E P v) ∨ x ∈ F := by
    rw [knownStep E P v G] at h
    rcases h with t|rfl|b
    · exact .inl t
    · by_cases t : known E P x
      · exact .inl t
      · exact .inr (.inl ⟨rfl,t⟩)
    · exact .inr (.inr (Finset.mem_filter.mpr ⟨Finset.mem_univ _,b⟩))
  have small (x : V) (h : known E P x) : lab x < a.rows.length := by
    rw [orig ⟨x,h⟩]; exact Fin.isLt _
  have high (x : V) (h : x ∈ F) : base ≤ lab x := by rw [fresh x h]; omega
  have b : a.rows.length ≤ base := Nat.le_add_right _ _
  refine ⟨lab,?_⟩
  intro extra eq
  subst extra
  change _ ∧ _ ∧ _ ∧ (∀ x, _ → lab x < base + F.card) ∧ _ ∧
    (∀ i, i < base + F.card → ∃ x, _ ∧ _)
  refine ⟨orig,out,piv,?_,?_,?_⟩
  · intro x hx
    rcases kind x hx with h|⟨ex,t⟩|h
    · exact Nat.lt_of_lt_of_le (small _ h) (by omega)
    · rw [ex,piv t]; simp [base,t]; omega
    · rw [fresh x h]; omega
  · intro x y hx hy e
    rcases kind x hx with h|⟨ex,t⟩|h <;> rcases kind y hy with k|⟨ey,u⟩|k
    · rw [orig ⟨x,h⟩,orig ⟨y,k⟩] at e
      have p := congrArg a.name (Fin.ext e)
      rw [a.right,a.right] at p
      exact congrArg Subtype.val p
    · have := small _ h; rw [ey,piv u] at e; omega
    · have := small _ h; have := high _ k; omega
    · have := small _ k; rw [ex,piv t] at e; omega
    · exact ex.trans ey.symm
    · have l := high _ k; simp [base,t] at l; rw [ex,piv t] at e; omega
    · have := small _ k; have := high _ h; omega
    · have l := high _ h; simp [base,u] at l; rw [ey,piv u] at e; omega
    · rw [fresh x h,fresh y k] at e
      exact congrArg Subtype.val (F.equivFin.injective (Fin.ext (Nat.add_left_cancel e)))
  · intro i hi
    by_cases l : i < a.rows.length
    · let j : Fin a.rows.length := ⟨i,l⟩
      refine ⟨(a.name j).val,(knownStep E P v G _).mpr (.inl (a.name j).property),?_⟩
      rw [orig,a.left]
    by_cases m : i < base
    · have h : ¬known E P v := by intro t; simp [base,t] at m; omega
      refine ⟨v,(knownStep E P v G _).mpr (.inr (.inl rfl)),?_⟩
      rw [piv h]; simp [base,h] at m; omega
    let j : Fin F.card := ⟨i-base,by omega⟩
    let x := F.equivFin.symm j
    refine ⟨x.val,(knownStep E P v G _).mpr (.inr (.inr (Finset.mem_filter.mp x.property).2)),?_⟩
    rw [fresh _ x.property]
    simp [x,j,Nat.add_sub_of_le (Nat.le_of_not_lt m)]
end Number64
