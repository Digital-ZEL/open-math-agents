import Orderly
/-! Independent-neighborhood extensions and safe symmetry pruning.
Edges store only the pair with the larger endpoint first. -/
namespace PrefixTree
open BaseCut Orderly Finset
variable {n a : ℕ}

abbrev Edges (n : ℕ) := Finset (Fin n × Fin n)
def adj (E : Edges n) : Matrix n := fun i j => (i,j) ∈ E ∨ (j,i) ∈ E

open scoped Classical in
noncomputable def slice (H : Matrix n) (k : ℕ) : Edges n :=
  univ.filter fun t => t.1.val < k ∧ t.2 < t.1 ∧ H t.1 t.2

lemma atSlice {H : Matrix n} (h : Input H a) (k : ℕ) (i j : Fin n) :
    adj (slice H k) i j ↔ i.val < k ∧ j.val < k ∧ H i j := by
  simp only [adj,slice,mem_filter,mem_univ,true_and]
  constructor
  · rintro (⟨u,v,w⟩|⟨u,v,w⟩)
    · exact ⟨u,lt_trans v u,w⟩
    · exact ⟨lt_trans v u,u,h.sym _ _ w⟩
  · rintro ⟨u,v,w⟩
    rcases lt_trichotomy i j with l|e|l
    · exact Or.inr ⟨v,l,h.sym _ _ w⟩
    · subst j; exact (h.ir i w).elim
    · exact Or.inl ⟨u,l,w⟩

lemma full {H : Matrix n} (h : Input H a) : adj (slice H n) = H := by
  funext i j
  exact propext (by simp [atSlice h,i.isLt,j.isLt])

def options (k : ℕ) : Edges n := univ.filter fun t => t.1.val = k ∧ t.2 < t.1
def allowed (E : Edges n) (_k a : ℕ) (S : Edges n) : Prop :=
  S.card < a ∧ ∀ x ∈ S, ∀ y ∈ S, ¬ adj E x.2 y.2
instance (E : Edges n) (k a : ℕ) (S : Edges n) : Decidable (allowed E k a S) := by
  unfold allowed adj
  infer_instance

def grow (E : Edges n) (k a : ℕ) : Finset (Edges n) :=
  (((options k).powerset).filter (allowed E k a)).image fun S => E ∪ S

lemma extend {H : Matrix n} (h : Input H a) {k : ℕ} (hk : k < n) :
    slice H (k+1) ∈ grow (slice H k) k a := by
  let i : Fin n := ⟨k,hk⟩
  classical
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
    simp only [S,slice,options,mem_filter,mem_univ,true_and,mem_union]
    rw [Nat.lt_succ_iff,le_iff_lt_or_eq]
    tauto

def enumerate (a : ℕ) (keep : ℕ → Edges n → Bool) : ℕ → Finset (Edges n)
  | 0 => {∅}
  | k+1 => ((enumerate a keep k).biUnion fun E => grow E k a).filter (fun F => keep (k+1) F)

theorem path {H : Matrix n} (h : Input H a) (keep : ℕ → Edges n → Bool)
    (valid : ∀ k ≤ n, keep k (slice H k) = true) (k : ℕ) (hk : k ≤ n) :
    slice H k ∈ enumerate a keep k := by
  induction k with
  | zero => simp [enumerate,slice]
  | succ k ih =>
    exact mem_filter.mpr ⟨mem_biUnion.mpr ⟨_,ih (by omega),extend h hk⟩,valid _ hk⟩

def stays (p : Equiv.Perm (Fin n)) (k : ℕ) : Prop :=
  ∀ i, i.val < k → (p i).val < k

def readRows (E : Edges n) (p : Equiv.Perm (Fin n)) (k : ℕ) : List (List ℕ) :=
  (List.ofFn fun i : Fin n => List.ofFn fun j : Fin n =>
    if j < i ∧ ((p i,p j) ∈ E ∨ (p j,p i) ∈ E) then (1 : ℕ) else 0).take k

lemma read_eq {H : Matrix n} (h : Input H a) (k : ℕ) (p : Equiv.Perm (Fin n))
    (hp : stays p k) :
    readRows (slice H k) p k = (key (act H p)).take k := by
  classical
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

def keep (a : ℕ) (tests : ℕ → List (Equiv.Perm (Fin n))) (k : ℕ) (E : Edges n) : Bool :=
  decide (∀ i : Fin n, (univ.filter fun j => (i,j) ∈ E ∨ (j,i) ∈ E).card < a) &&
  (tests k).all fun p => decide ((∀ i, i.val < k → (p i).val < k) →
    readRows E p k ≤ readRows E (Equiv.refl _) k)

lemma safe {H : Matrix n} (d : Domain H a)
    (tests : ℕ → List (Equiv.Perm (Fin n))) (k : ℕ) :
    keep a tests k (slice H k) = true := by
  classical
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

theorem complete (H : Matrix n) (h : Input H a) (tests : ℕ → List (Equiv.Perm (Fin n))) :
    ∃ p, ∃ E ∈ enumerate a (keep a tests) n, adj E = act H p ∧ Domain (adj E) a := by
  obtain ⟨p,hp⟩ := covers H h
  refine ⟨p,slice (act H p) n,path hp.1 _ (fun k _ => safe hp tests k) n le_rfl,
    full hp.1,?_⟩
  rw [full hp.1]
  exact hp
end PrefixTree
