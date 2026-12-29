import Direct13

namespace NumberCube.Undilated

-- All positive-slope, undilated affine pieces with intercept error at most 82
-- are covered by this relaxation. No existence of a cube is assumed.
inductive Path (t : ℤ) : ℕ → ℕ → Prop where
  | empty : Path t 0 0
  | step {d q : ℕ} (prev : Path t d q) (r : ℕ) (c : ℤ)
      (lower : 1 ≤ c) (upper : c ≤ 6)
      (cap : t+12*(q:ℤ) ≤ 3*r)
      (lo : -82 ≤ 2*(t+12*(q:ℤ))-c*r)
      (hi : 2*(t+12*(q:ℤ))-c*r ≤ 82) : Path t (d+1) (q+r)

def num (i j k l m : ℕ) : ℤ := 5^i*13^j*9^k*7^l*29^m
def den (m : ℕ) : ℤ := 5^m

def Tracks (t x a b : ℤ) : Prop :=
  a*(t-82) ≤ b*(x-82) ∧ b*(x+82) ≤ a*(t+82)

private lemma advance {t x a b r c : ℤ} (h : Tracks t x a b) (hb : 0 < b)
    (hc : 1 ≤ c) (l : -82 ≤ 2*x-c*r) (u : 2*x-c*r ≤ 82) :
    Tracks t (x+12*r) ((c+24)*a) (c*b) := by
  obtain ⟨left,right⟩ := h
  have pos : 0 ≤ c+24 := by omega
  have hl := mul_le_mul_of_nonneg_left left pos
  have hr := mul_le_mul_of_nonneg_left right pos
  have low := mul_le_mul_of_nonneg_left l hb.le
  have high := mul_le_mul_of_nonneg_left u hb.le
  constructor <;> linarith only [hl,hr,low,high]

private lemma cancel {t x a b d : ℤ} (hd : 0 < d)
    (h : Tracks t x (d*a) (d*b)) : Tracks t x a b := by
  unfold Tracks at *
  simp only [mul_assoc] at h
  exact ⟨le_of_mul_le_mul_left h.1 hd,le_of_mul_le_mul_left h.2 hd⟩

theorem encode {t : ℤ} {d q : ℕ} (h : Path t d q) :
    (5:ℤ)^d*t ≤ t+12*q ∧
    ∃ i j k l m : ℕ, i ≤ 2*d ∧ j ≤ d ∧ k ≤ d ∧ l ≤ d ∧ m ≤ d ∧
       den m ≤ num i j k l m ∧ (0 < d → den m < num i j k l m) ∧
       Tracks t (t+12*q) (num i j k l m) (den m) := by
  induction h with
  | empty =>
    refine ⟨by simp,0,0,0,0,0,?_⟩
    simp [num,den,Tracks]
  | @step d q prev r c lower upper cap lo hi ih =>
    obtain ⟨depth,i,j,k,l,m,bi,bj,bk,bl,bm,ge,_,old⟩ := ih
    have pos : 0 < den m := by unfold den; positivity
    have a := advance old pos lower lo hi
    rw [show t+12*(q:ℤ)+12*(r:ℤ) = t+12*((↑(q+r):ℤ)) by omega] at a
    refine ⟨?_,?_⟩
    · rw [pow_succ,mul_right_comm]; omega
    interval_cases c
    · refine ⟨i+2,j,k,l,m,by omega,by omega,by omega,by omega,by omega,?_⟩
      rw [show num (i+2) (j) (k) (l) (m) = 25 * num i j k l m by unfold num; ring]
      refine ⟨by omega,by omega,?_⟩
      apply cancel (by decide : (0:ℤ) < 1)
      convert a using 1; ring
    · refine ⟨i,j+1,k,l,m,by omega,by omega,by omega,by omega,by omega,?_⟩
      rw [show num (i) (j+1) (k) (l) (m) = 13 * num i j k l m by unfold num; ring]
      refine ⟨by omega,by omega,?_⟩
      apply cancel (by decide : (0:ℤ) < 2)
      convert a using 1; ring
    · refine ⟨i,j,k+1,l,m,by omega,by omega,by omega,by omega,by omega,?_⟩
      rw [show num (i) (j) (k+1) (l) (m) = 9 * num i j k l m by unfold num; ring]
      refine ⟨by omega,by omega,?_⟩
      apply cancel (by decide : (0:ℤ) < 3)
      convert a using 1; ring
    · refine ⟨i,j,k,l+1,m,by omega,by omega,by omega,by omega,by omega,?_⟩
      rw [show num (i) (j) (k) (l+1) (m) = 7 * num i j k l m by unfold num; ring]
      refine ⟨by omega,by omega,?_⟩
      apply cancel (by decide : (0:ℤ) < 4)
      convert a using 1; ring
    · refine ⟨i,j,k,l,m+1,by omega,by omega,by omega,by omega,by omega,?_⟩
      rw [show num (i) (j) (k) (l) (m+1) = 29 * num i j k l m by unfold num; ring]
      rw [show den (m+1) = 5 * den m by unfold den; ring]
      refine ⟨by omega,by omega,?_⟩
      apply cancel (by decide : (0:ℤ) < 1)
      convert a using 1 <;> ring
    · refine ⟨i+1,j,k,l,m,by omega,by omega,by omega,by omega,by omega,?_⟩
      rw [show num (i+1) (j) (k) (l) (m) = 5 * num i j k l m by unfold num; ring]
      refine ⟨by omega,by omega,?_⟩
      apply cancel (by decide : (0:ℤ) < 6)
      convert a using 1; ring

private lemma narrow {x y a b q : ℤ} (lt : b < a)
    (h : Tracks x (x+12*q) a b) (g : Tracks y (y+12*q) a b) :
    x ≤ y+164 := by
  have w : (a-b)*x ≤ (a-b)*(y+164) := by linarith only [h.1,g.2]
  exact le_of_mul_le_mul_left w (by omega)

abbrev Box (D : ℕ) :=
  Fin (2*D+1) × Fin (D+1) × Fin (D+1) × Fin (D+1) × Fin (D+1) × Fin 165

def Fits {D : ℕ} (q : ℕ) (t : ℤ) (c : Box D) : Prop :=
  let a := num c.1.val c.2.1.val c.2.2.1.val c.2.2.2.1.val c.2.2.2.2.1.val
  let b := den c.2.2.2.2.1.val
  b < a ∧ Tracks t (t+12*q) a b ∧ t % 165 = c.2.2.2.2.2.val

theorem uniqueness {D q : ℕ} {x y : ℤ} {c : Box D}
    (hx : Fits q x c) (hy : Fits q y c) : x = y := by
  obtain ⟨h,r,m⟩ := hx
  obtain ⟨_,s,n⟩ := hy
  have l := narrow h r s
  have u := narrow h s r
  omega

theorem fit {D q : ℕ} (bound : 12*q+1 ≤ 5^D)
    (t : ℤ) (ht : 7 < t) (possible : ∃ d, 0 < d ∧ Path t d q) :
    ∃ c : Box D, Fits q t c := by
  obtain ⟨d,p,h⟩ := possible
  obtain ⟨depth,i,j,k,l,m,bi,bj,bk,bl,bm,_,lt,track⟩ := encode h
  have dD : d ≤ D := by
    by_contra! ne
    have a := Nat.pow_lt_pow_right (by decide : 1 < 5) ne
    have b : 12*(q:ℤ)+1 < (5:ℤ)^d := by exact_mod_cast lt_of_le_of_lt bound a
    have mul := mul_le_mul_of_nonneg_left (show 1 ≤ t by omega) (show 0 ≤ (5:ℤ)^d-1 by omega)
    linarith
  exact ⟨(⟨i,by omega⟩,⟨j,by omega⟩,⟨k,by omega⟩,⟨l,by omega⟩,⟨m,by omega⟩,
          ⟨(t%165).toNat,by omega⟩),lt p,track,by simp; omega⟩

/-- Any list of distinct positive starts above seven from undilated
    affine pieces has at most fifth-power logarithmic size. -/
theorem ceiling (q D n : ℕ) (bound : 12*q+1 ≤ 5^D)
    (t : Fin n → ℤ) (inj : Function.Injective t)
    (good : ∀ i, 7 < t i ∧ ∃ d, 0 < d ∧ Path (t i) d q) :
    n ≤ (2*D+1)*(D+1)^4*165 := by
  choose f valid using fun i => fit bound (t i) (good i).1 (good i).2
  have one : Function.Injective f := by
    intro i j eq
    have h := valid i
    rw [eq] at h
    exact inj (uniqueness h (valid j))
  have lim := Fintype.card_le_of_injective f one
  simp only [Box,Fintype.card_fin,Fintype.card_prod] at lim
  convert lim using 1
  ring

end NumberCube.Undilated
