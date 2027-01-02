import Bags

namespace Policy
open Exchange7
variable {V : Type}
abbrev Rel (V : Type) := V → V → Prop
abbrev OrderRule (V : Type) := (V → Prop) → Rel V → V → Nat

structure Graph (E : Rel V) : Prop where
  sym : ∀ {a b}, E a b → E b a
  ir : ∀ a, ¬ E a a
  cap : ∀ {v a b x y}, E v a → E v b → E v x → E v y →
    a = b ∨ a = x ∨ a = y ∨ b = x ∨ b = y ∨ x = y

variable (E : Rel V) (P : V → Prop)

def forced (v : V) := live E P v ∧
  ∃ a b, P a ∧ P b ∧ a ≠ b ∧ E v a ∧ E v b

def linked (v : V) := live E P v ∧ ∃ u, live E P u ∧ E v u

def first (r : V → Nat) (A : V → Prop) (v : V) :=
  A v ∧ ∀ u, A u → r v ≤ r u

def atMostOne (v : V) := ∀ x y, ¬ known E P x → ¬ known E P y → E v x → E v y → x = y

def branch (r : V → Nat) (v : V) (skip : V → Prop) : Prop :=
  (first r (forced E P) v ∧ atMostOne E P v ∧ skip = (fun _ => False)) ∨
  ((¬ ∃ u, forced E P u) ∧
    ((first r (linked E P) v ∧ atMostOne E P v ∧ skip = (fun u => r u < r v)) ∨
     ((¬ ∃ u, linked E P u) ∧ skip = (fun _ => True))))

def bans (B : Rel V) (v : V) (skip : V → Prop) : Rel V :=
  fun x y => live E P x ∧ live E P y ∧ x ≠ v ∧ y ≠ v ∧ x ≠ y ∧
    (B x y ∨ skip x ∨ skip y)

def safe (B : Rel V) := ∀ x y, B x y → ¬ E x y

def step (B : Rel V) (r : V → Nat) (v : V) (skip : V → Prop) : Prop :=
  ¬ P v ∧ branch E P r v skip ∧
  (∀ u, live E P u → E v u → ¬ B v u ∧ (live E P v → ¬ skip u)) ∧
  safe E (bans E P B v skip) ∧
  (∀ x, live E (add P v) x ↔
    (live E P x ∧ x ≠ v) ∨ (¬ known E P x ∧ E v x))

theorem frontier (G : Graph E) (v : V) (x : V) :
    live E (add P v) x ↔ (live E P x ∧ x ≠ v) ∨ (¬ known E P x ∧ E v x) := by
  constructor
  · rintro ⟨hx,y,hy,he⟩
    by_cases old : live E P x
    · exact .inl ⟨old, fun h => hx (.inr h)⟩
    refine .inr ⟨fun k => k.elim (fun h => hx (.inl h)) old, ?_⟩
    rcases hy with h|rfl
    · exact (old ⟨fun q => hx (.inl q),y,h,he⟩).elim
    · exact he
  · rintro (⟨⟨h,y,q,e⟩,ne⟩|⟨h,e⟩)
    · exact ⟨fun t => t.elim h ne,y,.inl q,e⟩
    · exact ⟨fun t => t.elim (fun q => h (.inl q)) (fun eq => G.ir v (eq ▸ e)),v,.inr rfl,e⟩

theorem qualify (G : Graph E) {v : V} (h : forced E P v ∨ linked E P v) :
    atMostOne E P v := by
  have two : ∃ a b, known E P a ∧ known E P b ∧ a ≠ b ∧ E v a ∧ E v b := by
    rcases h with ⟨_,a,b,ha,hb,ne,ea,eb⟩|⟨⟨_,a,ha,ea⟩,b,hb,eb⟩
    · exact ⟨a,b,.inl ha,.inl hb,ne,ea,eb⟩
    · exact ⟨a,b,.inl ha,.inr hb,fun eq => hb.1 (eq ▸ ha),G.sym ea,eb⟩
  obtain ⟨a,b,ha,hb,ne,ea,eb⟩ := two
  intro x y hx hy ex ey
  rcases G.cap ea eb ex ey with e|e|e|e|e|e
  · exact (ne e).elim
  · exact (hx (e ▸ ha)).elim
  · exact (hy (e ▸ ha)).elim
  · exact (hx (e ▸ hb)).elim
  · exact (hy (e ▸ hb)).elim
  · exact e

theorem admitted (G : Graph E) {B : Rel V} (ok : safe E B)
    {r : V → Nat} {v : V} {skip : V → Prop}
    (out : ¬ P v) (br : branch E P r v skip) : step E P B r v skip := by
  have no : ∀ u, skip u → ¬ linked E P u := by
    intro u sk hu
    rcases br with ⟨_,_,eq⟩|⟨_,⟨f,_,eq⟩|⟨none,_⟩⟩
    · subst skip; exact sk
    · subst skip; exact Nat.not_lt_of_ge (f.2 u hu) sk
    · exact none ⟨u,hu⟩
  refine ⟨out,br,?_,?_,frontier E P G v⟩
  · intro u hu e
    exact ⟨fun b => ok v u b e,fun hv sk => no u sk ⟨hu,v,hv,G.sym e⟩⟩
  · rintro x y ⟨hx,hy,_,_,_,b|s|s⟩ e
    · exact ok x y b e
    · exact no x s ⟨hx,y,hy,e⟩
    · exact no y s ⟨hy,x,hx,G.sym e⟩

def follows (rank : OrderRule V) : (V → Prop) → Rel V → List V → Prop
  | _, _, [] => True
  | Q, B, v::vs => ∃ skip, step E Q B (rank Q B) v skip ∧
      follows rank (add Q v) (bans E Q B v skip) vs

theorem present {w : Nat} {L : List V} {v : V}
    (h : route E w P L) (outside : ¬ P v) : v ∈ L := by
  induction L generalizing P with
  | nil => exact (outside (h.2 v)).elim
  | cons x xs ih =>
    by_cases eq : v = x
    · exact List.mem_cons.mpr (.inl eq)
    · exact List.mem_cons.mpr (.inr (ih _ h.2.2 (fun t => t.elim outside eq)))

theorem least [Fintype V] (A : V → Prop) (r : V → Nat) (h : ∃ u, A u) :
    ∃ v, first r A v := by
  classical
  let S := Finset.univ.filter A
  obtain ⟨u,hu⟩ := h
  obtain ⟨v,hv,hm⟩ := S.exists_min_image r ⟨u,by simp [S,hu]⟩
  exact ⟨v,(Finset.mem_filter.mp hv).2,fun y hy => hm y (by simp [S,hy])⟩

theorem normalize [Fintype V] (G : Graph E) (rank : OrderRule V) (w m : Nat)
    (B : Rel V) (ok : safe E B) (L : List V) (len : L.length = m) (h : route E w P L) :
    ∃ T, T.length = m ∧ route E w P T ∧ follows E rank P B T := by
  classical
  induction m generalizing P B L with
  | zero =>
    have eq := List.length_eq_zero_iff.mp len
    subst L; exact ⟨[],rfl,h,trivial⟩
  | succ m ih =>
    have finish (v : V) (skip : V → Prop) (vs : List V)
        (br : branch E P (rank P B) v skip)
        (r : route E w P (v::vs)) (sz : vs.length = m) :
        ∃ T, T.length = m+1 ∧ route E w P T ∧ follows E rank P B T := by
      have a := admitted E P G ok r.2.1 br
      obtain ⟨us,hs,hr,hf⟩ := ih (add P v) _ a.2.2.2.1 vs sz r.2.2
      exact ⟨v::us,by simp [hs],⟨r.1,r.2.1,hr⟩,skip,a,hf⟩
    have force (v : V) (skip : V → Prop) (active : live E P v)
        (q : atMostOne E P v) (br : branch E P (rank P B) v skip) :
        ∃ T, T.length = m+1 ∧ route E w P T ∧ follows E rank P B T := by
      apply finish v skip (L.erase v) br (verified E P v w active q L h)
      rw [List.length_erase_of_mem (present E P h active.1),len]
      omega
    by_cases f : ∃ u, forced E P u
    · obtain ⟨v,hv⟩ := least _ (rank P B) f
      have q := qualify E P G (.inl hv.1)
      exact force v _ hv.1.1 q (.inl ⟨hv,q,rfl⟩)
    by_cases k : ∃ u, linked E P u
    · obtain ⟨v,hv⟩ := least _ (rank P B) k
      have q := qualify E P G (.inr hv.1)
      exact force v _ hv.1.1 q (.inr ⟨f,.inl ⟨hv,q,rfl⟩⟩)
    cases L with
    | nil => simp at len
    | cons v vs =>
      exact finish v _ vs (.inr ⟨f,.inr ⟨k,rfl⟩⟩) h (by simpa using len)

theorem verified [Fintype V] (G : Graph E) (rank : OrderRule V)
    {w n : Nat} (B : Fin n → Finset V) (d : Bags.Decomp E w n B) :
    ∃ T, route E w (fun _ => False) T ∧ follows E rank (fun _ => False) (fun _ _ => False) T := by
  obtain ⟨L,h⟩ := Bags.verified B d
  obtain ⟨T,_,r,f⟩ := normalize E _ G rank w L.length (fun _ _ => False) (fun _ _ h => False.elim h) L rfl h
  exact ⟨T,r,f⟩
end Policy
