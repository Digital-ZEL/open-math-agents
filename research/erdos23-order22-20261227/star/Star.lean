import Adaptive
namespace Star
open Orderly BaseCut Finset
open scoped Classical
variable {n a lo hi : ℕ} {H : Matrix n}

lemma arrange (h : RangeTree.Band H a lo hi) (z x : Fin n) (hz : z.val = 0)
    (d : ℕ) (hd : d ≤ deg H x) :
    ∃ p : Equiv.Perm (Fin n), p z = x ∧
      ∀ i : Fin n, 0 < i.val → i.val ≤ d → H (p i) x := by
  induction d with
  | zero => exact ⟨Equiv.swap z x,by simp,fun _ u v => by omega⟩
  | succ d ih =>
    obtain ⟨p,hp,prev⟩ := ih (by omega)
    have late : ∃ j : Fin n, d < j.val ∧ H (p j) x := by
      by_contra! bad
      have small : deg H x ≤ d := by
        unfold deg
        rw [← card_range d]
        refine card_le_card_of_injOn (fun y => (p.symm y).val - 1) ?_ ?_
        · intro y hy
          have e := (mem_filter.mp hy).2
          have ne : p.symm y ≠ z := fun eq => h.ir x (by rwa [show y = x from
            (p.symm_apply_eq.mp eq).trans hp] at e)
          have pos : 0 < (p.symm y).val := by
            by_contra! t
            exact ne (Fin.ext (by omega))
          have le : (p.symm y).val ≤ d := by
            by_contra! t
            exact bad _ t (by simpa using h.sym _ _ e)
          change (p.symm y).val - 1 ∈ range d
          exact mem_range.mpr (by omega)
        · have pos (y : Fin n) (hy : H x y) : 0 < (p.symm y).val := by
            by_contra! t
            have eq : p.symm y = z := Fin.ext (by omega)
            rw [(p.symm_apply_eq.mp eq).trans hp] at hy
            exact h.ir _ hy
          intro y hy w hw eq
          have := pos y (mem_filter.mp hy).2
          have := pos w (mem_filter.mp hw).2
          change (p.symm y).val - 1 = (p.symm w).val - 1 at eq
          exact p.symm.injective (Fin.ext (by omega))
      omega
    obtain ⟨j,hj,e⟩ := late
    let t : Fin n := ⟨d+1,by omega⟩
    refine ⟨(Equiv.swap t j).trans p,?_,?_⟩
    · simp only [Equiv.trans_apply,Equiv.swap_apply_of_ne_of_ne
        (show z ≠ t by intro eq; have := congrArg Fin.val eq; simp [t,hz] at this)
        (show z ≠ j by intro eq; subst j; omega),hp]
    intro i u v
    by_cases eq : i = t
    · simpa [eq] using e
    have lt : i.val ≤ d := by
      by_contra! w
      exact eq (Fin.ext (by simp [t]; omega))
    rw [Equiv.trans_apply,Equiv.swap_apply_of_ne_of_ne eq (show i ≠ j by intro f; subst j; omega)]
    exact prev i u lt

theorem forced (peak : RangeTree.Peak H a lo hi) (z x : Fin n) (hz : z.val = 0)
    (i : Fin n) (pos : 0 < i.val) (bound : i.val ≤ deg H x) : H i z := by
  obtain ⟨p,hp,star⟩ := arrange peak.1 z x hz (deg H x) le_rfl
  suffices S : ∀ r : ℕ, ∀ u : Fin n, u.val = r → 0 < r → r ≤ deg H x → H u z from
    S i.val i rfl pos bound
  intro r
  induction r using Nat.strong_induction_on with
  | h r ih =>
    intro u hu hr hd
    by_contra missing
    apply (not_lt_of_ge (peak.2 p))
    unfold key
    refine List.lt_iff_exists.mpr (.inr ⟨r,by simp; omega,by simp; omega,?_,?_⟩)
    · intro j hj
      simp only [List.getElem_ofFn,row]
      apply congrArg List.ofFn
      funext t
      let v : Fin n := ⟨j,by omega⟩
      have same : t < v ∧ H v t ↔ t < v ∧ act H p v t := by
        by_cases lt : t < v
        · have htv : t.val < j := lt
          have left := ih j hj v rfl (by omega) (by omega)
          have right := star v (by change 0 < j; omega) (by change j ≤ _; omega)
          by_cases zero : t = z
          · simp [zero,act,hp,left,right]
          have pt : 0 < t.val := by
            by_contra! w
            exact zero (Fin.ext (by omega))
          have l := peak.1.tri z v t (peak.1.sym _ _ left)
            (peak.1.sym _ _ (ih t.val (lt_trans htv hj) t rfl pt (by omega)))
          have m := peak.1.tri x (p v) (p t) (peak.1.sym _ _ right)
            (peak.1.sym _ _ (star t pt (by omega)))
          simp [act,l,m]
        simp [lt]
      exact if_congr same rfl rfl
    · simp only [List.getElem_ofFn,row]
      refine List.lt_iff_exists.mpr (.inr ⟨0,by simp; omega,by simp; omega,by omega,?_⟩)
      simp only [List.getElem_ofFn]
      have good := star u (by omega) (by omega)
      subst r
      have zz : (⟨0,by omega⟩ : Fin n) = z := Fin.ext hz.symm
      have zu : z < u := by omega
      simp [zz,act,hp,zu,missing,good]

open PrefixTree
def valid (z : Fin n) (lo hi k : ℕ) (E : Edges n) :=
  (List.finRange n).all fun i =>
    if 0 < i.val ∧ i.val < k ∧ (i,z) ∉ E then
      decide (lo ≤ n * (i.val - 1)) &&
      keep i.val (fun _ => []) k E && RangeTree.room lo hi i.val k E
    else true

def screen (z : Fin n) (lo hi a : ℕ) (pick : Adaptive.Hints n) (k : ℕ) (E : Edges n) :=
  Adaptive.screen lo hi a pick k E && valid z lo hi k E

theorem safe (peak : RangeTree.Peak H a lo hi) (z : Fin n) (hz : z.val = 0)
    (pick : Adaptive.Hints n) (k : ℕ) :
    screen z lo hi a pick k (PrefixTree.slice H k) = true := by
  refine Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨RangeTree.safe peak (fun _ => pick k (PrefixTree.slice H k)) k,
    RangeTree.room_safe peak.1 k⟩,List.all_eq_true.mpr ?_⟩
  intro i _
  split
  · rename_i cond
    have cap (x : Fin n) : deg H x < i.val := by
      by_contra! bad
      exact cond.2.2 (mem_filter.mpr ⟨mem_univ _,cond.2.1,show z < i by omega,
        forced peak z x hz i cond.1 bad⟩)
    have tighter : RangeTree.Peak H i.val lo hi :=
      ⟨{peak.1 with cap := cap},peak.2⟩
    have mass : lo ≤ n * (i.val-1) := calc
      lo ≤ ∑ x, deg H x := peak.1.edges.1
      _ ≤ ∑ _x : Fin n, (i.val-1) := sum_le_sum fun x _ => Nat.le_sub_one_of_lt (cap x)
      _ = _ := by simp
    exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨decide_eq_true mass,RangeTree.safe tighter (fun _ => []) k⟩,
      RangeTree.room_safe tighter.1 k⟩
  · rfl

theorem complete (h : RangeTree.Band H a lo hi) (z : Fin n) (hz : z.val = 0)
    (pick : Adaptive.Hints n) :
    ∃ p, ∃ E ∈ enumerate a (screen z lo hi a pick) n,
      adj E = act H p ∧ RangeTree.Peak (adj E) a lo hi := by
  obtain ⟨p,hp⟩ := RangeTree.covers H h
  refine ⟨p,_,RangeTree.path hp.1 _ (fun k _ => safe hp z hz pick k) n le_rfl,
    RangeTree.full hp.1,?_⟩
  rw [RangeTree.full hp.1]
  exact hp
end Star
