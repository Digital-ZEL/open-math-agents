import Enum64
import Forced64
namespace Tally64
open scoped Classical
open Policy Exchange7 Link64 Read64 Targets Trace64 Successor64 Pivot64

def count (r : Rows) (f : Nat → Bool) :=
  ((Finset.range r.length).filter (fun i => f i = true)).card

def degree (r : Rows) (p : Nat) := count r (pair Codec64.Row.edges r p)

variable {V : Type} [Fintype V] {E : Rel V} {P : V → Prop} {B : Rel V}
variable (a : Codec64.Layout (visible E P B)) (idx : V → Nat)
variable (lab : ∀ u : Known E P, idx u.val = (a.index u).val)
include lab
theorem inj (x y : Known E P) (h : idx x.val = idx y.val) : x.val = y.val := by
  rw [lab,lab] at h
  have e := congrArg a.name (Fin.ext h)
  rw [a.right,a.right] at e
  exact congrArg Subtype.val e

theorem each (f : Nat → Bool) (ok : ∀ u : Known E P, f (idx u.val) = true) :
    (List.range a.rows.length).all f = true := by
  rw [List.all_eq_true]
  intro i hi
  have t := ok (a.name ⟨i,List.mem_range.mp hi⟩)
  rw [lab,a.left] at t
  exact t

theorem total (A : V → Prop) (sub : ∀ x, A x → known E P x) (f : Nat → Bool)
    (ok : ∀ x : Known E P, f (idx x.val) = true ↔ A x.val) :
    count a.rows f = num A := by
  symm
  unfold num count
  apply Finset.card_bij (fun x _ => idx x)
  · intro x h
    have hx := (Finset.mem_filter.mp h).2
    let u : Known E P := ⟨x,sub x hx⟩
    exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by rw [lab u]; exact Fin.isLt _),(ok u).mpr hx⟩
  · intro x hx y hy e
    exact inj a idx lab ⟨x,sub _ (Finset.mem_filter.mp hx).2⟩ ⟨y,sub _ (Finset.mem_filter.mp hy).2⟩ e
  · intro i h
    obtain ⟨hi,hf⟩ := Finset.mem_filter.mp h
    let u := a.name ⟨i,Finset.mem_range.mp hi⟩
    have eq : idx u.val = i := by unfold u; rw [lab,a.left]
    exact ⟨u.val,Finset.mem_filter.mpr ⟨Finset.mem_univ _,(ok u).mp (eq.symm ▸ hf)⟩,eq⟩

theorem bits (A : V → Prop) (sub : ∀ x, A x → known E P x) (u : Known E P) :
    (mask idx A).getLsbD (idx u.val) = true ↔ A u.val := by
  have bd : idx u.val < 128 := by rw [lab]; have := a.bound; omega
  rw [code idx A _ bd]
  constructor
  · rintro ⟨x,e,h⟩
    exact inj a idx lab ⟨x,sub x h⟩ u e ▸ h
  · exact fun h => ⟨_,rfl,h⟩

noncomputable def label (E : Rel V) (P : V → Prop) (idx : V → Nat) (n : Nat) (x : V) :=
  if known E P x then idx x else n

theorem verified (G : Graph E) (v : V) (np : ¬ P v) :
    degree a.rows (label E P idx a.rows.length v) = num (seen E P v) := by
  let l := label E P idx a.rows.length
  have same (x : Known E P) : l x.val = idx x.val := if_pos x.property
  obtain ⟨_,edge,_⟩ := Read64.verified E P B G a l
    (fun u => (same u).trans (lab u)) (fun x h => by simp [l,label,h])
  apply total a idx lab _ (fun x h => .inl h.2)
  intro x
  rw [← same x]
  change pair _ _ (l v) _ = true ↔ _
  rw [edge]
  exact ⟨fun h => ⟨h.1,h.2.resolve_left np⟩,fun h => ⟨h.1,.inr h.2⟩⟩

omit lab in
theorem room (x : V) (h : ¬ saturated E P x) : num (seen E P x) ≤ 2 := by
  by_contra! big
  obtain ⟨u,v,w,hu,hv,hw,d,e,g⟩ := Finset.two_lt_card_iff.mp big
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,seen] at hu hv hw
  exact h ⟨u,v,w,hu.2,hv.2,hw.2,hu.1,hv.1,hw.1,d,e,g⟩
end Tally64
