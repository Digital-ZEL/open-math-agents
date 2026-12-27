import Distinct

/- For the distinct-sum variant, optimal support for every even order.
Use one six-cell tile in each block of a cyclic Latin square.
The scale factor keeps the sums from different tiles disjoint.
The sums in this construction need not be consecutive. -/
namespace NumberCube.Free.Even
open Finset
variable {m : ℕ} [NeZero m]

def tile : Array3 ℕ 2 := fun x y z =>
  if x = y ∧ y = z then 0 else 2^(x.val*4+y.val*2+z.val-1)

lemma size : support tile = 6 := by decide +kernel
lemma small : ∀ l : Line 2, 0 < line tile l ∧ line tile l < 64 := by decide +kernel
lemma local_inj : Distinct tile := by
  have h : ∀ l l' : Line 2, line tile l = line tile l' → l = l' := by decide +kernel
  exact fun _ _ => h _ _

abbrev Index (m : ℕ) := Fin (m*2) ≃ (Fin m × Fin 2)

def tag (i j : Fin m) := m*i.val+j.val

omit [NeZero m] in
lemma tags (i j a b : Fin m) (h : tag i j = tag a b) : i = a ∧ j = b := by
  unfold tag at h
  have p : 0 < m := Nat.zero_lt_of_lt j.isLt
  have h1 := congrArg (fun t : ℕ => t/m) h
  simp only [Nat.mul_add_div p, Nat.div_eq_of_lt j.isLt, Nat.div_eq_of_lt b.isLt, Nat.add_zero] at h1
  have hi := Fin.ext h1
  subst a
  exact ⟨rfl,Fin.ext (Nat.add_left_cancel h)⟩

lemma order (a b u v : ℕ) (h : a < b) (hu : u < 64) (hv : 0 < v) :
    64^a*u < 64^b*v := by
  calc
    64^a*u < 64^a*64 := Nat.mul_lt_mul_of_pos_left hu (Nat.pow_pos (by decide))
    _ = 64^(a+1) := (pow_succ _ _).symm
    _ ≤ 64^b := Nat.pow_le_pow_right (by decide) h
    _ ≤ 64^b*v := Nat.le_mul_of_pos_right _ hv

omit [NeZero m] in
lemma separate (i j a b : Fin m) (l r : Line 2)
    (h : 64^(tag i j)*line tile l = 64^(tag a b)*line tile r) :
    i=a ∧ j=b ∧ l=r := by
  have e : tag i j = tag a b := by
    rcases lt_trichotomy (tag i j) (tag a b) with ht|ht|ht
    · exact False.elim ((order _ _ _ _ ht (small l).2 (small r).1).ne h)
    · exact ht
    · exact False.elim ((order _ _ _ _ ht (small r).2 (small l).1).ne h.symm)
  obtain ⟨rfl,rfl⟩ := tags i j a b e
  exact ⟨rfl,rfl,local_inj (Nat.eq_of_mul_eq_mul_left (Nat.pow_pos (by decide)) h)⟩

def build (e : Index m) : Array3 ℕ (m*2) := fun x y z =>
  if (e x).1+(e y).1=(e z).1 then
    64^(tag (e x).1 (e y).1) * tile (e x).2 (e y).2 (e z).2
  else 0

def expand (e : Index m) (i j : Fin m) (l : Line 2) : Line (m*2) :=
  (l.1, e.symm (if l.1=0 then j else i,l.2.1),
    e.symm (if l.1=2 then j else i+j,l.2.2))

omit [NeZero m] in
lemma unroll (e : Index m) (g : Fin (m*2) → ℕ) :
    ∑ a, g a = ∑ i : Fin m, ∑ b : Fin 2, g (e.symm (i,b)) := by
  rw [← Equiv.sum_comp e.symm g,Fintype.sum_prod_type]

omit [NeZero m] in
lemma read (e : Index m) (i j : Fin m) (l : Line 2) :
    line (build e) (expand e i j l) = 64^(tag i j) * line tile l := by
  rcases l with ⟨a,b,c⟩
  fin_cases a
  · change (∑ x, build e x (e.symm (j,b)) (e.symm (i+j,c))) = 64^(tag i j) * ∑ x, tile x b c
    rw [unroll e]
    simp [build,mul_add]
  · change (∑ y, build e (e.symm (i,b)) y (e.symm (i+j,c))) = 64^(tag i j) * ∑ y, tile b y c
    rw [unroll e]
    simp [build,mul_add]
  · change (∑ z, build e (e.symm (i,b)) (e.symm (j,c)) z) = 64^(tag i j) * ∑ z, tile b c z
    rw [unroll e]
    simp [build,mul_add]

lemma onto (e : Index m) (l : Line (m*2)) :
    ∃ i j r, l = expand e i j r := by
  rcases l with ⟨a,x,y⟩
  obtain ⟨⟨i,b⟩,rfl⟩ := e.symm.surjective x
  obtain ⟨⟨j,c⟩,rfl⟩ := e.symm.surjective y
  fin_cases a
  · exact ⟨j-i,i,(0,b,c),by simp [expand]⟩
  · exact ⟨i,j-i,(1,b,c),by simp [expand]⟩
  · exact ⟨i,j,(2,b,c),by simp [expand]⟩

theorem unique (e : Index m) : Distinct (build e) := by
  intro u v h
  obtain ⟨i,j,l,rfl⟩ := onto e u
  obtain ⟨a,b,r,rfl⟩ := onto e v
  rw [read,read] at h
  obtain ⟨rfl,rfl,rfl⟩ := separate _ _ _ _ _ _ h
  rfl

omit [NeZero m] in
lemma support_size (e : Index m) : support (build e) = 6*m^2 := by
  have hz (i j : Fin m) (a b : Fin 2) :
      (∑ z, live (build e (e.symm (i,a)) (e.symm (j,b)) z)) =
        ∑ c, live (tile a b c) := by
    rw [unroll e]
    rw [sum_eq_single_of_mem (i+j) (mem_univ _) ?_]
    · simp [build,live]
    · intro k _ hk
      simp [build,Ne.symm hk,live]
  have hi (i : Fin m) :
      (∑ a : Fin 2, ∑ y, ∑ z, live (build e (e.symm (i,a)) y z)) = m*6 := by
    simp_rw [unroll e (fun y => ∑ z, live (build e (e.symm (i,_)) y z))]
    rw [sum_comm]
    simp_rw [hz]
    change (∑ _j : Fin m, support tile) = m*6
    simp [size]
  unfold support
  rw [unroll e]
  simp_rw [hi]
  simp only [sum_const,card_univ,Fintype.card_fin,smul_eq_mul]
  ring

/-- For order 2m the minimum support for distinct sums is exactly 6m².
The witness is nonnegative. Even signed competitors cannot improve it. -/
theorem all_even (m : ℕ) (hm : 1 ≤ m) :
    (∃ C : Array3 ℕ (m*2), Distinct C ∧ support C = 6*m^2) ∧
    (∀ C : Array3 ℤ (m*2), Distinct C → 6*m^2 ≤ support C) := by
  have : NeZero m := ⟨by omega⟩
  let e : Index m := Fintype.equivOfCardEq (by simp)
  refine ⟨⟨build e, unique e, support_size e⟩,?_⟩
  intro C h
  have hl := lower _ C h
  rw [show 6*(m*2)^2 = 24*m^2 by ring] at hl
  omega

end NumberCube.Free.Even
