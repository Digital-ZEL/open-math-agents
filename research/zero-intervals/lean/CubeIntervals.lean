import UniformStarts
import Mathlib.Tactic.IntervalCases

/- Module Staircase -/

namespace NumberCube

/-- The number of cells that the signed deficit inequality allows one to
    save from the uniform budget. The lower bound holds at every side from
    three onwards whenever zero is not a target. -/
def allowance (n : ℕ) (a : ℤ) : ℕ :=
  ((2*(3*(n:ℤ)^2-endStart n a) + (if n%3 = 0 then 1 else 10))/27).toNat

theorem staircase_lower {n s : ℕ} {a : ℤ} (hn : 3 ≤ n)
    (ha : 0 < endStart n a) (hs : s ∈ fixedSupport n a) :
    (5*n^2+2)/3 ≤ s + allowance n a := by
  have h9 : 9 ≤ n^2 := by simpa [pow_two] using Nat.mul_le_mul hn hn
  have hmod : n^2 % 3 = if n%3 = 0 then 0 else 1 := by
    rw [pow_two,Nat.mul_mod]
    rcases (show n%3 = 0 ∨ n%3 = 1 ∨ n%3 = 2 by omega) with h|h|h <;> simp [h]
  let q : ℤ := 9*(allowance n a : ℤ) + (if n%3 = 0 then 9 else 6)
  have hq : 1 ≤ q ∧ q ≤ 3*(n:ℤ)^2 ∧
      6*(n:ℤ)^2 + 1 < 2*endStart n a + 3*q := by
    unfold q allowance
    rw [← Nat.cast_pow]
    split <;> omega
  have h := deficit_lower hs ha hq.1 hq.2.1 hq.2.2
  rw [← Nat.cast_pow] at h
  unfold q at h
  split at hmod <;> split at h <;> omega

/-- Any witness that reaches this bound is minimal, including for signed
    competitors. Existence of the witness is an explicit premise. -/
theorem staircase_exact {n : ℕ} {a : ℤ} (hn : 3 ≤ n)
    (ha : 0 < endStart n a)
    (w : ∃ s ∈ fixedSupport n a, s + allowance n a ≤ (5*n^2+2)/3) :
    IsLeast (fixedSupport n a) ((5*n^2+2)/3 - allowance n a) := by
  obtain ⟨s,hs,h⟩ := w
  have lo := staircase_lower hn ha hs
  refine ⟨(show s = (5*n^2+2)/3 - allowance n a by omega) ▸ hs, ?_⟩
  intro t ht
  have := staircase_lower hn ha ht
  omega

end NumberCube
/- Module CycleLabels -/

namespace NumberCube.Cycles

def links : List ℤ → List ℤ
  | [] => []
  | a :: rest => List.zipWith (· + ·) (a :: rest) (rest ++ [a])

def covers (fixed : List (List ℤ)) (moving : ℤ → List (List ℤ))
    (m x : ℤ) (f : List ℤ → List ℤ) : Prop :=
  x ∈ fixed.flatMap f ∨ ∃ t : ℤ, 0 ≤ t ∧ t < m-1 ∧ x ∈ (moving t).flatMap f

def complete (F : ℤ → List (List ℤ)) (V : ℤ → ℤ → List (List ℤ)) (m c : ℤ) : Prop :=
  (∀ x : ℤ, 0 ≤ x → x < c → covers (F m) (V m) m x id) ∧
  (∀ x : ℤ, (c-1)/2 ≤ x → x < 3*c/2 → (c%2 = 1 ∨ x ≠ c-1) →
    covers (F m) (V m) m x links)

set_option maxHeartbeats 12000000
set_option maxRecDepth 8000

def even9F (m : ℤ) : List (List ℤ) := [
    [m - 1, 10*m - 1, 16*m + 1, 6*m, 5*m - 1, 14*m + 1, 7*m, 11*m, 14*m],
    [m, 10*m, 3*m - 1, 12*m + 1, 4*m - 1, 5*m, 16*m, 8*m, 12*m]]
def even9V (m t : ℤ) : List (List ℤ) := [
    [t, 9*m + t, 18*m - 1 - 2*t, 2*m + t, 11*m + 1 + t, 14*m - 2 - 2*t, 4*m + t, 7*m + 1 + t, 16*m - 1 - 2*t],
    [m + 1 + t, 10*m + 1 + t, 16*m - 2 - 2*t, 5*m + 1 + t, 8*m + 1 + t, 14*m - 1 - 2*t, 3*m + t, 6*m + 1 + t, 18*m - 2 - 2*t]]
theorem even9_cover (m : ℤ) (hm : 1 ≤ m) : complete even9F even9V m (18*m) := by
  constructor
  · intro x hl hu
    by_contra h
    have hF : x ∉ (even9F m).flatMap id := fun hx => h (.inl hx)
    have hV (t : ℤ) (h₁ : 0 ≤ t) (h₂ : t < m-1) : x ∉ (even9V m t).flatMap id :=
      fun hx => h (.inr ⟨t,h₁,h₂,hx⟩)
    simp only [even9F, even9V, List.flatMap_cons, List.flatMap_nil,
      List.mem_append, id_eq, List.mem_cons, List.not_mem_nil, or_false, not_or] at hF hV
    have p0 : m - 2 < x := by
      clear hF
      have lower : 0 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (0))) (by omega) (by omega)
      exact Z.1.1 (by omega)
    have p1 : m - 1 < x := by
      have hne := hF.1.1
      clear hF hV; omega
    clear p0
    have p2 : m < x := by
      have hne := hF.2.1
      clear hF hV; omega
    clear p1
    have p3 : 2*m - 1 < x := by
      clear hF
      have lower : m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (m + 1))) (by omega) (by omega)
      exact Z.2.1 (by omega)
    clear p2
    have p4 : 3*m - 2 < x := by
      clear hF
      have lower : 2*m ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (2*m))) (by omega) (by omega)
      exact Z.1.2.2.2.1 (by omega)
    clear p3
    have p5 : 3*m - 1 < x := by
      have hne := hF.2.2.2.1
      clear hF hV; omega
    clear p4
    have p6 : 4*m - 2 < x := by
      clear hF
      have lower : 3*m ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (3*m))) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.1 (by omega)
    clear p5
    have p7 : 4*m - 1 < x := by
      have hne := hF.2.2.2.2.2.1
      clear hF hV; omega
    clear p6
    have p8 : 5*m - 2 < x := by
      clear hF
      have lower : 4*m ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (4*m))) (by omega) (by omega)
      exact Z.1.2.2.2.2.2.2.1 (by omega)
    clear p7
    have p9 : 5*m - 1 < x := by
      have hne := hF.1.2.2.2.2.1
      clear hF hV; omega
    clear p8
    have p10 : 5*m < x := by
      have hne := hF.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p9
    have p11 : 6*m - 1 < x := by
      clear hF
      have lower : 5*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (5*m + 1))) (by omega) (by omega)
      exact Z.2.2.2.2.1 (by omega)
    clear p10
    have p12 : 6*m < x := by
      have hne := hF.1.2.2.2.1
      clear hF hV; omega
    clear p11
    have p13 : 7*m - 1 < x := by
      clear hF
      have lower : 6*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (6*m + 1))) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.1 (by omega)
    clear p12
    have p14 : 7*m < x := by
      have hne := hF.1.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p13
    have p15 : 8*m - 1 < x := by
      clear hF
      have lower : 7*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (7*m + 1))) (by omega) (by omega)
      exact Z.1.2.2.2.2.2.2.2.1 (by omega)
    clear p14
    have p16 : 8*m < x := by
      have hne := hF.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p15
    have p17 : 9*m - 1 < x := by
      clear hF
      have lower : 8*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (8*m + 1))) (by omega) (by omega)
      exact Z.2.2.2.2.2.1 (by omega)
    clear p16
    have p18 : 10*m - 2 < x := by
      clear hF
      have lower : 9*m ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (9*m))) (by omega) (by omega)
      exact Z.1.2.1 (by omega)
    clear p17
    have p19 : 10*m - 1 < x := by
      have hne := hF.1.2.1
      clear hF hV; omega
    clear p18
    have p20 : 10*m < x := by
      have hne := hF.2.2.1
      clear hF hV; omega
    clear p19
    have p21 : 11*m - 1 < x := by
      clear hF
      have lower : 10*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (10*m + 1))) (by omega) (by omega)
      exact Z.2.2.1 (by omega)
    clear p20
    have p22 : 11*m < x := by
      have hne := hF.1.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p21
    have p23 : 12*m - 1 < x := by
      clear hF
      have lower : 11*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (11*m + 1))) (by omega) (by omega)
      exact Z.1.2.2.2.2.1 (by omega)
    clear p22
    have p24 : 12*m < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2
      clear hF hV; omega
    clear p23
    have p25 : 12*m + 1 < x := by
      have hne := hF.2.2.2.2.1
      clear hF hV; omega
    clear p24
    have p26 : 14*m - 1 < x := by
      clear hF
      have lower : 12*m + 2 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (12*m + 2)) % 2 = 0
      · have Z := hV (((14*m - 2) - x) / 2) (by omega) (by omega)
        exact Z.1.2.2.2.2.2.1 (by omega)
      · have Z := hV (((14*m - 1) - x) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.1 (by omega)
    clear p25
    have p27 : 14*m < x := by
      have hne := hF.1.2.2.2.2.2.2.2.2
      clear hF hV; omega
    clear p26
    have p28 : 14*m + 1 < x := by
      have hne := hF.1.2.2.2.2.2.1
      clear hF hV; omega
    clear p27
    have p29 : 16*m - 1 < x := by
      clear hF
      have lower : 14*m + 2 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (14*m + 2)) % 2 = 0
      · have Z := hV (((16*m - 2) - x) / 2) (by omega) (by omega)
        exact Z.2.2.2.1 (by omega)
      · have Z := hV (((16*m - 1) - x) / 2) (by omega) (by omega)
        exact Z.1.2.2.2.2.2.2.2.2 (by omega)
    clear p28
    have p30 : 16*m < x := by
      have hne := hF.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p29
    have p31 : 16*m + 1 < x := by
      have hne := hF.1.2.2.1
      clear hF hV; omega
    clear p30
    have p32 : 18*m - 1 < x := by
      clear hF
      have lower : 16*m + 2 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (16*m + 2)) % 2 = 0
      · have Z := hV (((18*m - 2) - x) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2 (by omega)
      · have Z := hV (((18*m - 1) - x) / 2) (by omega) (by omega)
        exact Z.1.2.2.1 (by omega)
    clear p31
    clear hF hV; omega
  · intro x hl hu hg
    by_contra h
    have hF : x ∉ (even9F m).flatMap links := fun hx => h (.inl hx)
    have hV (t : ℤ) (h₁ : 0 ≤ t) (h₂ : t < m-1) : x ∉ (even9V m t).flatMap links :=
      fun hx => h (.inr ⟨t,h₁,h₂,hx⟩)
    simp only [even9F, even9V, List.flatMap_cons, List.flatMap_nil,
      links, List.zipWith, List.cons_append, List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hF hV
    have p0 : 9*m - 1 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    have p1 : 11*m - 3 < x := by
      clear hF
      have lower : 9*m ≤ x := by omega
      by_contra bad
      by_cases par : (x - (9*m)) % 2 = 0
      · have Z := hV ((x - (9*m)) / 2) (by omega) (by omega)
        exact Z.1 (by omega)
      · have Z := hV ((x - (9*m + 1)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p0
    have p2 : 11*m - 2 < x := by
      have hne := hF.1
      clear hF hV; omega
    clear p1
    have p3 : 11*m - 1 < x := by
      have hne := hF.2.2.2.1
      clear hF hV; omega
    clear p2
    have p4 : 11*m < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p3
    have p5 : 13*m - 2 < x := by
      clear hF
      have lower : 11*m + 1 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (11*m + 1)) % 2 = 0
      · have Z := hV ((x - (11*m + 1)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.1 (by omega)
      · have Z := hV ((x - (11*m + 2)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p4
    have p6 : 13*m - 1 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p5
    have p7 : 13*m < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
      clear hF hV; omega
    clear p6
    have p8 : 15*m - 2 < x := by
      clear hF
      have lower : 13*m + 1 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (13*m + 1)) % 2 = 0
      · have Z := hV ((x - (13*m + 1)) / 2) (by omega) (by omega)
        exact Z.2.2.2.1 (by omega)
      · have Z := hV ((x - (13*m + 2)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p7
    have p9 : 15*m - 1 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p8
    have p10 : 15*m < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p9
    have p11 : 16*m - 1 < x := by
      clear hF
      have lower : 15*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV (((16*m - 1) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.1 (by omega)
    clear p10
    have p12 : 16*m < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p11
    have p13 : 17*m - 1 < x := by
      clear hF
      have lower : 16*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV (((17*m - 1) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p12
    have p14 : 18*m - 2 < x := by
      clear hF
      have lower : 17*m ≤ x := by omega
      by_contra bad
      have Z := hV (((18*m - 2) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.1 (by omega)
    clear p13
    have p15 : 18*m < x := by
      have hne := hF.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p14
    have p16 : 19*m - 1 < x := by
      clear hF
      have lower : 18*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV (((19*m - 1) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2 (by omega)
    clear p15
    have p17 : 19*m < x := by
      have hne := hF.2.2.2.2.1
      clear hF hV; omega
    clear p16
    have p18 : 20*m - 1 < x := by
      clear hF
      have lower : 19*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV (((20*m - 1) - x)) (by omega) (by omega)
      exact Z.2.2.1 (by omega)
    clear p17
    have p19 : 20*m < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p18
    have p20 : 21*m - 1 < x := by
      clear hF
      have lower : 20*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV (((21*m - 1) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p19
    have p21 : 21*m < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p20
    have p22 : 21*m + 1 < x := by
      have hne := hF.2.2.2.2.2.1
      clear hF hV; omega
    clear p21
    have p23 : 22*m < x := by
      clear hF
      have lower : 21*m + 2 ≤ x := by omega
      by_contra bad
      have Z := hV (((22*m) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p22
    have p24 : 22*m + 1 < x := by
      have hne := hF.2.2.1
      clear hF hV; omega
    clear p23
    have p25 : 23*m < x := by
      clear hF
      have lower : 22*m + 2 ≤ x := by omega
      by_contra bad
      have Z := hV (((23*m) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.1 (by omega)
    clear p24
    have p26 : 24*m - 1 < x := by
      clear hF
      have lower : 23*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV (((24*m - 1) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p25
    have p27 : 24*m < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p26
    have p28 : 25*m - 1 < x := by
      clear hF
      have lower : 24*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV (((25*m - 1) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.1 (by omega)
    clear p27
    have p29 : 25*m < x := by
      have hne := hF.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p28
    have p30 : 26*m - 1 < x := by
      clear hF
      have lower : 25*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV (((26*m - 1) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p29
    have p31 : 26*m < x := by
      have hne := hF.2.1
      clear hF hV; omega
    clear p30
    have p32 : 27*m - 1 < x := by
      clear hF
      have lower : 26*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV (((27*m - 1) - x)) (by omega) (by omega)
      exact Z.2.1 (by omega)
    clear p31
    clear hF hV; omega
def odd9F (m : ℤ) : List (List ℤ) := [
    [m - 1, 12*m - 7, 2*m - 1, 13*m - 7, 6*m - 4, 14*m - 7, 7*m - 4, 18*m - 10, 8*m - 4]]
def odd9V (m t : ℤ) : List (List ℤ) := [
    [t, 11*m - 6 + t, 4*m - 3 - 2*t, 12*m - 6 + t, 5*m - 3 + t, 16*m - 9 - 2*t, 6*m - 3 + t, 17*m - 9 + t, 10*m - 6 - 2*t],
    [m + t, 10*m - 5 + t, 4*m - 4 - 2*t, 13*m - 6 + t, 4*m - 2 + t, 16*m - 10 - 2*t, 7*m - 3 + t, 16*m - 8 + t, 10*m - 7 - 2*t]]
theorem odd9_cover (m : ℤ) (hm : 1 ≤ m) : complete odd9F odd9V m (18*m - 9) := by
  constructor
  · intro x hl hu
    by_contra h
    have hF : x ∉ (odd9F m).flatMap id := fun hx => h (.inl hx)
    have hV (t : ℤ) (h₁ : 0 ≤ t) (h₂ : t < m-1) : x ∉ (odd9V m t).flatMap id :=
      fun hx => h (.inr ⟨t,h₁,h₂,hx⟩)
    simp only [odd9F, odd9V, List.flatMap_cons, List.flatMap_nil,
      List.mem_append, id_eq, List.mem_cons, List.not_mem_nil, or_false, not_or] at hF hV
    have p0 : m - 2 < x := by
      clear hF
      have lower : 0 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (0))) (by omega) (by omega)
      exact Z.1.1 (by omega)
    have p1 : m - 1 < x := by
      have hne := hF.1
      clear hF hV; omega
    clear p0
    have p2 : 2*m - 2 < x := by
      clear hF
      have lower : m ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (m))) (by omega) (by omega)
      exact Z.2.1 (by omega)
    clear p1
    have p3 : 2*m - 1 < x := by
      have hne := hF.2.2.1
      clear hF hV; omega
    clear p2
    have p4 : 4*m - 3 < x := by
      clear hF
      have lower : 2*m ≤ x := by omega
      by_contra bad
      by_cases par : (x - (2*m)) % 2 = 0
      · have Z := hV (((4*m - 4) - x) / 2) (by omega) (by omega)
        exact Z.2.2.2.1 (by omega)
      · have Z := hV (((4*m - 3) - x) / 2) (by omega) (by omega)
        exact Z.1.2.2.1 (by omega)
    clear p3
    have p5 : 5*m - 4 < x := by
      clear hF
      have lower : 4*m - 2 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (4*m - 2))) (by omega) (by omega)
      exact Z.2.2.2.2.2.1 (by omega)
    clear p4
    have p6 : 6*m - 5 < x := by
      clear hF
      have lower : 5*m - 3 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (5*m - 3))) (by omega) (by omega)
      exact Z.1.2.2.2.2.1 (by omega)
    clear p5
    have p7 : 6*m - 4 < x := by
      have hne := hF.2.2.2.2.1
      clear hF hV; omega
    clear p6
    have p8 : 7*m - 5 < x := by
      clear hF
      have lower : 6*m - 3 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (6*m - 3))) (by omega) (by omega)
      exact Z.1.2.2.2.2.2.2.1 (by omega)
    clear p7
    have p9 : 7*m - 4 < x := by
      have hne := hF.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p8
    have p10 : 8*m - 5 < x := by
      clear hF
      have lower : 7*m - 3 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (7*m - 3))) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.1 (by omega)
    clear p9
    have p11 : 8*m - 4 < x := by
      have hne := hF.2.2.2.2.2.2.2.2
      clear hF hV; omega
    clear p10
    have p12 : 10*m - 6 < x := by
      clear hF
      have lower : 8*m - 3 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (8*m - 3)) % 2 = 0
      · have Z := hV (((10*m - 7) - x) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2 (by omega)
      · have Z := hV (((10*m - 6) - x) / 2) (by omega) (by omega)
        exact Z.1.2.2.2.2.2.2.2.2 (by omega)
    clear p11
    have p13 : 11*m - 7 < x := by
      clear hF
      have lower : 10*m - 5 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (10*m - 5))) (by omega) (by omega)
      exact Z.2.2.1 (by omega)
    clear p12
    have p14 : 12*m - 8 < x := by
      clear hF
      have lower : 11*m - 6 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (11*m - 6))) (by omega) (by omega)
      exact Z.1.2.1 (by omega)
    clear p13
    have p15 : 12*m - 7 < x := by
      have hne := hF.2.1
      clear hF hV; omega
    clear p14
    have p16 : 13*m - 8 < x := by
      clear hF
      have lower : 12*m - 6 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (12*m - 6))) (by omega) (by omega)
      exact Z.1.2.2.2.1 (by omega)
    clear p15
    have p17 : 13*m - 7 < x := by
      have hne := hF.2.2.2.1
      clear hF hV; omega
    clear p16
    have p18 : 14*m - 8 < x := by
      clear hF
      have lower : 13*m - 6 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (13*m - 6))) (by omega) (by omega)
      exact Z.2.2.2.2.1 (by omega)
    clear p17
    have p19 : 14*m - 7 < x := by
      have hne := hF.2.2.2.2.2.1
      clear hF hV; omega
    clear p18
    have p20 : 16*m - 9 < x := by
      clear hF
      have lower : 14*m - 6 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (14*m - 6)) % 2 = 0
      · have Z := hV (((16*m - 10) - x) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.1 (by omega)
      · have Z := hV (((16*m - 9) - x) / 2) (by omega) (by omega)
        exact Z.1.2.2.2.2.2.1 (by omega)
    clear p19
    have p21 : 17*m - 10 < x := by
      clear hF
      have lower : 16*m - 8 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (16*m - 8))) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.1 (by omega)
    clear p20
    have p22 : 18*m - 11 < x := by
      clear hF
      have lower : 17*m - 9 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (17*m - 9))) (by omega) (by omega)
      exact Z.1.2.2.2.2.2.2.2.1 (by omega)
    clear p21
    have p23 : 18*m - 10 < x := by
      have hne := hF.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p22
    clear hF hV; omega
  · intro x hl hu hg
    by_contra h
    have hF : x ∉ (odd9F m).flatMap links := fun hx => h (.inl hx)
    have hV (t : ℤ) (h₁ : 0 ≤ t) (h₂ : t < m-1) : x ∉ (odd9V m t).flatMap links :=
      fun hx => h (.inr ⟨t,h₁,h₂,hx⟩)
    simp only [odd9F, odd9V, List.flatMap_cons, List.flatMap_nil,
      links, List.zipWith, List.cons_append, List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hF hV
    have p0 : 9*m - 5 < x := by
      have hne := hF.2.2.2.2.2.2.2.2
      clear hF hV; omega
    have p1 : 10*m - 6 < x := by
      clear hF
      have lower : 9*m - 4 ≤ x := by omega
      by_contra bad
      have Z := hV (((10*m - 6) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.1 (by omega)
    clear p0
    have p2 : 11*m - 7 < x := by
      clear hF
      have lower : 10*m - 5 ≤ x := by omega
      by_contra bad
      have Z := hV (((11*m - 7) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2 (by omega)
    clear p1
    have p3 : 13*m - 9 < x := by
      clear hF
      have lower : 11*m - 6 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (11*m - 6)) % 2 = 0
      · have Z := hV ((x - (11*m - 6)) / 2) (by omega) (by omega)
        exact Z.1 (by omega)
      · have Z := hV ((x - (11*m - 5)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p2
    have p4 : 13*m - 8 < x := by
      have hne := hF.1
      clear hF hV; omega
    clear p3
    have p5 : 14*m - 9 < x := by
      clear hF
      have lower : 13*m - 7 ≤ x := by omega
      by_contra bad
      have Z := hV (((14*m - 9) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p4
    have p6 : 14*m - 8 < x := by
      have hne := hF.2.1
      clear hF hV; omega
    clear p5
    have p7 : 15*m - 9 < x := by
      clear hF
      have lower : 14*m - 7 ≤ x := by omega
      by_contra bad
      have Z := hV (((15*m - 9) - x)) (by omega) (by omega)
      exact Z.2.1 (by omega)
    clear p6
    have p8 : 15*m - 8 < x := by
      have hne := hF.2.2.1
      clear hF hV; omega
    clear p7
    have p9 : 16*m - 9 < x := by
      clear hF
      have lower : 15*m - 7 ≤ x := by omega
      by_contra bad
      have Z := hV (((16*m - 9) - x)) (by omega) (by omega)
      exact Z.2.2.1 (by omega)
    clear p8
    have p10 : 17*m - 10 < x := by
      clear hF
      have lower : 16*m - 8 ≤ x := by omega
      by_contra bad
      have Z := hV (((17*m - 10) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p9
    have p11 : 19*m - 12 < x := by
      clear hF
      have lower : 17*m - 9 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (17*m - 9)) % 2 = 0
      · have Z := hV ((x - (17*m - 9)) / 2) (by omega) (by omega)
        exact Z.2.2.2.1 (by omega)
      · have Z := hV ((x - (17*m - 8)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p10
    have p12 : 19*m - 11 < x := by
      have hne := hF.2.2.2.1
      clear hF hV; omega
    clear p11
    have p13 : 20*m - 12 < x := by
      clear hF
      have lower : 19*m - 10 ≤ x := by omega
      by_contra bad
      have Z := hV (((20*m - 12) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p12
    have p14 : 20*m - 11 < x := by
      have hne := hF.2.2.2.2.1
      clear hF hV; omega
    clear p13
    have p15 : 21*m - 12 < x := by
      clear hF
      have lower : 20*m - 10 ≤ x := by omega
      by_contra bad
      have Z := hV (((21*m - 12) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.1 (by omega)
    clear p14
    have p16 : 21*m - 11 < x := by
      have hne := hF.2.2.2.2.2.1
      clear hF hV; omega
    clear p15
    have p17 : 22*m - 12 < x := by
      clear hF
      have lower : 21*m - 10 ≤ x := by omega
      by_contra bad
      have Z := hV (((22*m - 12) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.1 (by omega)
    clear p16
    have p18 : 23*m - 13 < x := by
      clear hF
      have lower : 22*m - 11 ≤ x := by omega
      by_contra bad
      have Z := hV (((23*m - 13) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p17
    have p19 : 25*m - 15 < x := by
      clear hF
      have lower : 23*m - 12 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (23*m - 12)) % 2 = 0
      · have Z := hV ((x - (23*m - 12)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.1 (by omega)
      · have Z := hV ((x - (23*m - 11)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p18
    have p20 : 25*m - 14 < x := by
      have hne := hF.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p19
    have p21 : 26*m - 15 < x := by
      clear hF
      have lower : 25*m - 13 ≤ x := by omega
      by_contra bad
      have Z := hV (((26*m - 15) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p20
    have p22 : 26*m - 14 < x := by
      have hne := hF.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p21
    have p23 : 27*m - 15 < x := by
      clear hF
      have lower : 26*m - 13 ≤ x := by omega
      by_contra bad
      have Z := hV (((27*m - 15) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.1 (by omega)
    clear p22
    clear hF hV; omega
def even6F (m : ℤ) : List (List ℤ) := [
    [m - 1, 10*m - 2, 5*m - 1, 16*m - 2, 6*m - 1, 12*m - 2],
    [m, 8*m - 2, 12*m - 1, 4*m - 1, 14*m - 1, 9*m - 2, 2*m, 11*m - 2, 14*m - 2]]
def even6V (m t : ℤ) : List (List ℤ) := [
    [t, 9*m - 1 + t, 18*m - 5 - 2*t, 2*m + 1 + t, 11*m - 1 + t, 14*m - 4 - 2*t, 4*m + t, 7*m - 1 + t, 16*m - 3 - 2*t],
    [m + 1 + t, 10*m - 1 + t, 16*m - 4 - 2*t, 5*m + t, 8*m - 1 + t, 14*m - 3 - 2*t, 3*m + t, 6*m + t, 18*m - 4 - 2*t]]
theorem even6_cover (m : ℤ) (hm : 1 ≤ m) : complete even6F even6V m (18*m - 3) := by
  constructor
  · intro x hl hu
    by_contra h
    have hF : x ∉ (even6F m).flatMap id := fun hx => h (.inl hx)
    have hV (t : ℤ) (h₁ : 0 ≤ t) (h₂ : t < m-1) : x ∉ (even6V m t).flatMap id :=
      fun hx => h (.inr ⟨t,h₁,h₂,hx⟩)
    simp only [even6F, even6V, List.flatMap_cons, List.flatMap_nil,
      List.mem_append, id_eq, List.mem_cons, List.not_mem_nil, or_false, not_or] at hF hV
    have p0 : m - 2 < x := by
      clear hF
      have lower : 0 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (0))) (by omega) (by omega)
      exact Z.1.1 (by omega)
    have p1 : m - 1 < x := by
      have hne := hF.1.1
      clear hF hV; omega
    clear p0
    have p2 : m < x := by
      have hne := hF.2.1
      clear hF hV; omega
    clear p1
    have p3 : 2*m - 1 < x := by
      clear hF
      have lower : m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (m + 1))) (by omega) (by omega)
      exact Z.2.1 (by omega)
    clear p2
    have p4 : 2*m < x := by
      have hne := hF.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p3
    have p5 : 3*m - 1 < x := by
      clear hF
      have lower : 2*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (2*m + 1))) (by omega) (by omega)
      exact Z.1.2.2.2.1 (by omega)
    clear p4
    have p6 : 4*m - 2 < x := by
      clear hF
      have lower : 3*m ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (3*m))) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.1 (by omega)
    clear p5
    have p7 : 4*m - 1 < x := by
      have hne := hF.2.2.2.2.1
      clear hF hV; omega
    clear p6
    have p8 : 5*m - 2 < x := by
      clear hF
      have lower : 4*m ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (4*m))) (by omega) (by omega)
      exact Z.1.2.2.2.2.2.2.1 (by omega)
    clear p7
    have p9 : 5*m - 1 < x := by
      have hne := hF.1.2.2.1
      clear hF hV; omega
    clear p8
    have p10 : 6*m - 2 < x := by
      clear hF
      have lower : 5*m ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (5*m))) (by omega) (by omega)
      exact Z.2.2.2.2.1 (by omega)
    clear p9
    have p11 : 6*m - 1 < x := by
      have hne := hF.1.2.2.2.2.1
      clear hF hV; omega
    clear p10
    have p12 : 7*m - 2 < x := by
      clear hF
      have lower : 6*m ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (6*m))) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.1 (by omega)
    clear p11
    have p13 : 8*m - 3 < x := by
      clear hF
      have lower : 7*m - 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (7*m - 1))) (by omega) (by omega)
      exact Z.1.2.2.2.2.2.2.2.1 (by omega)
    clear p12
    have p14 : 8*m - 2 < x := by
      have hne := hF.2.2.1
      clear hF hV; omega
    clear p13
    have p15 : 9*m - 3 < x := by
      clear hF
      have lower : 8*m - 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (8*m - 1))) (by omega) (by omega)
      exact Z.2.2.2.2.2.1 (by omega)
    clear p14
    have p16 : 9*m - 2 < x := by
      have hne := hF.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p15
    have p17 : 10*m - 3 < x := by
      clear hF
      have lower : 9*m - 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (9*m - 1))) (by omega) (by omega)
      exact Z.1.2.1 (by omega)
    clear p16
    have p18 : 10*m - 2 < x := by
      have hne := hF.1.2.1
      clear hF hV; omega
    clear p17
    have p19 : 11*m - 3 < x := by
      clear hF
      have lower : 10*m - 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (10*m - 1))) (by omega) (by omega)
      exact Z.2.2.1 (by omega)
    clear p18
    have p20 : 11*m - 2 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p19
    have p21 : 12*m - 3 < x := by
      clear hF
      have lower : 11*m - 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (11*m - 1))) (by omega) (by omega)
      exact Z.1.2.2.2.2.1 (by omega)
    clear p20
    have p22 : 12*m - 2 < x := by
      have hne := hF.1.2.2.2.2.2
      clear hF hV; omega
    clear p21
    have p23 : 12*m - 1 < x := by
      have hne := hF.2.2.2.1
      clear hF hV; omega
    clear p22
    have p24 : 14*m - 3 < x := by
      clear hF
      have lower : 12*m ≤ x := by omega
      by_contra bad
      by_cases par : (x - (12*m)) % 2 = 0
      · have Z := hV (((14*m - 4) - x) / 2) (by omega) (by omega)
        exact Z.1.2.2.2.2.2.1 (by omega)
      · have Z := hV (((14*m - 3) - x) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.1 (by omega)
    clear p23
    have p25 : 14*m - 2 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2
      clear hF hV; omega
    clear p24
    have p26 : 14*m - 1 < x := by
      have hne := hF.2.2.2.2.2.1
      clear hF hV; omega
    clear p25
    have p27 : 16*m - 3 < x := by
      clear hF
      have lower : 14*m ≤ x := by omega
      by_contra bad
      by_cases par : (x - (14*m)) % 2 = 0
      · have Z := hV (((16*m - 4) - x) / 2) (by omega) (by omega)
        exact Z.2.2.2.1 (by omega)
      · have Z := hV (((16*m - 3) - x) / 2) (by omega) (by omega)
        exact Z.1.2.2.2.2.2.2.2.2 (by omega)
    clear p26
    have p28 : 16*m - 2 < x := by
      have hne := hF.1.2.2.2.1
      clear hF hV; omega
    clear p27
    have p29 : 18*m - 4 < x := by
      clear hF
      have lower : 16*m - 1 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (16*m - 1)) % 2 = 0
      · have Z := hV (((18*m - 5) - x) / 2) (by omega) (by omega)
        exact Z.1.2.2.1 (by omega)
      · have Z := hV (((18*m - 4) - x) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2 (by omega)
    clear p28
    clear hF hV; omega
  · intro x hl hu hg
    by_contra h
    have hF : x ∉ (even6F m).flatMap links := fun hx => h (.inl hx)
    have hV (t : ℤ) (h₁ : 0 ≤ t) (h₂ : t < m-1) : x ∉ (even6V m t).flatMap links :=
      fun hx => h (.inr ⟨t,h₁,h₂,hx⟩)
    simp only [even6F, even6V, List.flatMap_cons, List.flatMap_nil,
      links, List.zipWith, List.cons_append, List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hF hV
    have p0 : 9*m - 2 < x := by
      have hne := hF.2.2.2.2.2.2.1
      clear hF hV; omega
    have p1 : 11*m - 4 < x := by
      clear hF
      have lower : 9*m - 1 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (9*m - 1)) % 2 = 0
      · have Z := hV ((x - (9*m - 1)) / 2) (by omega) (by omega)
        exact Z.1 (by omega)
      · have Z := hV ((x - (9*m)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p0
    have p2 : 11*m - 3 < x := by
      have hne := hF.1
      clear hF hV; omega
    clear p1
    have p3 : 11*m - 2 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p2
    have p4 : 13*m - 4 < x := by
      clear hF
      have lower : 11*m - 1 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (11*m - 1)) % 2 = 0
      · have Z := hV ((x - (11*m - 1)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.1 (by omega)
      · have Z := hV ((x - (11*m)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p3
    have p5 : 13*m - 3 < x := by
      have hne := hF.2.2.2.2.2.1
      clear hF hV; omega
    clear p4
    have p6 : 13*m - 2 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p5
    have p7 : 15*m - 4 < x := by
      clear hF
      have lower : 13*m - 1 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (13*m - 1)) % 2 = 0
      · have Z := hV ((x - (13*m - 1)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
      · have Z := hV ((x - (13*m)) / 2) (by omega) (by omega)
        exact Z.2.2.2.1 (by omega)
    clear p6
    have p8 : 15*m - 3 < x := by
      have hne := hF.2.1
      clear hF hV; omega
    clear p7
    have p9 : 15*m - 2 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2
      clear hF hV; omega
    clear p8
    have p10 : 16*m - 3 < x := by
      clear hF
      have lower : 15*m - 1 ≤ x := by omega
      by_contra bad
      have Z := hV (((16*m - 3) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.1 (by omega)
    clear p9
    have p11 : 16*m - 2 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p10
    have p12 : 17*m - 3 < x := by
      clear hF
      have lower : 16*m - 1 ≤ x := by omega
      by_contra bad
      have Z := hV (((17*m - 3) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p11
    have p13 : 18*m - 4 < x := by
      clear hF
      have lower : 17*m - 2 ≤ x := by omega
      by_contra bad
      have Z := hV (((18*m - 4) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.1 (by omega)
    clear p12
    have p14 : 18*m - 3 < x := by
      have hne := hF.2.2.2.2.1
      clear hF hV; omega
    clear p13
    have p15 : 18*m - 2 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p14
    have p16 : 19*m - 3 < x := by
      clear hF
      have lower : 18*m - 1 ≤ x := by omega
      by_contra bad
      have Z := hV (((19*m - 3) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2 (by omega)
    clear p15
    have p17 : 20*m - 4 < x := by
      clear hF
      have lower : 19*m - 2 ≤ x := by omega
      by_contra bad
      have Z := hV (((20*m - 4) - x)) (by omega) (by omega)
      exact Z.2.2.1 (by omega)
    clear p16
    have p18 : 20*m - 3 < x := by
      have hne := hF.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p17
    have p19 : 21*m - 4 < x := by
      clear hF
      have lower : 20*m - 2 ≤ x := by omega
      by_contra bad
      have Z := hV (((21*m - 4) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p18
    have p20 : 21*m - 3 < x := by
      have hne := hF.2.2.1
      clear hF hV; omega
    clear p19
    have p21 : 22*m - 4 < x := by
      clear hF
      have lower : 21*m - 2 ≤ x := by omega
      by_contra bad
      have Z := hV (((22*m - 4) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p20
    have p22 : 22*m - 3 < x := by
      have hne := hF.2.2.2.1
      clear hF hV; omega
    clear p21
    have p23 : 23*m - 4 < x := by
      clear hF
      have lower : 22*m - 2 ≤ x := by omega
      by_contra bad
      have Z := hV (((23*m - 4) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.1 (by omega)
    clear p22
    have p24 : 23*m - 3 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p23
    have p25 : 24*m - 4 < x := by
      clear hF
      have lower : 23*m - 2 ≤ x := by omega
      by_contra bad
      have Z := hV (((24*m - 4) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p24
    have p26 : 25*m - 5 < x := by
      clear hF
      have lower : 24*m - 3 ≤ x := by omega
      by_contra bad
      have Z := hV (((25*m - 5) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.1 (by omega)
    clear p25
    have p27 : 25*m - 4 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p26
    have p28 : 26*m - 5 < x := by
      clear hF
      have lower : 25*m - 3 ≤ x := by omega
      by_contra bad
      have Z := hV (((26*m - 5) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p27
    have p29 : 27*m - 6 < x := by
      clear hF
      have lower : 26*m - 4 ≤ x := by omega
      by_contra bad
      have Z := hV (((27*m - 6) - x)) (by omega) (by omega)
      exact Z.2.1 (by omega)
    clear p28
    clear hF hV; omega
def odd6F (m : ℤ) : List (List ℤ) := [
    [m - 1, 10*m + 2, 14*m + 7, 6*m + 1, 14*m + 6, 8*m + 3, 11*m + 3, 2*m, 16*m + 6],
    [m, 14*m + 4, 11*m + 5, 14*m + 5, 10*m + 3, 12*m + 5],
    [3*m, 6*m + 2, 7*m + 2, 4*m, 7*m + 3, 4*m + 1, 11*m + 4, 5*m + 1, 16*m + 7]]
def odd6V (m t : ℤ) : List (List ℤ) := [
    [t, 9*m + 3 + t, 18*m + 5 - 2*t, 2*m + 1 + t, 11*m + 6 + t, 14*m + 2 - 2*t, 4*m + 2 + t, 7*m + 4 + t, 16*m + 4 - 2*t],
    [m + 1 + t, 10*m + 4 + t, 16*m + 5 - 2*t, 5*m + 2 + t, 8*m + 4 + t, 14*m + 3 - 2*t, 3*m + 1 + t, 6*m + 3 + t, 18*m + 4 - 2*t]]
theorem odd6_cover (m : ℤ) (hm : 1 ≤ m) : complete odd6F odd6V m (18*m + 6) := by
  constructor
  · intro x hl hu
    by_contra h
    have hF : x ∉ (odd6F m).flatMap id := fun hx => h (.inl hx)
    have hV (t : ℤ) (h₁ : 0 ≤ t) (h₂ : t < m-1) : x ∉ (odd6V m t).flatMap id :=
      fun hx => h (.inr ⟨t,h₁,h₂,hx⟩)
    simp only [odd6F, odd6V, List.flatMap_cons, List.flatMap_nil,
      List.mem_append, id_eq, List.mem_cons, List.not_mem_nil, or_false, not_or] at hF hV
    have p0 : m - 2 < x := by
      clear hF
      have lower : 0 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (0))) (by omega) (by omega)
      exact Z.1.1 (by omega)
    have p1 : m - 1 < x := by
      have hne := hF.1.1
      clear hF hV; omega
    clear p0
    have p2 : m < x := by
      have hne := hF.2.1.1
      clear hF hV; omega
    clear p1
    have p3 : 2*m - 1 < x := by
      clear hF
      have lower : m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (m + 1))) (by omega) (by omega)
      exact Z.2.1 (by omega)
    clear p2
    have p4 : 2*m < x := by
      have hne := hF.1.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p3
    have p5 : 3*m - 1 < x := by
      clear hF
      have lower : 2*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (2*m + 1))) (by omega) (by omega)
      exact Z.1.2.2.2.1 (by omega)
    clear p4
    have p6 : 3*m < x := by
      have hne := hF.2.2.1
      clear hF hV; omega
    clear p5
    have p7 : 4*m - 1 < x := by
      clear hF
      have lower : 3*m + 1 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (3*m + 1))) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.1 (by omega)
    clear p6
    have p8 : 4*m < x := by
      have hne := hF.2.2.2.2.2.1
      clear hF hV; omega
    clear p7
    have p9 : 4*m + 1 < x := by
      have hne := hF.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p8
    have p10 : 5*m < x := by
      clear hF
      have lower : 4*m + 2 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (4*m + 2))) (by omega) (by omega)
      exact Z.1.2.2.2.2.2.2.1 (by omega)
    clear p9
    have p11 : 5*m + 1 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p10
    have p12 : 6*m < x := by
      clear hF
      have lower : 5*m + 2 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (5*m + 2))) (by omega) (by omega)
      exact Z.2.2.2.2.1 (by omega)
    clear p11
    have p13 : 6*m + 1 < x := by
      have hne := hF.1.2.2.2.1
      clear hF hV; omega
    clear p12
    have p14 : 6*m + 2 < x := by
      have hne := hF.2.2.2.1
      clear hF hV; omega
    clear p13
    have p15 : 7*m + 1 < x := by
      clear hF
      have lower : 6*m + 3 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (6*m + 3))) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.1 (by omega)
    clear p14
    have p16 : 7*m + 2 < x := by
      have hne := hF.2.2.2.2.1
      clear hF hV; omega
    clear p15
    have p17 : 7*m + 3 < x := by
      have hne := hF.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p16
    have p18 : 8*m + 2 < x := by
      clear hF
      have lower : 7*m + 4 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (7*m + 4))) (by omega) (by omega)
      exact Z.1.2.2.2.2.2.2.2.1 (by omega)
    clear p17
    have p19 : 8*m + 3 < x := by
      have hne := hF.1.2.2.2.2.2.1
      clear hF hV; omega
    clear p18
    have p20 : 9*m + 2 < x := by
      clear hF
      have lower : 8*m + 4 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (8*m + 4))) (by omega) (by omega)
      exact Z.2.2.2.2.2.1 (by omega)
    clear p19
    have p21 : 10*m + 1 < x := by
      clear hF
      have lower : 9*m + 3 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (9*m + 3))) (by omega) (by omega)
      exact Z.1.2.1 (by omega)
    clear p20
    have p22 : 10*m + 2 < x := by
      have hne := hF.1.2.1
      clear hF hV; omega
    clear p21
    have p23 : 10*m + 3 < x := by
      have hne := hF.2.1.2.2.2.2.1
      clear hF hV; omega
    clear p22
    have p24 : 11*m + 2 < x := by
      clear hF
      have lower : 10*m + 4 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (10*m + 4))) (by omega) (by omega)
      exact Z.2.2.1 (by omega)
    clear p23
    have p25 : 11*m + 3 < x := by
      have hne := hF.1.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p24
    have p26 : 11*m + 4 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p25
    have p27 : 11*m + 5 < x := by
      have hne := hF.2.1.2.2.1
      clear hF hV; omega
    clear p26
    have p28 : 12*m + 4 < x := by
      clear hF
      have lower : 11*m + 6 ≤ x := by omega
      by_contra bad
      have Z := hV ((x - (11*m + 6))) (by omega) (by omega)
      exact Z.1.2.2.2.2.1 (by omega)
    clear p27
    have p29 : 12*m + 5 < x := by
      have hne := hF.2.1.2.2.2.2.2
      clear hF hV; omega
    clear p28
    have p30 : 14*m + 3 < x := by
      clear hF
      have lower : 12*m + 6 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (12*m + 6)) % 2 = 0
      · have Z := hV (((14*m + 2) - x) / 2) (by omega) (by omega)
        exact Z.1.2.2.2.2.2.1 (by omega)
      · have Z := hV (((14*m + 3) - x) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.1 (by omega)
    clear p29
    have p31 : 14*m + 4 < x := by
      have hne := hF.2.1.2.1
      clear hF hV; omega
    clear p30
    have p32 : 14*m + 5 < x := by
      have hne := hF.2.1.2.2.2.1
      clear hF hV; omega
    clear p31
    have p33 : 14*m + 6 < x := by
      have hne := hF.1.2.2.2.2.1
      clear hF hV; omega
    clear p32
    have p34 : 14*m + 7 < x := by
      have hne := hF.1.2.2.1
      clear hF hV; omega
    clear p33
    have p35 : 16*m + 5 < x := by
      clear hF
      have lower : 14*m + 8 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (14*m + 8)) % 2 = 0
      · have Z := hV (((16*m + 4) - x) / 2) (by omega) (by omega)
        exact Z.1.2.2.2.2.2.2.2.2 (by omega)
      · have Z := hV (((16*m + 5) - x) / 2) (by omega) (by omega)
        exact Z.2.2.2.1 (by omega)
    clear p34
    have p36 : 16*m + 6 < x := by
      have hne := hF.1.2.2.2.2.2.2.2.2
      clear hF hV; omega
    clear p35
    have p37 : 16*m + 7 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2
      clear hF hV; omega
    clear p36
    have p38 : 18*m + 5 < x := by
      clear hF
      have lower : 16*m + 8 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (16*m + 8)) % 2 = 0
      · have Z := hV (((18*m + 4) - x) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2 (by omega)
      · have Z := hV (((18*m + 5) - x) / 2) (by omega) (by omega)
        exact Z.1.2.2.1 (by omega)
    clear p37
    clear hF hV; omega
  · intro x hl hu hg
    by_contra h
    have hF : x ∉ (odd6F m).flatMap links := fun hx => h (.inl hx)
    have hV (t : ℤ) (h₁ : 0 ≤ t) (h₂ : t < m-1) : x ∉ (odd6V m t).flatMap links :=
      fun hx => h (.inr ⟨t,h₁,h₂,hx⟩)
    simp only [odd6F, odd6V, List.flatMap_cons, List.flatMap_nil,
      links, List.zipWith, List.cons_append, List.nil_append, List.mem_cons, List.not_mem_nil, or_false, not_or] at hF hV
    have p0 : 9*m + 2 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    have p1 : 11*m < x := by
      clear hF
      have lower : 9*m + 3 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (9*m + 3)) % 2 = 0
      · have Z := hV ((x - (9*m + 3)) / 2) (by omega) (by omega)
        exact Z.1 (by omega)
      · have Z := hV ((x - (9*m + 4)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p0
    have p2 : 11*m + 1 < x := by
      have hne := hF.1
      clear hF hV; omega
    clear p1
    have p3 : 11*m + 2 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p2
    have p4 : 11*m + 3 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p3
    have p5 : 11*m + 4 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p4
    have p6 : 13*m + 2 < x := by
      clear hF
      have lower : 11*m + 5 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (11*m + 5)) % 2 = 0
      · have Z := hV ((x - (11*m + 5)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2.1 (by omega)
      · have Z := hV ((x - (11*m + 6)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.1 (by omega)
    clear p5
    have p7 : 13*m + 3 < x := by
      have hne := hF.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p6
    have p8 : 13*m + 4 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p7
    have p9 : 13*m + 5 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p8
    have p10 : 15*m + 3 < x := by
      clear hF
      have lower : 13*m + 6 ≤ x := by omega
      by_contra bad
      by_cases par : (x - (13*m + 6)) % 2 = 0
      · have Z := hV ((x - (13*m + 6)) / 2) (by omega) (by omega)
        exact Z.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
      · have Z := hV ((x - (13*m + 7)) / 2) (by omega) (by omega)
        exact Z.2.2.2.1 (by omega)
    clear p9
    have p11 : 15*m + 4 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p10
    have p12 : 15*m + 5 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p11
    have p13 : 16*m + 4 < x := by
      clear hF
      have lower : 15*m + 6 ≤ x := by omega
      by_contra bad
      have Z := hV (((16*m + 4) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.1 (by omega)
    clear p12
    have p14 : 16*m + 5 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p13
    have p15 : 17*m + 4 < x := by
      clear hF
      have lower : 16*m + 6 ≤ x := by omega
      by_contra bad
      have Z := hV (((17*m + 4) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p14
    have p16 : 17*m + 5 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p15
    have p17 : 18*m + 4 < x := by
      clear hF
      have lower : 17*m + 6 ≤ x := by omega
      by_contra bad
      have Z := hV (((18*m + 4) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.1 (by omega)
    clear p16
    have p18 : 18*m + 6 < x := by
      have hne := hF.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p17
    have p19 : 19*m + 5 < x := by
      clear hF
      have lower : 18*m + 7 ≤ x := by omega
      by_contra bad
      have Z := hV (((19*m + 5) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2 (by omega)
    clear p18
    have p20 : 19*m + 6 < x := by
      have hne := hF.2.2.2.2.2.1
      clear hF hV; omega
    clear p19
    have p21 : 19*m + 7 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2
      clear hF hV; omega
    clear p20
    have p22 : 20*m + 6 < x := by
      clear hF
      have lower : 19*m + 8 ≤ x := by omega
      by_contra bad
      have Z := hV (((20*m + 6) - x)) (by omega) (by omega)
      exact Z.2.2.1 (by omega)
    clear p21
    have p23 : 20*m + 7 < x := by
      have hne := hF.2.2.2.1
      clear hF hV; omega
    clear p22
    have p24 : 20*m + 8 < x := by
      have hne := hF.2.2.1
      clear hF hV; omega
    clear p23
    have p25 : 21*m + 7 < x := by
      clear hF
      have lower : 20*m + 9 ≤ x := by omega
      by_contra bad
      have Z := hV (((21*m + 7) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p24
    have p26 : 21*m + 8 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p25
    have p27 : 22*m + 7 < x := by
      clear hF
      have lower : 21*m + 9 ≤ x := by omega
      by_contra bad
      have Z := hV (((22*m + 7) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p26
    have p28 : 22*m + 8 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p27
    have p29 : 22*m + 9 < x := by
      have hne := hF.2.2.2.2.1
      clear hF hV; omega
    clear p28
    have p30 : 23*m + 8 < x := by
      clear hF
      have lower : 22*m + 10 ≤ x := by omega
      by_contra bad
      have Z := hV (((23*m + 8) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.1 (by omega)
    clear p29
    have p31 : 24*m + 7 < x := by
      clear hF
      have lower : 23*m + 9 ≤ x := by omega
      by_contra bad
      have Z := hV (((24*m + 7) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p30
    have p32 : 24*m + 8 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p31
    have p33 : 24*m + 9 < x := by
      have hne := hF.2.1
      clear hF hV; omega
    clear p32
    have p34 : 25*m + 8 < x := by
      clear hF
      have lower : 24*m + 10 ≤ x := by omega
      by_contra bad
      have Z := hV (((25*m + 8) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.1 (by omega)
    clear p33
    have p35 : 25*m + 9 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p34
    have p36 : 25*m + 10 < x := by
      have hne := hF.2.2.2.2.2.2.2.2.2.2.2.1
      clear hF hV; omega
    clear p35
    have p37 : 26*m + 9 < x := by
      clear hF
      have lower : 25*m + 11 ≤ x := by omega
      by_contra bad
      have Z := hV (((26*m + 9) - x)) (by omega) (by omega)
      exact Z.2.2.2.2.2.2.2.2.2.2.1 (by omega)
    clear p36
    have p38 : 27*m + 8 < x := by
      clear hF
      have lower : 26*m + 10 ≤ x := by omega
      by_contra bad
      have Z := hV (((27*m + 8) - x)) (by omega) (by omega)
      exact Z.2.1 (by omega)
    clear p37
    clear hF hV; omega

theorem joint (m : ℤ) (hm : 1 ≤ m) :
    complete even9F even9V m (18*m) ∧ complete odd9F odd9V m (18*m-9) ∧
    complete even6F even6V m (18*m-3) ∧ complete odd6F odd6V m (18*m+6) :=
  ⟨even9_cover m hm, odd9_cover m hm, even6_cover m hm, odd6_cover m hm⟩

end NumberCube.Cycles
/- Module SixTail -/

namespace NumberCube.Six
open Finset

def decode (t : ℕ) : Free.Array3 ℤ 6 :=
  fun x y z => (Sparse.field 8 t (36*x.val+6*y.val+z.val) : ℤ)

def pick (p : ℕ) (k : Fin 108) : Line 6 :=
  let q := Sparse.field 7 p k.val
  (Sparse.wrap 3 (q/36), Sparse.wrap 6 (q/6), Sparse.wrap 6 q)

def Realized (a : ℤ) (s : ℕ) : Prop :=
  ∃ C : Free.Array3 ℤ 6, Free.Distinct C ∧
    univ.image (Free.line C) = Icc a (a+107) ∧ Free.support C = s ∧
    ∀ i j k, 0 ≤ C i j k

lemma verified (a : ℤ) (s t p : ℕ)
    (h : (∀ k : Fin 108, Free.line (decode t) (pick p k) = a + k.val) ∧
         Free.support (decode t) = s ∧ (∀ i j k, 0 ≤ decode t i j k)) :
    Realized a s := by
  have hc : (Icc a (a+107)).card = (univ : Finset (Line 6)).card := by
    rw [Int.card_Icc,card_univ]
    simp only [Line,Fintype.card_prod,Fintype.card_fin]
    omega
  have hr : univ.image (Free.line (decode t)) = Icc a (a+107) := by
    symm
    refine eq_of_subset_of_card_le ?_ (card_image_le.trans_eq hc.symm)
    intro x hx
    rw [mem_Icc] at hx
    let k : Fin 108 := ⟨(x-a).toNat, by omega⟩
    exact mem_image.mpr ⟨pick p k,mem_univ _,(h.1 k).trans (by dsimp [k]; omega)⟩
  refine ⟨decode t,?_,hr,h.2⟩
  apply Set.injOn_univ.mp
  rw [← coe_univ, ← card_image_iff, hr]
  exact hc

lemma attain {a : ℤ} {s : ℕ} (h : Realized a s) : s ∈ fixedSupport 6 a := by
  obtain ⟨C,hi,hr,hs,_⟩ := h
  exact ⟨C,hi,by rw [hr]; congr 1; norm_num; ring,hs⟩

set_option maxHeartbeats 30000000 in
theorem band58 (a : ℤ) (hl : 69 ≤ a) (hu : a ≤ 81) : Realized a 58 := by
  interval_cases a
  · exact verified 69 58
      0x8c00000063000000a50000000200005500000000000002000066004a0048000072000000000000000000004b010000008900000000a80000007d0001000000004e00005602000000007a000000ab010000505300000000000002ae00750000000001000045000000000001780000005400000049004c000000005700000000000000600000000100000069000000900b0000000000006c00000000000046004d000000510000008400006f00000002000080000001005a000100000000000047004f02005d000000000200008600000000520000
      0xb8dc6b8bc6873ec5a4bc7c17483c691a8582d4c12672aa592300f3215ab219fd64f1bd92943889e8144d442b0c0bed8f5964eed8b47072ce0abd599a406a31ce1a14537a84b3ab2938f5330e916b58068385640c7491faeaf9023088528da
      (by decide +kernel)
  · exact verified 70 58
      0xac00000064000000af0000000200005600000000000002000067004b0049000073000000000000000000004c01000000a90000000078000000820001000000004f00005702000000007f0000007a01000051540000000000001592007c000000000100004600000000000176000000550000004a004d00000000580000000000000061000000010000006a00000090180000000000006d00000000000047004e000000520000008500007000000002000087000001005b000100000000000048005002005e000000000200008a00000000530000
      0xd25e3c33fac9e37b4ee60ba41e348d42c165809339552c9180799b8d42b5c201d2528751351089e2b0c0bed8f3bb62ef1a7d8acb247072ce0abd599a406a31ce1a14537a84b3ab2938f5330e916b58068385640c7491faeaf9023088528da
      (by decide +kernel)
  · exact verified 71 58
      0xad00000065000000b00000000200005700000000000002000068004c004a000074000000000000000000004d01000000aa00000000880000007f0001000000005000005802000000007a0000008d0100005255000000000000048f007700000000010000470000000000017d000000560000004b004e00000000590000000000000062000000010000006b00000094150000000000006e00000000000048004f000000530000008a00007100000002000082000001005c000100000000000049005102005f000000000200008500000000540000
      0xd25e3c33fac9e37b4f05d20f1a46a160b2c0499caa9648c03cc856dc40e1b8dbc687089efb1494a1d44d442b0c0b2cafb63ceed8b47072ce0abd599a406a31ce1a14537a84b3ab2938f5330e916b58068385640c7491faeaf9023088528da
      (by decide +kernel)
  · exact verified 72 58
      0x8f00000066000000920000000200005800000000000002000069004d004b000075000000000000000000004e010000008c00000000ab000000800001000000005100005902000000007b000000ae010000535600000000000002b1007800000000010000480000000000017e000000570000004c004f000000005a0000000000000063000000010000006c000000960b0000000000006f000000000000490050000000540000008a00007200000002000083000001005d00010000000000004a0052020060000000000200008600000000550000
      0xb8dc6b8bc6873ec582e9078d2350b05a9824ce554b24601e642b56692f1e19fd64f1bd113d0494a1d44d442b0c0b2cafb63ceed8b47072ce0abd599a406a31ce1a14537a84b3ab2938f5330e916b58068385640c7491faeaf9023088528da
      (by decide +kernel)
  · exact verified 73 58
      0xaf00000067000000b2000000020000590000000000000200006a004e004c000076000000000000000000004f0100000090000000007e000000850001000000005200005a0200000000820000008001000054570000000000001598007900000000010000490000000000017c000000580000004d0050000000005b0000000000000064000000010000006d0000009618000000000000700000000000004a0051000000550000008b00007300000002000088000001005e00010000000000004b0053020061000000000200008d00000000560000
      0xd25e3c33fae9dcc17483c691a8582cb012672aa592300f3371a856b840389e37b25287113d44d442b0c0bed8f5e34fb15964eed8b47072ce0abd599a406a31ce1a14537a84b3ab2938f5330e916b58068385640c7491faeaf9023088528da
      (by decide +kernel)
  · exact verified 74 58
      0xb000000068000000b30000000200005a0000000000000200006b004f004d0000770000000000000000000050010000008b000000008e000000800001000000005300005b02000000007d0000009301000055580000000000000495007a000000000100004a00000000000183000000590000004e0051000000005c0000000000000065000000010000006e0000009a15000000000000710000000000004b0052000000560000009000007400000002000085000001005f00010000000000004c0054020062000000000200008800000000570000
      0xd25e3c33fae9e0ba41e348d42c165809339552c91807990adb881c371b78d0e113df62278dec94a1d44d456590ac302fb63ceed8b47072ce0abd599a406a31ce1a14537a84b3ab2938f5330e916b58068385640c7491faeaf9023088528da
      (by decide +kernel)
  · exact verified 75 58
      0x9200000069000000950000000200005b0000000000000200006c0050004e0000780000000000000000000051010000008c0000000098000000810001000000005400005c02000000007e000000b1010000565900000000000002b4007b000000000100004b000000000001840000005a0000004f0052000000005d0000000000000066000000010000006f0000009c0b000000000000720000000000004c0053000000570000009000007500000002000086000001006000010000000000004d0055020063000000000200008900000000580000
      0xb8dc6b8bc6b05d20f1a46a160b530499caa9648c03cc856ac1cfb1692f1e19fd6227a0278dec94a1d44d456590ac302fb63ceed8b47072ce0abd599a406a31ce1a14537a84b3ab2938f5330e916b58068385640c7491faeaf9023088528da
      (by decide +kernel)
  · exact verified 76 58
      0x960000006a000000b50000000200005c0000000000000200006d0051004f000079000000000000000000005201000000930000000084000000880001000000005500005d02000000007f00000086010000575a000000000000159e007c000000000100004c000000000001820000005b000000500053000000005e000000000000006700000001000000700000009c18000000000000730000000000004d005400000058000000910000760000000200008b000001006100010000000000004e0056020064000000000200008e00000000590000
      0xd25e3d3b982e9078d2350b0596024ce554b24601e66e350ad70807433fac9e37a227c94a1d44d442b0c0bc69f62b2cafb63ceed8b47072ce0abd599a406a31ce1a14537a84b3ab2938f5330e916b58068385640c7491faeaf9023088528da
      (by decide +kernel)
  · exact verified 77 58
      0x910000006b000000b60000000200005d0000000000000200006e0052005000007a0000000000000000000053010000008e0000000094000000830001000000005600005e02000000008000000099010000585b000000000000049b007d000000000100004d000000000001890000005c000000510054000000005f00000000000000680000000100000071000000a015000000000000740000000000004e0055000000590000009600007700000002000086000001006200010000000000004f0057020065000000000200008b000000005a0000
      0xd25e3d3c17483c691a8582cb012672aa592300f3215b710386e36f1a1c227bec50cfeb278dec94a1ecb2513510ac302fb63ceed8b47072ce0abd599a406a31ce1a14537a84b3ab2938f5330e916b58068385640c7491faeaf9023088528da
      (by decide +kernel)
  · exact verified 78 58
      0x920000006c000000980000000200005e0000000000000200006f0053005100007b0000000000000000000054010000008f000000009b000000840001000000005700005f0200000000810000009e010000595c00000000000002b7007e000000000100004e0000000000018a0000005d000000520055000000006000000000000000690000000100000072000000a20b000000000000750000000000004f00560000005a000000960000780000000200008700000100630001000000000000500058020066000000000200008c000000005b0000
      0xb8dc6e0ba41e348d42c16a609339552c91807990ad58e2f1a1cfb1692f1c44f410cfeb278dec94a1ecb2513510ac302fb63ceed8b47072ce0abd599a406a31ce1a14537a84b3ab2938f5330e916b58068385640c7491faeaf9023088528da
      (by decide +kernel)
  · exact verified 79 58
      0x990000006d0000009c0000000200005f000000000000020000700054005200007c00000000000000000000550100000094000000008a00000085000100000000580000600200000000820000008c0100005a5d00000000000015a4007f000000000100004f000000000001880000005e0000005300560000000061000000000000006a0000000100000073000000a218000000000000760000000000005000570000005b000000970000790000000200008e000001006400010000000000005100590200670000000002000091000000005c0000
      0xa77305d20f1a46a160b2c0499caa9648c03ccdc6a15ae100ed25e3c33fac44f278dec94a1d44d4578d3ec56590ac302fb63ceed8b47072ce0abd599a406a31ce1a14537a84b3ab2938f5330e916b58068385640c7491faeaf9023088528da
      (by decide +kernel)
  · exact verified 80 58
      0x940000006e0000009700000002000060000000000000020000710055005300007d00000000000000000000560100000091000000009a00000086000100000000590000610200000000830000009f0100005b5e00000000000004a1008000000000010000500000000000018f0000005f0000005400570000000062000000000000006b0000000100000074000000a615000000000000770000000000005100580000005c0000009c00007a000000020000890000010065000100000000000052005a020068000000000200008c000000005d0000
      0xa782e9078d2350b0596024ce554b24601e642b6e2070dc6de343844f7d8b4978f0cfeb278ded96525287513510ac302fb63ceed8b47072ce0abd599a406a31ce1a14537a84b3ab2938f5330e916b58068385640c7491faeaf9023088528da
      (by decide +kernel)
  · exact verified 81 58
      0x950000006f0000009800000002000061000000000000020000720056005400007e00000000000000000000570100000092000000009e000000870001000000005a000062020000000084000000a10100005c5f00000000000002a40081000000000100005100000000000190000000600000005500580000000063000000000000006c0000000100000075000000a80b000000000000780000000000005200590000005d0000009c00007b0000000200008a0000010066000100000000000053005b020069000000000200008d000000005e0000
      0xc17483c691a8582d4c12672aa592300f3215ab2e371ae2f1a1cfb1089e834978f0cfeb278ded96525287513510ac302fb63ceed8b47072ce0abd599a406a31ce1a14537a84b3ab2938f5330e916b58068385640c7491faeaf9023088528da
      (by decide +kernel)
set_option maxHeartbeats 30000000 in
theorem band59 (a : ℤ) (hl : 82 ≤ a) (hu : a ≤ 95) : Realized a 59 := by
  interval_cases a
  · exact verified 82 59
      0x910000000000007c0200000000007900009a000100ba020000000000b700010000000000006a0200880100000000005b00000070000000000000000000006702000073000000000000006402000085000082000001000000000b00b20000b4000000010000a600000097000002000000028e000000000000940000018b0000000000000000520000000000565a009c000001007f000000000000000200610000000054005901005e0000000000000000550002a2000000000000000076009f000000010000005800000000005357006d0001000000
      0xb99c5c78d9820ab6e86b7735002aa0393490ec41da1f353a1512cb22a6bb445b2d51b2295d044d760db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)
  · exact verified 83 59
      0x920000000000007d0200000000007a0000b6000100b3020000000000a700010000000000006b0200890100000000005c00000071000000000000000000006802000074000000000000006502000086000083000001000000000200bc0000a4000000010000b900000098000002000000028f000000000000950000018c0000000000000000530000000000575b009b0000010080000000000000000200620000000055005a01005f0000000000000000560002a1000000000000000077009e000000010000005900000000005458006e0001000000
      0xb835bb907687e88b9c5c7a8015501c9a487631b304156dd4d4e8544b2c8a9aeb2d51b2295d044d760db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)
  · exact verified 84 59
      0x950000000000007e0200000000007b000093000100a7040000000000a000010000000000006c02008a0100000000005d00000072000000000000000000006902000075000000000000006602000087000084000001000000001000a900009e000000010000a50000009b0000020000000290000000000000980000018d0000000000000000540000000000585c00b60000010081000000000000000200630000000056005b0100600000000000000000570002bd00000000000000007800ba000000010000005a00000000005559006f0001000000
      0x9a9d0a8965ae22a6b9cd400aa80e4d243b1ce35b8b8e0ed461e2b304b6eacb546c8a5741135e88b60db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)
  · exact verified 85 59
      0x960000000000007f0200000000007c000094000100be020000000000bb00010000000000006d02008b0100000000005e00000073000000000000000000006a02000076000000000000006702000088000085000001000000000b00ac0000b8000000010000a00000009c0000020000000291000000000000990000018e0000000000000000550000000000595d00a20000010082000000000000000200640000000057005c0100610000000000000000580002a800000000000000007900a5000000010000005b0000000000565a00700001000000
      0xce2e3c6cc1055b7572a005540726921d88d6ee66a742a2596454d703b43ecb546c8a5741135e88b60db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)
  · exact verified 86 59
      0x95000000000000800200000000007d0000b9000100ad020000000000aa00010000000000006e02008c0100000000005f00000074000000000000000000006b02000077000000000000006802000089000086000001000000000200bf0000a7000000010000bc0000009b0000020000000292000000000000980000018f00000000000000005600000000005a5e009e0000010083000000000000000200650000000058005d0100620000000000000000590002a400000000000000007a00a1000000010000005c0000000000575b00710001000000
      0xb835bb907687e88b5002aa0393490ec738b8f1b304156dd4d4e8544b2c8a9aeb2d51b2295d044d760db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)
  · exact verified 87 59
      0x96000000000000810200000000007e000099000100ad040000000000a600010000000000006f02008d0100000000006000000075000000000000000000006c0200007800000000000000690200008a000087000001000000001000af0000a4000000010000ab0000009e00000200000002930000000000009b0000019000000000000000005700000000005b5f00a10000010084000000000000000200660000000059005e01006300000000000000005a0002c000000000000000007b00bc000000010000005d0000000000585c00720001000000
      0x9a9d0dc512cb39a8015501c9a487639c6b7171c1da8c3c566096dd22a6bacb546c8a57d115044d760db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)
  · exact verified 88 59
      0x97000000000000820200000000007f00009a000100c1020000000000be00010000000000007002008e0100000000006100000076000000000000000000006d02000079000000000000006a0200008b000088000001000000000b00b20000ae000000010000a60000009f00000200000002940000000000009c0000019100000000000000005800000000005c6000a2000001008500000000000000020067000000005a005f01006400000000000000005b0002ab00000000000000007c00a8000000010000005e0000000000595d00730001000000
      0xce2e3c6cc12e5400aa80e4d243b11addc8ab6ea6a742a259607687a2a6bacb546c8a57d115044d760db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)
  · exact verified 89 59
      0x9800000000000083020000000000800000b3000100b0020000000000ad00010000000000007102008f0100000000006200000077000000000000000000006e0200007a000000000000006b0200008c000089000001000000000200c20000aa000000010000bf0000009e00000200000002950000000000009b0000019200000000000000005900000000005d6100a1000001008600000000000000020068000000005b006001006500000000000000005c0002a700000000000000007d00a4000000010000005f00000000005a5e00740001000000
      0xb835bb9076aa005540726921d88fd11738b8f1b304156dd4d4e8544b2c8a9aeb2d51b2295d044d760db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)
  · exact verified 90 59
      0x99000000000000840200000000008100009f000100b3040000000000ac0001000000000000720200900100000000006300000078000000000000000000006f0200007b000000000000006c0200008d00008a000001000000001000b50000aa000000010000b1000000a100000200000002960000000000009c0000019300000000000000005a00000000005e6200a4000001008700000000000000020069000000005c006101006600000000000000005d0002c200000000000000007e00a7000000010000006000000000005b5f00750001000000
      0xb9353a1735002aa0393490ec738d6e2e383b51878acc12dba512cb22a6bacb547a22b2295d044d760db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)
  · exact verified 91 59
      0x9a00000000000085020000000000820000a0000100c4020000000000b4000100000000000073020091010000000000640000007900000000000000000000700200007c000000000000006d0200008e00008b000001000000000b00b80000b1000000010000ac000000a200000200000002970000000000009d0000019400000000000000005b00000000005f6300a500000100880000000000000002006a000000005d006201006700000000000000005e0002ae00000000000000007f00a8000000010000006100000000005c6000760001000000
      0xce2e3dca8015501c9a4876235bb98d9820ab6ea6a7420ed0f512cb22a6bacb547a22b2295d044d760db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)
  · exact verified 92 59
      0x9b00000000000086020000000000830000b6000100b3020000000000b0000100000000000074020092010000000000650000007a00000000000000000000710200007d000000000000006e0200008f00008c000001000000000200c50000ad000000010000b9000000a100000200000002980000000000009e0000019500000000000000005c0000000000606400a400000100890000000000000002006b000000005e006301006800000000000000005f0002aa00000000000000008000a7000000010000006200000000005d6100770001000000
      0xb835bd400aa80e4d243b1720ed0fd11738b8f1b304156dd4d4e8544b2c8a9aeb2d51b2295d044d760db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)
  · exact verified 93 59
      0x9c00000000000087020000000000840000a8000100bc0b0000000000ae000100000000000075020093010000000000660000007b00000000000000000000720200007e000000000000006f0200009000008d000001000000000e00ba0000ac000000010000aa000000a200000200000002990000000000009f0000019600000000000000005d0000000000616500a5000001008a0000000000000002006c000000005f00640100690000000000000000600002b300000000000000008100b0000000010000006300000000005e6200780001000000
      0xb99ea005540726921d88b8e35bc672287cd4e8544b2d9825b740ed688a8a9aeb2d51b2295d044d760db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)
  · exact verified 94 59
      0x9d00000000000088020000000000850000a6000100ba020000000000b7000100000000000076020094010000000000670000007c00000000000000000000730200007f00000000000000700200009100008e000001000000000b00be0000b4000000010000b2000000a3000002000000029a000000000000a00000019700000000000000005e0000000000626600a8000001008b0000000000000002006d0000000060006501006a0000000000000000610002ae00000000000000008200ab000000010000006400000000005f6300790001000000
      0xb95002aa0393490ec46b7739c5c78d9820ab6e81da1f353a1512cb22a6bb445b2d51b2295d044d760db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)
  · exact verified 95 59
      0x9e00000000000089020000000000860000b9000100b6020000000000b3000100000000000077020095010000000000680000007d00000000000000000000740200008000000000000000710200009200008f000001000000000200bf0000b0000000010000bc000000a4000002000000029b000000000000a10000019800000000000000005f0000000000636700a7000001008c0000000000000002006e0000000061006601006b0000000000000000620002ad00000000000000008300aa000000010000006500000000006064007a0001000000
      0xa8015501c9a48763706b7720ed0fd11738b8f1b304156dd4d4e8544b2c8a9aeb2d51b2295d044d760db3695881cc902f3834eee973abe96a8666112d26124cc009f4123882c85394fbd781b09e6d7e8ab26b67892aff1b019292819cb0455
      (by decide +kernel)

end NumberCube.Six

namespace NumberCube

/-- Every starting interval with first sum at least 69, and every
    reflection of one of these intervals. -/
theorem six_tail (a : ℤ) (h : 69 ≤ endStart 6 a) :
    IsLeast (fixedSupport 6 a)
      (if endStart 6 a ≤ 81 then 58 else if endStart 6 a ≤ 95 then 59 else 60) := by
  by_cases far : 96 ≤ endStart 6 a
  · rw [if_neg (by omega), if_neg (by omega)]
    exact tail_minimum 6 (by decide) a (by norm_num; omega)
  have hlow (s : ℕ) (hs : s ∈ fixedSupport 6 a) :
      60 ≤ s + ((2*(108-endStart 6 a)+1)/27).toNat := by
    have hh := staircase_lower (by decide : 3 ≤ 6) (by omega) hs
    norm_num [allowance] at hh
    exact hh
  split
  · next h1 =>
    refine ⟨?_,fun s hs => ?_⟩
    · rw [folded 6 a]
      exact Six.attain (Six.band58 _ h h1)
    have := hlow s hs
    omega
  · next h1 =>
    rw [if_pos (by omega)]
    refine ⟨?_,fun s hs => ?_⟩
    · rw [folded 6 a]
      exact Six.attain (Six.band59 _ (by omega) (by omega))
    have := hlow s hs
    omega

end NumberCube
#check NumberCube.staircase_lower
#print axioms NumberCube.staircase_lower
#check NumberCube.staircase_exact
#print axioms NumberCube.staircase_exact
#check NumberCube.Cycles.joint
#print axioms NumberCube.Cycles.joint
#check NumberCube.six_tail
#print axioms NumberCube.six_tail
