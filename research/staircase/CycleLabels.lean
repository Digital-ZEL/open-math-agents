import Mathlib.Data.Int.Basic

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
