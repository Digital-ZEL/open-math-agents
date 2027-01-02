import Cert64
namespace Read64
open scoped Classical
open Link64 Exchange7 Policy Trace64
abbrev Rows := List Codec64.Row

def flag (rows : Rows) (i : Nat) :=
  if h : i < rows.length then rows[i].active else false

def upper (f : Codec64.Row → List Codec64.Index) (rows : Rows) (i j : Nat) :=
  if h : i < j ∧ j < rows.length ∧ i < 126 then
    decide ((⟨i,h.2.2⟩ : Codec64.Index) ∈ f rows[j]) else false

def pair (f : Codec64.Row → List Codec64.Index) (rows : Rows) (i j : Nat) :=
  upper f rows i j || upper f rows j i

theorem bit (f : Codec64.Row → List Codec64.Index) (rows : Rows)
    (b : rows.length ≤ 126) (i j : Fin rows.length) :
    upper f rows i j = true ↔ i.val < j.val ∧
      (⟨i.val,by omega⟩ : Codec64.Index) ∈ f (rows.get j) := by
  by_cases h : i.val < j.val
  · simp [upper,h,j.isLt,show i.val < 126 by omega,List.get_eq_getElem]
  · simp [upper,h]

variable {V : Type} (E : Rel V) (P : V → Prop) (B : Rel V)

theorem verified (G : Graph E)
    (a : Codec64.Layout (visible E P B)) (lab : V → Nat)
    (indices : ∀ u : Known E P, lab u.val = (a.index u).val)
    (outside : ∀ x, ¬known E P x → a.rows.length ≤ lab x) :
    (∀ x, flag a.rows (lab x) = true ↔ live E P x) ∧
    (∀ x y, pair Codec64.Row.edges a.rows (lab x) (lab y) = true ↔ old E P x y) ∧
    (∀ x y, pair Codec64.Row.bans a.rows (lab x) (lab y) = true ↔ (B x y ∧ known E P x ∧ known E P y)) := by
  have read (f : Codec64.Row → List Codec64.Index) (R : Rel V)
      (support : ∀ x y, R x y → known E P x ∧ known E P y)
      (rows : ∀ i j : Fin a.rows.length, R (a.name i).val (a.name j).val ↔
        pair f a.rows i j = true) (x y : V) :
      pair f a.rows (lab x) (lab y) = true ↔ R x y := by
    by_cases hx : known E P x
    · by_cases hy : known E P y
      · rw [indices ⟨x,hx⟩,indices ⟨y,hy⟩,← rows,a.right,a.right]
      · have n : ¬R x y := fun e => hy (support _ _ e).2
        have := outside y hy
        simp [n,pair,upper,show ¬lab y < a.rows.length by omega,
          show ¬lab y < lab x by have t := indices ⟨x,hx⟩; simp at t; omega]
    · have n : ¬R x y := fun e => hx (support _ _ e).1
      have := outside x hx
      unfold pair upper
      split <;> split <;> first | omega | simp [n]
  refine ⟨?_,read _ _ ?_ ?_,read _ _ ?_ ?_⟩
  · intro x
    by_cases h : known E P x
    · rw [indices ⟨x,h⟩]
      have eq := a.status (a.index ⟨x,h⟩)
      rw [a.right] at eq
      unfold flag
      rw [dif_pos (Fin.isLt _),← List.get_eq_getElem,← eq]
      exact decide_eq_true_iff
    · have n : ¬live E P x := fun t => h (.inr t)
      simp [flag,n,Nat.not_lt.mpr (outside _ h)]
  · rintro x y ⟨e,h|h⟩
    · exact ⟨.inl h,by by_cases t : P y; exact .inl t; exact .inr ⟨t,x,h,e⟩⟩
    · exact ⟨by by_cases t : P x; exact .inl t; exact .inr ⟨t,y,h,G.sym e⟩,.inl h⟩
  · intro i j
    rw [pair,Bool.or_eq_true,bit _ _ a.bound,bit _ _ a.bound]
    exact a.adj i j
  · exact fun _ _ h => h.2
  · intro i j
    rw [pair,Bool.or_eq_true,bit _ _ a.bound,bit _ _ a.bound]
    exact ⟨fun h => (a.forbidden i j).mp h.1,fun h => ⟨(a.forbidden i j).mpr h,(a.name i).property,(a.name j).property⟩⟩
end Read64
