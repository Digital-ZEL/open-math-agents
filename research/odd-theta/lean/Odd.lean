import DenseNine

namespace NumberCube.OddEdge
open Finset
set_option maxHeartbeats 5000000
variable {n : ℕ}
abbrev Point (n : ℕ) := Fin n × Fin n × Fin n
def w (C : Free.Array3 ℤ n) (p : Point n) := C p.1 p.2.1 p.2.2
def F (p : Point n) : Finset (Line n) :=
  {(0,p.2.1,p.2.2),(1,p.1,p.2.2),(2,p.1,p.2.1)}
lemma size (p : Point n) : (F p).card = 3 := by simp [F]
def supp (C : Free.Array3 ℤ n) := univ.filter (fun p => w C p ≠ 0)
def onL (S : Finset (Point n)) (l : Line n) := S.filter (fun p => l ∈ F p)
def deg (R : Finset (Line n)) (p : Point n) := (R.filter (fun l => l ∈ F p)).card
lemma count (C : Free.Array3 ℤ n) : (supp C).card = Free.support C := by
  rw [card_eq_sum_ones,supp,sum_filter]
  simp [Free.support,Point,Fintype.sum_prod_type,w,Free.live]
  apply sum_congr rfl
  intro x _
  apply sum_congr rfl
  intro y _
  apply sum_congr rfl
  intro z _
  by_cases h : C x y z = 0 <;> simp [h]

lemma line_eq (C : Free.Array3 ℤ n) (l : Line n) :
    Free.line C l = ∑ p ∈ onL (supp C) l, w C p := by
  have e : ∑ p ∈ onL (supp C) l, w C p =
      ∑ p : Point n, if l ∈ F p then w C p else 0 := by
    simp only [onL,supp,sum_filter]
    apply sum_congr rfl
    intro p _
    split_ifs <;> simp_all
  rw [e]
  rcases l with ⟨d,i,j⟩
  fin_cases d <;> simp [Free.line,Point,Fintype.sum_prod_type,F,w,ite_and]

lemma inc (S : Finset (Point n)) (R : Finset (Line n)) :
    ∑ l ∈ R, (onL S l).card = ∑ p ∈ S, deg R p := by
  simp only [onL,deg,card_eq_sum_ones,sum_filter]
  rw [sum_comm]

lemma balance (C : Free.Array3 ℤ n) (R : Finset (Line n)) :
    ∑ l ∈ R, Free.line C l = ∑ p ∈ supp C, (deg R p : ℤ)*w C p := by
  simp only [line_eq,onL,sum_filter]
  rw [sum_comm]
  apply sum_congr rfl
  intro p _
  rw [← sum_filter,sum_const,Int.nsmul_eq_mul]
  rfl

def singles (S : Finset (Point n)) := univ.filter (fun l => (onL S l).card = 1)
def seen (S : Finset (Point n)) := S.filter (fun p => 0 < deg (singles S) p)
lemma see {S : Finset (Point n)} {p : Point n} :
    p ∈ seen S ↔ p ∈ S ∧ ∃ l ∈ singles S, l ∈ F p := by
  simp only [seen,mem_filter,deg,card_pos,Finset.Nonempty]
lemma lone {C : Free.Array3 ℤ n} {l : Line n} {p : Point n}
    (hp : p ∈ supp C) (hl : l ∈ singles (supp C)) (hf : l ∈ F p) :
    Free.line C l = w C p ∧ onL (supp C) l = {p} := by
  obtain ⟨r,e⟩ := card_eq_one.mp (mem_filter.mp hl).2
  have h : p ∈ onL (supp C) l := mem_filter.mpr ⟨hp,hf⟩
  rw [e,mem_singleton] at h
  rw [line_eq,e,h,sum_singleton]
  exact ⟨rfl,rfl⟩
lemma unique {C : Free.Array3 ℤ n} (hi : Free.Distinct C) {p : Point n} (hp : p ∈ supp C) :
    deg (singles (supp C)) p ≤ 1 := by
  apply card_le_one.mpr
  intro i h j g
  rw [mem_filter] at h g
  exact hi ((lone hp h.1 h.2).1.trans (lone hp g.1 g.2).1.symm)
lemma vis {C : Free.Array3 ℤ n} (hi : Free.Distinct C) :
    Set.InjOn (w C) ↑(seen (supp C)) := by
  intro p hp r hr eq
  obtain ⟨a,i,b,c⟩ := see.mp hp
  obtain ⟨d,j,e,f⟩ := see.mp hr
  have ij := hi ((lone a b c).1.trans (eq.trans (lone d e f).1.symm))
  subst j
  exact singleton_inj.mp ((lone a b c).2.symm.trans (lone d e f).2)
lemma sizes {C : Free.Array3 ℤ n} (hi : Free.Distinct C) :
    (seen (supp C)).card = (singles (supp C)).card := by
  have e := inc (supp C) (singles (supp C))
  rw [show ∑ l ∈ singles (supp C), (onL (supp C) l).card = (singles (supp C)).card from
    (sum_congr rfl fun l hl => (mem_filter.mp hl).2).trans (by simp [singles])] at e
  rw [e,seen,card_eq_sum_ones,sum_filter]
  apply sum_congr rfl
  intro p hp
  have := unique hi hp
  split <;> omega

lemma basic {S : Finset (Point n)} (pos : ∀ l, 1 ≤ (onL S l).card) :
    2 * (3*n^2) ≤ 3*S.card + (singles S).card := by
  have h (l : Line n) : 2 ≤ (onL S l).card + if l ∈ singles S then 1 else 0 := by
    have := pos l
    simp only [singles,mem_filter,mem_univ,true_and]
    split <;> omega
  have e := sum_le_sum (s := univ) (fun i _ => h i)
  rw [sum_add_distrib,inc,← sum_filter,filter_mem_eq_inter,univ_inter,
    show ∑ p ∈ S, deg univ p = S.card*3 by simp [deg,size],
    sum_const,sum_const] at e
  simp only [smul_eq_mul,Line,card_univ,Fintype.card_prod,Fintype.card_fin] at e
  nlinarith

/-- Removing the singletons and all lines touching a hidden cell. -/
def rest (S : Finset (Point n)) : Finset (Line n) :=
  univ \ (singles S ∪ (S \ seen S).biUnion F)
lemma remaining (S : Finset (Point n)) :
    3*n^2 ≤ (rest S).card + (singles S).card + 3*(S \ seen S).card := by
  have b := card_biUnion_le (s := S \ seen S) (t := F)
  simp only [size,sum_const,smul_eq_mul] at b
  have h := card_union_le (singles S) ((S \ seen S).biUnion F)
  unfold rest
  rw [card_sdiff_of_subset (subset_univ _),card_univ]
  simp only [Line,Fintype.card_prod,Fintype.card_fin]
  rw [sq]
  omega

lemma deg_low (S : Finset (Point n)) (p : Point n) (hp : p ∈ S \ seen S) :
    deg (rest S) p = 0 := by
  apply card_eq_zero.mpr
  apply eq_empty_of_forall_notMem
  intro l h
  rw [mem_filter,rest,mem_sdiff] at h
  exact h.1.2 (mem_union_right _ (mem_biUnion.mpr ⟨p,hp,h.2⟩))
lemma deg_high (S : Finset (Point n)) (p : Point n) (hp : p ∈ seen S) :
    deg (rest S) p ≤ 2 := by
  obtain ⟨_,l,hl,hp⟩ := see.mp hp
  have e : ((rest S).filter (fun i => i ∈ F p)) ⊂ F p := by
    refine ⟨fun _ h => (mem_filter.mp h).2,fun h => ?_⟩
    exact (mem_sdiff.mp (mem_filter.mp (h hp)).1).2 (mem_union_left _ hl)
  have := card_lt_card e
  rw [size] at this
  unfold deg
  omega

lemma twice (S : Finset (Point n)) (pos : ∀ l, 1 ≤ (onL S l).card) :
    2*(rest S).card ≤ ∑ p ∈ seen S, deg (rest S) p := by
  have h : seen S ⊆ S := filter_subset _ _
  rw [sum_subset h (fun p hp hn => (deg_low S p (mem_sdiff.mpr ⟨hp,hn⟩))),← inc]
  have g (l) (hl : l ∈ rest S) : 2 ≤ (onL S l).card := by
    have he : (onL S l).card ≠ 1 := fun e =>
      (mem_sdiff.mp hl).2 (mem_union_left _ (mem_filter.mpr ⟨mem_univ _,e⟩))
    have := pos l
    omega
  simpa [mul_comm] using sum_le_sum g

/- A visible point with no remaining line needs two distinct hidden neighbors.
They occupy two of the three different coordinate lines through the point. -/
def corner (p a b : Point n) : Prop :=
    (p.1 = a.1 ∧ p.2.1 = a.2.1 ∧ p.2.2 = b.2.2 ∧ a.2.2 ≠ b.2.2 ∧
      ((a.1 = b.1 ∧ a.2.1 ≠ b.2.1) ∨ (a.1 ≠ b.1 ∧ a.2.1 = b.2.1))) ∨
    (p.1 = a.1 ∧ p.2.1 = b.2.1 ∧ p.2.2 = a.2.2 ∧ a.2.1 ≠ b.2.1 ∧
      ((a.1 = b.1 ∧ a.2.2 ≠ b.2.2) ∨ (a.1 ≠ b.1 ∧ a.2.2 = b.2.2))) ∨
    (p.1 = b.1 ∧ p.2.1 = a.2.1 ∧ p.2.2 = a.2.2 ∧ a.1 ≠ b.1 ∧
      ((a.2.1 = b.2.1 ∧ a.2.2 ≠ b.2.2) ∨ (a.2.1 ≠ b.2.1 ∧ a.2.2 = b.2.2)))

lemma corner_of_lines {p a b : Point n} (ha : p ≠ a) (hb : p ≠ b) {i j : Line n}
    (hne : i ≠ j) (hi : i ∈ F p) (hj : j ∈ F p)
    (u : i ∈ F a ∨ i ∈ F b) (v : j ∈ F a ∨ j ∈ F b) : corner p a b := by
  simp only [F,mem_insert,mem_singleton] at hi hj
  rcases hi with rfl|rfl|rfl <;> rcases hj with rfl|rfl|rfl <;>
    simp [F,ne_eq,Prod.ext_iff,corner] at * <;> grind

lemma at_most_two {p r s a b : Point n} (h : corner p a b) (g : corner r a b)
    (e : corner s a b) (x : p ≠ r) (y : p ≠ s) (z : r ≠ s) : False := by
  simp only [corner,ne_eq,Prod.ext_iff] at *
  grind

lemma blocked {C : Free.Array3 ℤ n} (hi : Free.Distinct C) {a b : Point n}
    (eq : supp C \ seen (supp C) = {a,b}) (p : Point n) (hp : p ∈ seen (supp C))
    (d : deg (rest (supp C)) p = 0) : corner p a b := by
  let S := supp C
  have hne : p ∉ ({a,b} : Finset (Point n)) := by rw [← eq]; simp [hp]
  simp only [mem_insert,mem_singleton,not_or] at hne
  have u := unique hi (see.mp hp).1
  have c := card_sdiff_add_card_inter (F p) (singles S)
  rw [size,inter_comm,show singles S ∩ F p = (singles S).filter (fun i => i ∈ F p) by ext; simp] at c
  have t : 1 < (F p \ singles S).card := by
    change (filter (fun i => i ∈ F p) (singles S)).card ≤ 1 at u
    omega
  obtain ⟨i,hi'⟩ := card_pos.mp (show 0 < (F p \ singles S).card by omega)
  obtain ⟨j,hj,hne'⟩ := exists_mem_ne t i
  have cond (l) (h : l ∈ F p \ singles S) : l ∈ F a ∨ l ∈ F b := by
    have o : l ∉ rest S := fun he =>
      (card_pos.mpr ⟨l,mem_filter.mpr ⟨he,(mem_sdiff.mp h).1⟩⟩ : 0 < deg (rest S) p).ne' d
    simp only [rest,mem_sdiff,mem_univ,true_and,not_not,mem_union] at o
    have m := o.resolve_left (mem_sdiff.mp h).2
    change l ∈ (supp C \ seen (supp C)).biUnion F at m
    simpa [eq] using m
  exact corner_of_lines hne.1 hne.2 hne'.symm (mem_sdiff.mp hi').1
    (mem_sdiff.mp hj).1 (cond i hi') (cond j hj)

lemma defect (a N q : ℤ) (hq : 1 ≤ q) (hu : q ≤ N) :
    2 * ((∑ x ∈ Icc a (a+N-1), max (x-(a+N-q)) 0) +
         2 * ∑ x ∈ Icc a (a+N-1), max (a+q-1-x) 0) = 3*q*(q-1) := by
  have e := Weighted.fee_sum a N q hq hu
  have hc : ((Icc a (a+N-1)).card : ℤ) = N := by rw [Int.card_Icc]; omega
  simp only [Weighted.fee, show 2*(a+q-1)-(a+3*q-N-2) = a+N-q by ring,
    sum_sub_distrib,sum_const,Int.nsmul_eq_mul,hc,← mul_sum] at e
  linarith only [e]

lemma price {α : Type} (T : Finset α) (g : α → ℤ) (h : Set.InjOn g ↑T)
    (I : Finset ℤ) (sub : T.image g ⊆ I) (f : ℤ → ℤ) (nn : ∀ x, 0 ≤ f x) :
    ∑ x ∈ T, f (g x) ≤ ∑ x ∈ I, f x := by
  rw [← sum_image h]
  exact sum_le_sum_of_subset_of_nonneg sub (fun x _ _ => nn x)

lemma visible_range {C : Free.Array3 ℤ n} {I : Finset ℤ}
    (hr : univ.image (Free.line C) = I) : (seen (supp C)).image (w C) ⊆ I := by
  intro x hx
  obtain ⟨p,hp,rfl⟩ := mem_image.mp hx
  obtain ⟨h,l,hl,hf⟩ := see.mp hp
  rw [← hr]
  exact mem_image.mpr ⟨l,mem_univ _,(lone h hl hf).1⟩

lemma tight {C : Free.Array3 ℤ n} (hi : Free.Distinct C) (a N q : ℤ)
    (hr : univ.image (Free.line C) = Icc a (a+N-1))
    (hN : N = 2*q+9) (ha : 2*a = q+19) (hq : 2 ≤ q)
    (pos : ∀ l, 1 ≤ (onL (supp C) l).card)
    (many : q ≤ (rest (supp C)).card) :
    ((rest (supp C)).card : ℤ) = q ∧
    ∀ p ∈ seen (supp C), a+q ≤ w C p → deg (rest (supp C)) p = 0 := by
  let I := Icc a (a+N-1)
  let R := rest (supp C)
  let V := seen (supp C)
  let K := a+q-1
  let H := a+N-q
  let f (x : ℤ) := max (K-x) 0
  let g (x : ℤ) := max (x-H) 0
  let d (p) := (deg R p : ℤ)
  have hb : (∑ l ∈ R, Free.line C l) = ∑ p ∈ V, d p * w C p := by
    rw [balance]
    symm
    apply sum_subset (show V ⊆ supp C from filter_subset _ _)
    intro p hp hn
    simp [d,R,deg_low _ _ (mem_sdiff.mpr ⟨hp,hn⟩ : p ∈ supp C \ seen (supp C))]
  have e1 : ∑ p ∈ V, f (w C p) ≤ ∑ x ∈ I, f x :=
    price V _ (vis hi) I (visible_range hr) f (fun _ => le_max_right _ _)
  have e2 : ∑ l ∈ R, g (Free.line C l) ≤ ∑ x ∈ I, g x :=
    price R _ hi.injOn I (by rw [← show univ.image (Free.line C) = I from hr]
                             exact image_mono _ (subset_univ _)) g (fun _ => le_max_right _ _)
  have h1 (p) (hp : p ∈ V) : d p * K ≤ d p * w C p + 2*f (w C p) := by
    have e : 0 ≤ d p := by unfold d; omega
    have m : d p ≤ 2 := by unfold d R; exact_mod_cast deg_high (supp C) p hp
    unfold f
    nlinarith [le_max_left (K - w C p) (0:ℤ), le_max_right (K - w C p) (0:ℤ)]
  have h2 (l) (_ : l ∈ R) : Free.line C l ≤ H + g (Free.line C l) := by unfold g; omega
  have low := sum_le_sum h1
  have high := sum_le_sum h2
  rw [← sum_mul,sum_add_distrib,← mul_sum,← hb] at low
  rw [sum_add_distrib,sum_const,Int.nsmul_eq_mul] at high
  have dt : 2*(R.card : ℤ) ≤ ∑ p ∈ V, d p := by
    unfold V d R
    exact_mod_cast twice (supp C) pos
  have bound : 2*(R.card : ℤ)*K ≤ (∑ p ∈ V, d p)*K :=
    mul_le_mul_of_nonneg_right dt (by unfold K; omega)
  have total : 2*((∑ x ∈ I, g x)+2*∑ x ∈ I, f x) = 3*q*(q-1) :=
    defect a N q (by omega) (by omega)
  have coeff : 2*(2*K-H) = 3*(q-1) := by unfold K H; omega
  change q ≤ (R.card : ℤ) at many
  have close := mul_nonneg (sub_nonneg.mpr many) (show 0 ≤ q-1 by omega)
  have eq : (R.card : ℤ) = q := by
    by_contra he
    have strict := mul_pos (show 0 < (R.card : ℤ)-q by omega) (show 0 < q-1 by omega)
    linarith only [total,congrArg (fun z : ℤ => z*(R.card : ℤ)) coeff,strict,low,high,e1,e2,bound]
  refine ⟨eq,?_⟩
  have saturated : ∑ p ∈ V, d p * K = ∑ p ∈ V, (d p * w C p + 2*f (w C p)) := by
    rw [← sum_mul,sum_add_distrib,← mul_sum,← hb]
    linarith only [total,congrArg (fun z : ℤ => z*(R.card : ℤ)) coeff,close,low,high,e1,e2,bound]
  intro p hp h
  have e := (sum_eq_sum_iff_of_le h1).mp saturated p hp
  have hp' : K < w C p := by unfold K; omega
  rw [show f (w C p) = 0 by unfold f; omega] at e
  by_contra ne
  have hd : 0 < d p := by unfold d R; omega
  linarith only [e,mul_lt_mul_of_pos_left hp' hd]

/-- At the critical odd-side start even signed entries cannot attain half rounded up. -/
theorem exclusion (n q : ℕ) (a : ℤ) (hq : 2 ≤ q)
    (hN : 3*n^2 = 2*q+9) (ha : 2*a = (q:ℤ)+19) :
    q+5 ∉ fixedSupport n a := by
  rintro ⟨C,hi,hr,hs⟩
  let S := supp C
  let V := seen S
  let T := singles S
  let R := rest S
  have pos (l) : 1 ≤ (onL S l).card := by
    have e := mem_image_of_mem (Free.line C) (mem_univ l)
    rw [hr,mem_Icc,line_eq] at e
    by_contra! h
    have z : onL (supp C) l = ∅ := card_eq_zero.mp (by change (onL (supp C) l).card < 1 at h; omega)
    rw [z,sum_empty] at e
    omega
  have ss : S.card = q+5 := (count C).trans hs
  have vt : V.card = T.card := sizes hi
  have hb : 2*(3*n^2) ≤ 3*S.card + T.card := basic pos
  have vv : q+3 ≤ V.card := by omega
  have vr : V ⊆ S := filter_subset _ _
  have less := card_le_card vr
  have num := Nat.sub_add_cancel less
  rw [← card_sdiff_of_subset vr] at num
  have re : 3*n^2 ≤ R.card + T.card + 3*(S \ V).card := remaining S
  have many : q ≤ R.card := by omega
  have ne : (3:ℤ)*(n:ℤ)^2 = 2*(q:ℤ)+9 := by exact_mod_cast hN
  obtain ⟨eq,closed⟩ := tight hi a (3*(n:ℤ)^2) (q:ℤ) hr ne ha (by omega) pos (by exact_mod_cast many)
  change (R.card : ℤ) = q at eq
  have two : (S \ V).card = 2 := by omega
  obtain ⟨x,y,_,xy⟩ := card_eq_two.mp two
  let U := V.filter (fun p => w C p < a + q)
  have sub : U.image (w C) ⊆ Icc a (a+q-1) := by
    intro z hz
    obtain ⟨p,hp,rfl⟩ := mem_image.mp hz
    obtain ⟨pV,pl⟩ := mem_filter.mp hp
    have inI := visible_range hr (mem_image_of_mem (w C) pV)
    rw [mem_Icc] at inI ⊢
    omega
  have few := card_le_card sub
  have uv : U ⊆ V := filter_subset _ _
  rw [card_image_of_injOn ((vis hi).mono (show ↑U ⊆ (↑V : Set (Point n)) from uv)),Int.card_Icc] at few
  have three : 2 < (V \ U).card := by rw [card_sdiff_of_subset uv]; omega
  have hit (p) (hp : p ∈ V \ U) : corner p x y := by
    obtain ⟨v,no⟩ := mem_sdiff.mp hp
    exact blocked hi xy p v (closed p v (not_lt.mp (fun h => no (mem_filter.mpr ⟨v,h⟩))))
  obtain ⟨p,hp,r,hr',s,hs',hpr,hps,hrs⟩ := two_lt_card.mp three
  exact at_most_two (hit p hp) (hit r hr') (hit s hs') hpr hps hrs

end NumberCube.OddEdge
