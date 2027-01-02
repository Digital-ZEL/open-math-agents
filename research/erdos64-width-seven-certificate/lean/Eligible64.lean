import Tally64
namespace Eligible64
open scoped Classical
open Policy Exchange7 Link64 Read64 Targets Trace64 Successor64 Pivot64 Raw64 Omit64 Tally64

def check (r : Rows) (m : Move) : Bool :=
  let forcedNow := (List.range r.length).any (Forced64.must r)
  let newPivot := decide (m.pivot = r.length)
  let k := count r m.targets.getLsbD
  let later := !forcedNow && !newPivot && decide (0 < k)
  (if forcedNow then Forced64.chosen r m.pivot else newPivot || flag r m.pivot) &&
  decide (k + m.fresh = 3 - degree r m.pivot) &&
  decide (m.fresh ≤ 7 - count r (survivorAt r m)) &&
  (List.range r.length).all fun i =>
    (m.skip.getLsbD i == (flag r i && !forcedNow && (!later || decide (i < m.pivot)))) &&
    (!m.targets.getLsbD i ||
      (survivorAt r m i && decide (degree r i ≤ 2) &&
        (newPivot || !pair Codec64.Row.bans r m.pivot i) &&
        (!later || decide (m.pivot < i))))

variable {V : Type} [Fintype V] {E : Rel V} {P : V → Prop} {B : Rel V}
theorem keep (G : Graph E) (a : Codec64.Layout (visible E P B)) (idx : V → Nat)
    (lab : ∀ u : Known E P, idx u.val = (a.index u).val)
    (v : V) (sk A : V → Prop) (f : Nat) (c : candidate E P B idx v sk A f 7) :
    check a.rows (record E P idx v sk A f a.rows.length) = true := by
  let m := record E P idx v sk A f a.rows.length
  let l := label E P idx a.rows.length
  have pv : m.pivot = l v := rfl
  have same (x : Known E P) : l x.val = idx x.val := if_pos x.property
  have bound (x : Known E P) : idx x.val < a.rows.length := by rw [lab]; exact Fin.isLt _
  have np : ¬ P v := by
    rcases c.1 with ⟨h,_⟩|⟨_,⟨h,_⟩|⟨h,_⟩|⟨h,_⟩⟩
    · exact h.1.1.1
    · exact h.1
    · exact h.1
    · exact fun t => h (.inl t)
  obtain ⟨flags,_,bans⟩ := Read64.verified E P B G a l
    (fun u => (same u).trans (lab u)) (fun x h => by simp [l,label,h])
  have fl (x : Known E P) : flag a.rows (idx x.val) = true ↔ live E P x.val := by
    rw [← same x,flags]
  have surv (x : Known E P) : survivorAt a.rows m (idx x.val) = true ↔ survivor E P v x.val := by
    rw [survivorAt,Bool.and_eq_true,fl,decide_eq_true_iff,pv]
    refine and_congr_right fun _ => not_congr ⟨?_,?_⟩
    · intro eq
      by_cases h : known E P v
      · exact inj a idx lab x ⟨v,h⟩ (eq.trans (same ⟨v,h⟩))
      · rw [show l v = a.rows.length from if_neg h] at eq
        exact ((bound x).ne eq).elim
    · intro eq
      rw [← eq,same]
  have ts (x : V) (h : A x) : known E P x := .inr (c.2.1 x h).1.1
  have tg (x : Known E P) : m.targets.getLsbD (idx x.val) = true ↔ A x.val :=
    bits a idx lab A ts x
  have sg (x : Known E P) : m.skip.getLsbD (idx x.val) = true ↔ live E P x.val ∧ sk x.val :=
    bits a idx lab _ (fun _ h => .inr h.1) x
  have ct := total a idx lab A ts _ tg
  have cs := total a idx lab (survivor E P v) (fun _ h => .inr h.1) _ surv
  have dg : degree a.rows m.pivot = num (seen E P v) := Tally64.verified a idx lab G v np
  obtain ⟨_,chosen,anyF⟩ := Forced64.verified E P B G a idx lab
  let forcedNow := (List.range a.rows.length).any (Forced64.must a.rows)
  let later := !forcedNow && !decide (m.pivot = a.rows.length) && decide (0 < num A)
  have branch :
      (if forcedNow then Forced64.chosen a.rows m.pivot else
        decide (m.pivot = a.rows.length) || flag a.rows m.pivot) = true ∧
      (∀ u, sk u ↔ forcedNow = false ∧ (later = false ∨ idx u < m.pivot)) ∧
      (∀ u, A u → later = true → m.pivot < idx u) := by
    rcases c.1 with ⟨h,rfl⟩|⟨nf,alt⟩
    · let x : Known E P := ⟨v,.inr h.1.1⟩
      have on : forcedNow = true := anyF.mpr ⟨v,h.1⟩
      have cp : Forced64.chosen a.rows m.pivot = true := by
        rw [pv,same x]; exact (chosen x).mpr h
      simp [later,on,cp]
    have off : forcedNow = false := Bool.eq_false_iff.mpr (mt anyF.mp nf)
    have liveCase (h : live E P v) :
        m.pivot = idx v ∧ m.pivot ≠ a.rows.length ∧ flag a.rows m.pivot = true := by
      let x : Known E P := ⟨v,.inr h⟩
      rw [pv,same x]
      exact ⟨rfl,(bound x).ne,(fl x).mpr h⟩
    rcases alt with ⟨h,⟨u,hu⟩,lt,rfl⟩|⟨h,none,rfl⟩|⟨h,rfl⟩
    · obtain ⟨e,n,flg⟩ := liveCase h
      have pos : 0 < num A := Finset.card_pos.mpr ⟨u,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hu⟩⟩
      simp [later,off,n,flg,pos]
      exact ⟨by simp [e],by simpa [e] using lt⟩
    · obtain ⟨_,n,flg⟩ := liveCase h
      have z := Targets.zero A (fun u t => none ⟨u,t⟩)
      simp [later,off,n,flg,z]
    · have e : m.pivot = a.rows.length := if_neg h
      simp [later,off,e]
  change check a.rows m = true
  unfold check
  dsimp only
  rw [ct,cs,dg]
  simp only [Bool.and_eq_true,decide_eq_true_eq]
  refine ⟨⟨⟨branch.1,c.2.2.1⟩,c.2.2.2⟩,?_⟩
  apply each a idx lab
  intro x
  simp only [Bool.and_eq_true,Bool.or_eq_true,Bool.not_eq_true',beq_iff_eq,decide_eq_true_eq]
  constructor
  · apply Bool.eq_iff_iff.mpr
    simp only [sg,Bool.and_eq_true,fl,Bool.not_eq_true',Bool.or_eq_true,decide_eq_true_eq]
    rw [branch.2.1]
    exact and_assoc.symm
  · cases b : m.targets.getLsbD (idx x.val) with
    | false => exact .inl rfl
    | true =>
      have hx := (tg x).mp b
      obtain ⟨s,ns,ban⟩ := c.2.1 _ hx
      have d := Tally64.verified a idx lab G x.val s.1.1
      rw [show label E P idx a.rows.length x.val = idx x.val from same x] at d
      refine .inr ⟨⟨⟨(surv x).mpr s,d ▸ Tally64.room _ ns⟩,?_⟩,?_⟩
      · by_cases h : known E P v
        · right
          apply Bool.eq_false_iff.mpr
          rw [pv,← same x,Ne,bans]
          exact fun t => ban (h.resolve_left np) t.1
        · exact .inl (if_neg h)
      · cases lt : later with
        | false => exact .inl lt
        | true => exact .inr (branch.2.2 _ hx lt)

def moves (r : Rows) :=
  ((Enum64.domain r).map (Enum64.read r)).filter (check r)

theorem verified (G : Graph E) (layers : Layers) (i : Nat) (s : Key × (V → Nat))
    (v : V) (sk A : V → Prop) (f : Nat)
    (represents : rep E layers i s P B)
    (width : (Byte64.front (Codec64.parse s.1).rows).length ≤ 7)
    (c : candidate E P B s.2 v sk A f 7) :
    record E P s.2 v sk A f (Codec64.parse s.1).rows.length ∈
      moves (Codec64.parse s.1).rows := by
  obtain ⟨q,hq,eq⟩ := Enum64.verified E layers i s P B v sk A f represents width c
  refine List.mem_filter.mpr ⟨List.mem_map.mpr ⟨q,hq,eq⟩,?_⟩
  obtain ⟨_,a,e,lab⟩ := represents
  rw [← e,Codec64.roundtrip]
  exact keep G a s.2 lab v sk A f c
end Eligible64
