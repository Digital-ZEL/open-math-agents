import Filters64
namespace Pivot64
open Exchange7 Targets Policy Trace64 Filters64
open scoped Classical
variable {V : Type} [Fintype V] (E : Rel V)

def saturated (P : V → Prop) (u : V) :=
  ∃ a b c, P a ∧ P b ∧ P c ∧ E u a ∧ E u b ∧ E u c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c

def possible (P : V → Prop) (B : Rel V) (v : V) (skip : V → Prop) (lo : Nat) (u : V) :=
  survivor E P v u ∧ ¬ B v u ∧ ¬ saturated E P u ∧ (live E P v → ¬ skip u) ∧
  3 - num (seen E P v) ≠ lo ∧ ¬ Reject (old E P) v u 1 (fun _ => False)

def fits (P : V → Prop) (v : V) (lo hi : Nat) :=
  (lo = 0 ∧ hi = 1 ∧ (forced E P v ∨ linked E P v)) ∨
  (lo = 2 ∧ hi = 2 ∧ live E P v ∧ num (target E P v) = 0) ∨
  (lo = 0 ∧ hi = 3 ∧ ¬ known E P v)

def accepts (P : V → Prop) (B : Rel V) (v : V) (skip : V → Prop) (w : Nat) :=
  ∃ lo hi, fits E P v lo hi ∧
    let need := 3 - num (seen E P v)
    let spare := w - num (survivor E P v)
    let possibleSet := possible E P B v skip lo
    let used := num (target E P v)
    lo ≤ need ∧ lo ≤ spare ∧
    (∀ u, target E P v u → possibleSet u) ∧
    need ≤ num possibleSet + min hi spare ∧
    used ≤ need ∧ lo ≤ need - used ∧ need - used ≤ min hi spare ∧
    need - used = num (born E P v) ∧
    (∀ u t, target E P v u → target E P v t → u ≠ t →
       ¬ Reject (old E P) u t 2 (fun z => z = v))

theorem pivot (G : Graph E) {P : V → Prop} {B : Rel V} {v : V} {skip : V → Prop}
    {w : Nat} {r : V → Nat} (c : counts E P v w) (t : tests E P v)
    (s : step E P B r v skip) : accepts E P B v skip w := by
  obtain ⟨sum,width,cases⟩ := c
  have choice : ∃ lo hi, fits E P v lo hi ∧ lo ≤ num (born E P v) ∧
      num (born E P v) ≤ hi := by
    rcases cases with ⟨f,_,h⟩|⟨l,_,h⟩|⟨a,_,b,h⟩|⟨a,_,h⟩
    · exact ⟨0,1,.inl ⟨rfl,rfl,.inl f⟩,Nat.zero_le _,h⟩
    · exact ⟨0,1,.inl ⟨rfl,rfl,.inr l⟩,Nat.zero_le _,h⟩
    · exact ⟨2,2,.inr (.inl ⟨rfl,rfl,a,b⟩),by omega,by omega⟩
    · exact ⟨0,3,.inr (.inr ⟨rfl,rfl,a⟩),Nat.zero_le _,h⟩
  obtain ⟨lo,hi,fit,lower,upper⟩ := choice
  obtain ⟨odd,pair⟩ := Filters64.verified E G P v t
  have sub : ∀ u, target E P v u → possible E P B v skip lo u := by
    intro u hu
    obtain ⟨b,d⟩ := s.2.2.1 u hu.2 hu.1
    have positive : 0 < num (target E P v) :=
      Finset.card_pos.mpr ⟨u,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hu⟩⟩
    exact ⟨⟨hu.2,fun eq => G.ir v (eq ▸ hu.1)⟩,b,t.1 u hu,d,by omega,odd u hu⟩
  have bound : num (target E P v) ≤ num (possible E P B v skip lo) := by
    apply Finset.card_le_card
    intro u hu
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,sub u (Finset.mem_filter.mp hu).2⟩
  exact ⟨lo,hi,fit,by omega,by omega,sub,by omega,by omega,by omega,by omega,by omega,pair⟩

def feasible (rank : OrderRule V) (w : Nat) : (V → Prop) → Rel V → List V → Prop
  | _,_,[] => True
  | P,B,v::vs => ∃ skip, step E P B (rank P B) v skip ∧ accepts E P B v skip w ∧
      feasible rank w (add P v) (bans E P B v skip) vs

theorem lift (G : Graph E) (rank : OrderRule V) (w : Nat)
    (P : V → Prop) (B : Rel V) (L : List V) (h : legal E rank w P B L) :
    feasible E rank w P B L := by
  induction L generalizing P B with
  | nil => trivial
  | cons v vs ih =>
    obtain ⟨c,t,skip,s,tail⟩ := h
    exact ⟨skip,s,pivot E G c t s,ih _ _ tail⟩

theorem verified (G : Graph E) (degree : ∀ x, num (E x) = 3) (clean : avoids E)
    (rank : OrderRule V) {w n : Nat} (B : Fin n → Finset V) (d : Bags.Decomp E w n B) :
    ∃ T, route E w (fun _ => False) T ∧ feasible E rank w (fun _ => False) (fun _ _ => False) T := by
  obtain ⟨T,h,l⟩ := Trace64.verified E G degree clean rank B d
  exact ⟨T,h,lift E G rank w _ _ T l⟩
end Pivot64
