import Capacity
/-! Generalize the earlier canonical prefix tree to arbitrary inclusive bounds
on the sum of degrees. All graph and tree operations are the original ones.
This permits exactly 28 edges at order 14 without changing order 13. -/
namespace RangeTree
open BaseCut Orderly PrefixTree Finset
open scoped Classical
variable {n a lo hi : ℕ}

structure Band (H : Matrix n) (a lo hi : ℕ) : Prop where
  sym : ∀ x y, H x y → H y x
  ir : ∀ x, ¬ H x x
  tri : ∀ x y z, H x y → H x z → ¬ H y z
  cap : ∀ x, deg H x < a
  edges : lo ≤ ∑ x, deg H x ∧ (∑ x, deg H x) ≤ hi

def Peak (H : Matrix n) (a lo hi : ℕ) := Band H a lo hi ∧ Top H

lemma relabel (H : Matrix n) (h : Band H a lo hi) (p : Equiv.Perm (Fin n)) : Band (act H p) a lo hi := by
  have d (x : Fin n) : deg (act H p) x = deg H (p x) := by
    simp only [deg,card_filter]
    exact Fintype.sum_equiv p _ _ (fun _ => rfl)
  have mass := Fintype.sum_equiv p _ _ d
  exact ⟨fun x y => h.sym _ _,fun x => h.ir _,fun x y z => h.tri _ _ _,
    fun x => (d x).trans_lt (h.cap _),by rw [mass]; exact h.edges⟩

theorem covers (H : Matrix n) (h : Band H a lo hi) : ∃ p, Peak (act H p) a lo hi := by
  obtain ⟨p,_,best⟩ := exists_max_image univ (fun p => key (act H p)) univ_nonempty
  exact ⟨p,relabel H h p,fun q => best (q.trans p) (mem_univ _)⟩

lemma atSlice {H : Matrix n} (h : Band H a lo hi) (k : ℕ) (i j : Fin n) :
    adj (PrefixTree.slice H k) i j ↔ i.val < k ∧ j.val < k ∧ H i j := by
  simp only [adj,PrefixTree.slice,mem_filter,mem_univ,true_and]
  constructor
  · rintro (⟨u,v,w⟩|⟨u,v,w⟩)
    · exact ⟨u,lt_trans v u,w⟩
    · exact ⟨lt_trans v u,u,h.sym _ _ w⟩
  · rintro ⟨u,v,w⟩
    rcases lt_trichotomy i j with l|e|l
    · exact Or.inr ⟨v,l,h.sym _ _ w⟩
    · subst j; exact (h.ir i w).elim
    · exact Or.inl ⟨u,l,w⟩

lemma full {H : Matrix n} (h : Band H a lo hi) : adj (PrefixTree.slice H n) = H := by
  funext i j
  exact propext (by simp [atSlice h,i.isLt,j.isLt])

lemma extend {H : Matrix n} (h : Band H a lo hi) {k : ℕ} (hk : k < n) :
    PrefixTree.slice H (k+1) ∈ grow (PrefixTree.slice H k) k a := by
  let i : Fin n := ⟨k,hk⟩
  let S := (options k).filter fun t : Fin n × Fin n => H t.1 t.2
  have get {x : Fin n × Fin n} (hx : x ∈ S) : x.1 = i ∧ H i x.2 := by
    obtain ⟨u,v⟩ := mem_filter.mp hx
    have eq : x.1 = i := Fin.ext (mem_filter.mp u).2.1
    exact ⟨eq,eq ▸ v⟩
  refine mem_image.mpr ⟨S,mem_filter.mpr ⟨mem_powerset.mpr (filter_subset _ _),?_⟩,?_⟩
  · constructor
    · refine lt_of_le_of_lt ?_ (h.cap i)
      apply card_le_card_of_injOn Prod.snd
      · intro x hx
        exact mem_filter.mpr ⟨mem_univ _,(get hx).2⟩
      · intro x hx y hy eq
        exact Prod.ext ((get hx).1.trans (get hy).1.symm) eq
    · intro x hx y hy e
      exact h.tri i _ _ (get hx).2 (get hy).2 ((atSlice h _ _ _).mp e).2.2
  · ext x
    simp only [S,PrefixTree.slice,options,mem_filter,mem_univ,true_and,mem_union]
    rw [Nat.lt_succ_iff,le_iff_lt_or_eq]
    tauto

theorem path {H : Matrix n} (h : Band H a lo hi) (keep : ℕ → Edges n → Bool)
    (valid : ∀ k ≤ n, keep k (PrefixTree.slice H k) = true) (k : ℕ) (hk : k ≤ n) :
    PrefixTree.slice H k ∈ enumerate a keep k := by
  induction k with
  | zero => simp [enumerate,PrefixTree.slice]
  | succ k ih =>
    exact mem_filter.mpr ⟨mem_biUnion.mpr ⟨_,ih (by omega),extend h hk⟩,valid _ hk⟩

lemma read_eq {H : Matrix n} (h : Band H a lo hi) (k : ℕ) (p : Equiv.Perm (Fin n))
    (hp : stays p k) :
    readRows (PrefixTree.slice H k) p k = (key (act H p)).take k := by
  apply List.ext_getElem
  · simp [readRows,key]
  intro i u v
  have hi : i < k ∧ i < n := by simpa [readRows] using u
  simp only [readRows,key,List.getElem_take,List.getElem_ofFn,row]
  apply congrArg List.ofFn
  funext j
  have e := atSlice h k (p ⟨i,hi.2⟩) (p j)
  unfold adj at e
  apply if_congr _ rfl rfl
  apply and_congr_right
  intro l
  exact e.trans ⟨fun t => t.2.2,fun t => ⟨hp ⟨i,hi.2⟩ hi.1,hp j (lt_trans l hi.1),t⟩⟩

lemma safe {H : Matrix n} (d : Peak H a lo hi)
    (tests : ℕ → List (Equiv.Perm (Fin n))) (k : ℕ) :
    keep a tests k (PrefixTree.slice H k) = true := by
  refine Bool.and_eq_true_iff.mpr ⟨decide_eq_true ?_,List.all_eq_true.mpr ?_⟩
  · intro i
    refine lt_of_le_of_lt (card_le_card ?_) (d.1.cap i)
    intro j hj
    exact mem_filter.mpr ⟨mem_univ _,((atSlice d.1 k i j).mp (mem_filter.mp hj).2).2.2⟩
  · intro p _
    apply decide_eq_true
    intro hp
    rw [read_eq d.1 k p hp,read_eq d.1 k (Equiv.refl _) (fun _ t => t)]
    exact prefixBound H d.2 p k

def room (lo hi a k : ℕ) (E : Edges n) : Bool :=
  decide (volume E ≤ hi ∧ lo ≤ volume E + 2 * ((late n k).card * (a-1)))

lemma room_safe {H : Matrix n} (h : Band H a lo hi) (k : ℕ) :
    room lo hi a k (PrefixTree.slice H k) = true := by
  let b (x y : Fin n) : ℕ := if H x y then 1 else 0
  let c (x y : Fin n) : ℕ := if k ≤ x.val then b x y else 0
  let u (x y : Fin n) : ℕ := if adj (PrefixTree.slice H k) x y then 1 else 0
  have row (x : Fin n) : deg H x = ∑ y, b x y := by rw [deg,card_filter]
  have eq : volume (PrefixTree.slice H k) = ∑ x, ∑ y, u x y := by
    unfold volume
    simp only [card_filter,u,adj]
    refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
    by_cases z : (x,y) ∈ PrefixTree.slice H k ∨ (y,x) ∈ PrefixTree.slice H k <;> simp [z]
  have bound : (∑ x, ∑ y, c x y) ≤ (late n k).card * (a-1) := by
    calc
      _ = ∑ x ∈ late n k, deg H x := by
        rw [late,sum_filter]
        apply sum_congr rfl
        intro x _
        by_cases z : k ≤ x.val <;> simp [c,z,row]
      _ ≤ ∑ _x ∈ late n k, (a-1) := sum_le_sum fun x _ => Nat.le_sub_one_of_lt (h.cap x)
      _ = _ := by simp
  have below : volume (PrefixTree.slice H k) ≤ ∑ x, deg H x := by
    rw [eq]
    simp_rw [row]
    refine sum_le_sum fun x _ => sum_le_sum fun y _ => ?_
    unfold u b
    split
    · rename_i t
      simp [((atSlice h k x y).mp t).2.2]
    · exact Nat.zero_le _
  have all : (∑ x, deg H x) ≤ volume (PrefixTree.slice H k) +
      (∑ x, ∑ y, c x y) + ∑ y, ∑ x, c y x := by
    rw [eq]
    conv_rhs =>
      rhs
      rw [sum_comm]
    simp only [row,← sum_add_distrib]
    refine sum_le_sum fun x _ => sum_le_sum fun y _ => ?_
    by_cases t : H x y
    · have s := h.sym _ _ t
      by_cases i : k ≤ x.val <;> by_cases j : k ≤ y.val <;>
        simp [u,c,b,atSlice h,t,s,i,j,show x.val < k ↔ ¬ k ≤ x.val from lt_iff_not_ge,
          show y.val < k ↔ ¬ k ≤ y.val from lt_iff_not_ge]
    · simp [b,t]
  have lower := h.edges.1
  exact decide_eq_true ⟨below.trans h.edges.2,by omega⟩

def screen (lo hi a : ℕ) (tests : ℕ → List (Equiv.Perm (Fin n))) (k : ℕ) (E : Edges n) : Bool :=
  keep a tests k E && room lo hi a k E

theorem screened {H : Matrix n} (d : Peak H a lo hi) (tests : ℕ → List (Equiv.Perm (Fin n))) :
    PrefixTree.slice H n ∈ enumerate a (screen lo hi a tests) n := by
  apply path d.1 _ _ n le_rfl
  intro k _
  exact Bool.and_eq_true_iff.mpr ⟨safe d tests k,room_safe d.1 k⟩

theorem complete (H : Matrix n) (h : Band H a lo hi)
    (tests : ℕ → List (Equiv.Perm (Fin n))) :
    ∃ p, ∃ E ∈ enumerate a (screen lo hi a tests) n,
      adj E = act H p ∧ Peak (adj E) a lo hi := by
  obtain ⟨p,hp⟩ := covers H h
  exact ⟨p,_,screened hp tests,full hp.1,by rw [full hp.1]; exact hp⟩
end RangeTree
