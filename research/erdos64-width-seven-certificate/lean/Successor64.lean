import Pivot64
import Mask64
namespace Successor64
open Policy Exchange7 Targets Trace64 Pivot64
variable {V : Type} (E : Rel V) (P : V → Prop) (v : V)

def attached (u : V) := target E P v u ∨ born E P v u

theorem attaches (u : V) : attached E P v u ↔ E v u ∧ ¬ P u := by
  unfold attached target born known live
  by_cases p : P u <;> by_cases q : ∃ x, P x ∧ E x u <;> simp [p,q]

def putEdge (x y : V) := old E P x y ∨
  (x = v ∧ attached E P v y) ∨ (y = v ∧ attached E P v x)

theorem edges (G : Graph E) (x y : V) :
    putEdge E P v x y ↔ old E (add P v) x y := by
  unfold putEdge
  rw [attaches,attaches]
  unfold old add
  constructor
  · rintro (⟨e,p⟩|⟨rfl,e,_⟩|⟨rfl,e,_⟩)
    · exact ⟨e,by tauto⟩
    · exact ⟨e,.inl (.inr rfl)⟩
    · exact ⟨G.sym e,.inr (.inr rfl)⟩
  · rintro ⟨e,((p|rfl)|(q|rfl))⟩
    · exact .inl ⟨e,.inl p⟩
    · by_cases p : P y
      · exact .inl ⟨e,.inr p⟩
      · exact .inr (.inl ⟨rfl,e,p⟩)
    · exact .inl ⟨e,.inr q⟩
    · by_cases p : P x
      · exact .inl ⟨e,.inl p⟩
      · exact .inr (.inr ⟨rfl,G.sym e,p⟩)

def putBan (B : Rel V) (skip : V → Prop) (x y : V) :=
  survivor E P v x ∧ ((B x y ∧ survivor E P v y) ∨
    (x ≠ y ∧ ((skip x ∧ survivor E P v y) ∨ (survivor E P v y ∧ skip y))))

theorem marks (B : Rel V) (skip : V → Prop) (ir : ∀ x, ¬ B x x) (x y : V) :
    putBan E P v B skip x y ↔ bans E P B v skip x y := by
  have h : B x y → x ≠ y := fun e eq => ir y (eq ▸ e)
  unfold putBan survivor bans
  tauto

def coded (idx : V → Nat) (A : V → Prop) (m : Mask64.M) :=
  ∀ i, i < 128 → (m.getLsbD i = true ↔ ∃ x, idx x = i ∧ A x)

theorem enumerate {A C : V → Prop} (sub : ∀ u, A u → C u)
    (idx : V → Nat) (m t : Mask64.M) (ct : coded idx A t) (cm : coded idx C m) :
    Mask64.Visits m t m := by
  apply (Mask64.verified m t).mpr
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  rw [BitVec.getLsbD_and]
  cases h : t.getLsbD i with
  | false => rfl
  | true =>
    obtain ⟨x,e,a⟩ := (ct i hi).mp h
    rw [(cm i hi).mpr ⟨x,e,sub x a⟩]
    rfl

open scoped Classical
noncomputable def mask (idx : V → Nat) (A : V → Prop) : Mask64.M :=
  (BitVec.ofBoolListLE (List.ofFn (fun i : Fin 128 =>
    decide (∃ x, idx x = i.val ∧ A x)))).cast List.length_ofFn

theorem code (idx : V → Nat) (A : V → Prop) : coded idx A (mask idx A) := by
  intro i hi
  unfold mask
  rw [BitVec.getLsbD_cast,BitVec.getLsbD_ofBoolListLE,List.getD_eq_getElem?_getD,List.getElem?_ofFn,dif_pos hi]
  exact decide_eq_true_iff

def selects (A C : V → Prop) :=
  ∀ idx : V → Nat, (∀ x, C x → idx x < 128) →
    (∀ x y, C x → C y → idx x = idx y → x = y) →
    Mask64.Visits (mask idx C) (mask idx A) (mask idx C) ∧
    ∀ x, C x → ((mask idx A).getLsbD (idx x) = true ↔ A x)

theorem selected {A C : V → Prop} (sub : ∀ u, A u → C u) : selects A C := by
  intro idx bound inj
  refine ⟨enumerate sub idx _ _ (code idx A) (code idx C),?_⟩
  intro x hx
  rw [code idx A _ (bound x hx)]
  constructor
  · rintro ⟨y,e,a⟩
    exact inj y x (sub y a) hx e ▸ a
  · exact fun a => ⟨x,rfl,a⟩

variable [Fintype V]
def emits (B : Rel V) (skip : V → Prop) (w : Nat) :=
  accepts E P B v skip w ∧
  (∃ lo hi, fits E P v lo hi ∧
    lo ≤ num (born E P v) ∧ num (born E P v) ≤ hi ∧
    selects (target E P v) (possible E P B v skip lo) ∧
    ∀ idx m t, coded idx (target E P v) t → coded idx (possible E P B v skip lo) m →
      Mask64.Visits m t m) ∧
  (∀ x, survivor E P v x ∨ born E P v x ↔ live E (add P v) x) ∧
  (∀ x y, putEdge E P v x y ↔ old E (add P v) x y) ∧
  (∀ x y, putBan E P v B skip x y ↔ bans E P B v skip x y)

def run (rank : OrderRule V) (w : Nat) : (V → Prop) → Rel V → List V → Prop
  | _,_,[] => True
  | Q,B,x::xs => ∃ skip, step E Q B (rank Q B) x skip ∧ emits E Q x B skip w ∧
      run rank w (add Q x) (putBan E Q x B skip) xs

theorem lift (G : Graph E) (rank : OrderRule V) (w : Nat)
    (B : Rel V) (L : List V) (ir : ∀ x, ¬ B x x) (h : feasible E rank w P B L) :
    run E rank w P B L := by
  induction L generalizing P B with
  | nil => trivial
  | cons x xs ih =>
    obtain ⟨sk,s,a,tail⟩ := h
    have mark := marks E P x B sk ir
    have eq : putBan E P x B sk = bans E P B x sk :=
      funext fun u => funext fun y => propext (mark u y)
    refine ⟨sk,s,⟨a,?_,?_,edges E P x G,mark⟩,?_⟩
    · obtain ⟨lo,hi,fit,_,_,sub,_,_,lower,upper,count,_⟩ := a
      exact ⟨lo,hi,fit,count ▸ lower,count ▸ le_trans upper (min_le_left _ _),
        selected sub, fun idx m t ct cm => enumerate sub idx m t ct cm⟩
    · intro y
      rw [s.2.2.2.2 y]
      unfold survivor born
      tauto
    · rw [eq]
      exact ih _ _ (fun u e => e.2.2.2.2.1 rfl) tail

theorem verified (G : Graph E) (degree : ∀ x, num (E x) = 3) (clean : avoids E)
    (rank : OrderRule V) {w n : Nat} (B : Fin n → Finset V) (d : Bags.Decomp E w n B) :
    ∃ T, route E w (fun _ => False) T ∧ run E rank w (fun _ => False) (fun _ _ => False) T := by
  obtain ⟨T,h,f⟩ := Pivot64.verified E G degree clean rank B d
  exact ⟨T,h,lift E _ G rank w _ T (fun _ e => e) f⟩
end Successor64
