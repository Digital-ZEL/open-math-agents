import Prescribed

namespace NumberCube
open Finset

namespace LatinThirds
variable {n : ℕ} [NeZero n]

/-- Two parallel cyclic Latin squares carry the main labels and the offsets. -/
private def label (a : ℤ) (x y : Fin n) : ℤ := a + ((3 * (n*x.val + y.val) : ℕ) : ℤ)

private def residue (x : Fin n) : Fin 3 := ⟨x.val % 3, by omega⟩

private def small (x y : Fin n) : ℤ := (residue y - residue x).val

def cube (n : ℕ) [NeZero n] (a : ℤ) : Free.Array3 ℤ n := fun x y z =>
  (if z = x+y then label a x y else 0) +
  (if z = x+y-1 then small x y else 0)

private lemma step (hd : 3 ∣ n) (x : Fin n) : residue (x+1) = residue x + 1 := by
  apply Fin.ext
  simp only [residue, Fin.val_add, Fin.val_one', Nat.add_mod_mod, Nat.mod_add_mod,
    Nat.mod_mod_of_dvd _ hd]

private lemma readX (a : ℤ) (x y : Fin n) :
    Free.line (cube n a) (0,y,x+y) = label a x y + small (x+1) y := by
  have eq (i : Fin n) : x+y = i+y-1 ↔ i = x+1 := by
    rw [eq_comm, sub_eq_iff_eq_add, add_right_comm x, add_left_inj]
  change (∑ i, cube n a i y (x+y)) = _
  simp [cube, sum_add_distrib, eq]

private lemma readY (a : ℤ) (x y : Fin n) :
    Free.line (cube n a) (1,x,x+y) = label a x y + small x (y+1) := by
  have eq (j : Fin n) : x+y = x+j-1 ↔ j = y+1 := by
    rw [eq_comm, sub_eq_iff_eq_add, add_assoc, add_right_inj]
  change (∑ j, cube n a x j (x+y)) = _
  simp [cube, sum_add_distrib, eq]

private lemma readZ (a : ℤ) (x y : Fin n) :
    Free.line (cube n a) (2,x,y) = label a x y + small x y := by
  change (∑ z, cube n a x y z) = _
  simp [cube, sum_add_distrib]

private lemma offsets (hd : 3 ∣ n) (a : ℤ) (x y : Fin n) (r : Fin 3) :
    ∃ l, Free.line (cube n a) l = label a x y + (r.val : ℤ) := by
  have all : ∀ u v w : Fin 3, v-(u+1) = w ∨ v+1-u = w ∨ v-u = w := by decide
  rcases all (residue x) (residue y) r with h|h|h
  · exact ⟨(0,y,x+y), by rw [readX, small, step hd, h]⟩
  · exact ⟨(1,x,x+y), by rw [readY, small, step hd, h]⟩
  · exact ⟨(2,x,y), by rw [readZ, small, h]⟩

private lemma covers (hd : 3 ∣ n) (a : ℤ) (t : Fin (3*n^2)) :
    ∃ l, Free.line (cube n a) l = a + (t.val : ℤ) := by
  have hn : 0 < n := Nat.pos_of_ne_zero (NeZero.ne n)
  have hq : t.val/3 < n*n := by
    rw [Nat.div_lt_iff_lt_mul (by decide : 0 < 3)]
    simpa only [pow_two, Nat.mul_comm 3] using t.isLt
  let x : Fin n := ⟨t.val/3/n, (Nat.div_lt_iff_lt_mul hn).mpr hq⟩
  let y : Fin n := ⟨t.val/3%n, Nat.mod_lt _ hn⟩
  let r : Fin 3 := ⟨t.val%3, Nat.mod_lt _ (by decide)⟩
  obtain ⟨l,hl⟩ := offsets hd a x y r
  refine ⟨l, hl.trans ?_⟩
  rw [label, add_assoc, ← Nat.cast_add]
  simp only [x,y,r,Nat.div_add_mod]

private lemma interval (hd : 3 ∣ n) (a : ℤ) :
    Free.Distinct (cube n a) ∧
    univ.image (Free.line (cube n a)) = Icc a (a + 3*(n:ℤ)^2-1) := by
  choose f hf using covers hd a
  have inj : Function.Injective f := by
    intro i j h
    have e := congrArg (Free.line (cube n a)) h
    rw [hf,hf] at e
    exact Fin.ext (Int.natCast_inj.mp (add_left_cancel e))
  have surj : Function.Surjective f :=
    ((Fintype.bijective_iff_injective_and_card f).mpr ⟨inj, by simp [Line,pow_two]⟩).2
  constructor
  · intro l m h
    obtain ⟨i,rfl⟩ := surj l
    obtain ⟨j,rfl⟩ := surj m
    rw [hf,hf] at h
    exact congrArg f (Fin.ext (Int.natCast_inj.mp (add_left_cancel h)))
  · ext b
    rw [mem_image, mem_Icc]
    have cast : ((3*n^2 : ℕ) : ℤ) = 3*(n:ℤ)^2 := by simp
    constructor
    · rintro ⟨l,_,rfl⟩
      obtain ⟨i,rfl⟩ := surj l
      rw [hf]
      have h := i.isLt
      omega
    · intro h
      let i : Fin (3*n^2) := ⟨(b-a).toNat, by omega⟩
      refine ⟨f i, mem_univ _, (hf i).trans ?_⟩
      dsimp only [i]
      omega

/-- At each main label precisely two incident offsets are nonzero.
Summing this identity gives three copies of the offset support. -/
private lemma small_count (hd : 3 ∣ n) :
    3 * (∑ x : Fin n, ∑ y : Fin n, Free.live (small x y)) = 2*n^2 := by
  let w := fun x y : Fin n => Free.live (small x y)
  have count (x y : Fin n) : w (x+1) y + w x (y+1) + w x y = 2 := by
    have h : ∀ u v : Fin 3,
        Free.live ((v-(u+1)).val : ℤ) + Free.live ((v+1-u).val : ℤ) +
          Free.live ((v-u).val : ℤ) = 2 := by decide
    simp only [w, small, step hd]
    exact h (residue x) (residue y)
  have hx : (∑ x, ∑ y, w (x+1) y) = ∑ x, ∑ y, w x y :=
    Equiv.sum_comp (Equiv.addRight 1) (fun x => ∑ y, w x y)
  have hy (x : Fin n) : (∑ y, w x (y+1)) = ∑ y, w x y :=
    Equiv.sum_comp (Equiv.addRight 1) (w x)
  have h := sum_congr (s₁ := univ) rfl (fun x _ =>
    sum_congr (s₁ := univ) rfl (fun y _ => count x y))
  simp only [sum_add_distrib,hy,hx,sum_const,card_univ,Fintype.card_fin,smul_eq_mul] at h
  change 3 * (∑ x, ∑ y, w x y) = _
  rw [show 2*n^2 = n*(n*2) by ring]
  omega

private lemma support_bound (hd : 3 ∣ n) (a : ℤ) :
    3 * Free.support (cube n a) ≤ 5*n^2 := by
  have bound (x y z : Fin n) :
      Free.live (cube n a x y z) ≤ (if z = x+y then 1 else 0) +
        (if z = x+y-1 then Free.live (small x y) else 0) := by
    unfold cube Free.live
    split_ifs <;> omega
  have row (x y : Fin n) :
      (∑ z, Free.live (cube n a x y z)) ≤ 1 + Free.live (small x y) := by
    simpa [sum_add_distrib] using sum_le_sum (s := univ) (fun z _ => bound x y z)
  have h := sum_le_sum (s := univ) (fun x _ =>
    sum_le_sum (s := univ) (fun y _ => row x y))
  simp only [sum_add_distrib,sum_const,card_univ,Fintype.card_fin,smul_eq_mul,mul_one] at h
  have t := small_count hd
  unfold Free.support
  rw [pow_two] at t ⊢
  omega

private lemma nonnegative (a : ℤ) (ha : 0 ≤ a) (x y z : Fin n) :
    0 ≤ cube n a x y z := by
  unfold cube label small
  split_ifs <;> omega

end LatinThirds

/-- For every order divisible by three, two parallel cyclic Latin squares
give consecutive sums at an arbitrary integer start with at most 15k² cells. -/
theorem latin_thirds (k : ℕ) (hk : 1 ≤ k) (a : ℤ) :
    ∃ C : Free.Array3 ℤ (3*k), Free.Distinct C ∧
      univ.image (Free.line C) = Icc a (a+3*((3*k:ℕ):ℤ)^2-1) ∧
      Free.support C ≤ 15*k^2 ∧ (0 ≤ a → ∀ i j l, 0 ≤ C i j l) := by
  have : NeZero (3*k) := ⟨by omega⟩
  have hd : 3 ∣ 3*k := ⟨k,rfl⟩
  obtain ⟨hi,hr⟩ := LatinThirds.interval hd a
  refine ⟨LatinThirds.cube (3*k) a, hi, hr, ?_, LatinThirds.nonnegative a⟩
  have hs := LatinThirds.support_bound hd a
  rw [show 5*(3*k)^2 = 3*(15*k^2) by ring] at hs
  omega

end NumberCube
