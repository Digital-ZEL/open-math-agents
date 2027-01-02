import Read64
import Number64
namespace Raw64
open scoped Classical
open Policy Link64 Exchange7 Trace64 Targets Successor64 Read64 Witness64
structure Move where
  pivot : Nat
  targets : Mask64.M
  skip : Mask64.M
  extra : Nat
  fresh : Nat

def survivorAt (R : Rows) (m : Move) (x : Nat) :=
  flag R x && decide (x ≠ m.pivot)

def freshAt (R : Rows) (m : Move) (x : Nat) :=
  decide (R.length ≤ x ∧ x ≠ m.pivot)

def attachAt (R : Rows) (m : Move) (x : Nat) :=
  freshAt R m x || (flag R x && m.targets.getLsbD x)

def update (R : Rows) (m : Move) (n : Nat) : Raw n where
  live x := survivorAt R m x || freshAt R m x
  edge x y := pair Codec64.Row.edges R x y ||
    (decide (x.val = m.pivot) && attachAt R m y) ||
    (decide (y.val = m.pivot) && attachAt R m x)
  ban x y := survivorAt R m x && survivorAt R m y &&
    (pair Codec64.Row.bans R x y ||
     (decide (x.val ≠ y.val) && (m.skip.getLsbD x || m.skip.getLsbD y)))

def build (k : Key) (m : Move) : Cert64.Child :=
  let rows := (Codec64.parse k).rows
  let n := rows.length + m.extra + m.fresh
  ⟨n,update rows m n⟩

variable {V : Type} [Fintype V] (E : Rel V) (P : V → Prop) (B : Rel V)
    (v : V) (skip : V → Prop)

noncomputable def description (idx : V → Nat) (size : Nat) : Move :=
  ⟨if known E P v then idx v else size,mask idx (target E P v),
    mask idx (fun x => live E P x ∧ skip x),
    if known E P v then 0 else 1,num (born E P v)⟩

theorem verified (G : Graph E) (a : Codec64.Layout (visible E P B))
    (idx : V → Nat) (labels : ∀ u : Known E P, idx u.val = (a.index u).val) :
    Codec64.isomorphic (visible E (add P v) (putBan E P v B skip))
      (graph (build (Codec64.encode a.rows) (description E P v skip idx a.rows.length)).2) := by
  let m := description E P v skip idx a.rows.length
  let n := a.rows.length + m.extra + m.fresh
  unfold build
  rw [Codec64.roundtrip]
  change Codec64.isomorphic _ (graph (update a.rows m n))
  obtain ⟨lab,ext⟩ := Number64.verified E P v G B a
  obtain ⟨orig,outside,unseen,bd,inj,surj⟩ := ext m.extra rfl
  have oldLabel (x : V) (h : known E P x) : lab x = idx x :=
    (orig ⟨x,h⟩).trans (labels ⟨x,h⟩).symm
  have pv : lab v = m.pivot := by
    change lab v = if known E P v then idx v else a.rows.length
    split
    · exact oldLabel v ‹_›
    · exact unseen ‹_›
  have kv : known E (add P v) v := .inl (.inr rfl)
  have same (x : Known E (add P v)) : lab x.val = m.pivot ↔ x.val = v := by
    rw [← pv]
    exact ⟨inj _ _ x.property kv,fun e => congrArg lab e⟩
  obtain ⟨status,edges,bans⟩ := Read64.verified E P B G a lab orig outside
  have survive (x : Known E (add P v)) :
      survivorAt a.rows m (lab x.val) = true ↔ survivor E P v x.val := by
    simp only [survivorAt,Bool.and_eq_true,status,decide_eq_true_eq,ne_eq,same,survivor]
  have fresh (x : Known E (add P v)) :
      freshAt a.rows m (lab x.val) = true ↔ born E P v x.val := by
    simp only [freshAt,decide_eq_true_eq,ne_eq,same]
    constructor
    · rintro ⟨l,ne⟩
      rcases (Number64.knownStep E P v G _).mp x.property with h|e|b
      · rw [orig ⟨x.val,h⟩] at l; omega
      · exact (ne e).elim
      · exact b
    · exact fun h => ⟨outside _ h.2,fun e => G.ir v (by have t := h.1; rw [e] at t; exact t)⟩
  have test (A : V → Prop) (sub : ∀ z, A z → live E P z)
      (x : V) (h : live E P x) : (mask idx A).getLsbD (lab x) = true ↔ A x := by
    have small : lab x < 128 := by
      rw [orig ⟨x,.inr h⟩]; have := a.bound; omega
    rw [code idx A _ small]
    constructor
    · rintro ⟨y,eq,hy⟩
      have e := (oldLabel y (.inr (sub y hy))).trans eq
      have f : y = x := inj _ _ ((Number64.knownStep E P v G _).mpr (.inl (.inr (sub y hy))))
        ((Number64.knownStep E P v G _).mpr (.inl (.inr h))) e
      exact f ▸ hy
    · exact fun hx => ⟨x,(oldLabel x (.inr h)).symm,hx⟩
  have attach (x : Known E (add P v)) :
      attachAt a.rows m (lab x.val) = true ↔ attached E P v x.val := by
    simp only [attachAt,Bool.or_eq_true,Bool.and_eq_true,fresh,status,attached]
    by_cases h : live E P x.val
    · have mt : m.targets = mask idx (target E P v) := rfl
      rw [mt,
        test (target E P v) (fun _ t => t.2) _ h]; tauto
    · simp [h,target]
  let f : Known E (add P v) → Fin n := fun x => ⟨lab x.val,bd _ x.property⟩
  have bij : Function.Bijective f := by
    constructor
    · exact fun x y e => Subtype.ext (inj _ _ x.property y.property (congrArg Fin.val e))
    · intro i
      obtain ⟨x,h,l⟩ := surj i.val i.isLt
      exact ⟨⟨x,h⟩,Fin.ext l⟩
  let e := Equiv.ofBijective f bij
  refine ⟨f,e.symm,e.symm_apply_apply,e.apply_symm_apply,?_,?_,?_⟩
  · intro x
    apply Bool.eq_iff_iff.mpr
    change decide (live E (add P v) x.val) = true ↔
      (survivorAt a.rows m (lab x.val) || freshAt a.rows m (lab x.val)) = true
    rw [decide_eq_true_iff,Bool.or_eq_true,survive,fresh,Policy.frontier E P G]
    unfold survivor born
    tauto
  · intro x y
    change old E (add P v) x.val y.val ↔ (update a.rows m n).edge (f x) (f y) = true
    rw [← Successor64.edges E P v G]
    simp only [update,f,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq,edges,same,attach,putEdge]
    tauto
  · intro x y
    change putBan E P v B skip x.val y.val ↔ (update a.rows m n).ban (f x) (f y) = true
    have eq : lab x.val = lab y.val ↔ x.val = y.val :=
      ⟨inj _ _ x.property y.property,fun h => congrArg lab h⟩
    simp only [update,f,Bool.and_eq_true,Bool.or_eq_true,survive,bans,decide_eq_true_eq,ne_eq,eq]
    by_cases hx : live E P x.val
    · by_cases hy : live E P y.val
      · have sk : m.skip = mask idx (fun z => live E P z ∧ skip z) := rfl
        rw [sk,test _ (fun _ h => h.1) _ hx,test _ (fun _ h => h.1) _ hy]
        have kx : known E P x.val := .inr hx
        have ky : known E P y.val := .inr hy
        unfold putBan survivor
        tauto
      · simp [putBan,survivor,hy]
    · simp [putBan,survivor,hx]
end Raw64
