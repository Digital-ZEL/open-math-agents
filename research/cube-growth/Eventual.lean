import GrowthDensity
import Growth65
import SmallStart

namespace NumberCube.Half.Growth

private lemma window (m : ℕ) (t : ℤ) (ht : 7 ≤ t)
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m) (L : ℕ) (defL : L = 64*(m+4)+16*m)
    (p : ℕ) (hp : Factor p) (q : ℕ)
    (lo : L*p ≤ 64*q+16*m+64) (hi : 64*q+16*m < (L+1)*p+50) :
    4 ≤ q ∧ Covers q t := by
  induction hp generalizing q with
  | one =>
    simp only [Nat.mul_one] at lo hi
    exact ⟨by omega,labelings15 q t (by omega) (by omega) (by omega)⟩
  | @five p f ih =>
    rw [show L*(5*p) = 5*(L*p) by ring] at lo
    rw [show (L+1)*(5*p) = 5*((L+1)*p) by ring] at hi
    have bound := Nat.mul_le_mul_left L f.pos
    rw [Nat.mul_one] at bound
    let b := (q-m)/5
    obtain ⟨hb,base⟩ := ih b (by unfold b; omega) (by unfold b; omega)
    have next := five base hb l u ((q-m)%5) (by omega)
    rw [show 5*b+m+(q-m)%5 = q by unfold b; omega] at next
    exact ⟨by omega,next⟩
  | @big p f ih =>
    rw [show L*(65*p) = 65*(L*p) by ring] at lo
    rw [show (L+1)*(65*p) = 65*((L+1)*p) by ring] at hi
    have bound := Nat.mul_le_mul_left L f.pos
    rw [Nat.mul_one] at bound
    let x := q+40-(5*t.toNat+m)
    have hx : 5*t.toNat+m ≤ q+40 := by omega
    have lx : L*p ≤ 64*(x/65)+16*m+64 := by unfold x; omega
    have ux : 64*(x/65)+16*m < (L+1)*p+50 := by unfold x; omega
    obtain ⟨hb,base⟩ := ih (x/65) lx ux
    have next := sixtyFive base hb (by omega) l u (x%65) (by omega)
    rw [show 65*(x/65)+5*t.toNat+m+x%65-40 = q by unfold x; omega] at next
    exact ⟨by omega,next⟩

theorem eventualCover (t : ℤ) (ht : 7 ≤ t) :
    ∃ N : ℕ, ∀ q : ℕ, N ≤ q → Covers q t := by
  let m := (t.toNat+2)/3
  let L := 64*(m+4)+16*m
  obtain ⟨N,hN⟩ := dense L (by unfold L; omega)
  refine ⟨N,?_⟩
  intro q hq
  obtain ⟨p,hp,lo,hi⟩ := hN (64*q+16*m) (by omega)
  exact (window m t ht (by unfold m; omega) (by unfold m; omega) L rfl p hp q (by omega) (by omega)).2

/-- Every fixed positive start eventually attains the incidence bound on all even sides. -/
theorem eventual (t : ℤ) (ht : 0 < t) :
    ∃ K : ℕ, ∀ k : ℕ, K ≤ k → ∀ a : ℤ, endStart (k*2) a = t →
      IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  by_cases small : t ≤ 6
  · refine ⟨3,?_⟩
    intro k hk a h
    have b := Nat.mul_le_mul hk hk
    exact scaled_SmallStart k (k*k) 0 a t (by omega) (by simp) ht small (by simpa using h)
  obtain ⟨N,hN⟩ := eventualCover t (by omega)
  refine ⟨N+1,?_⟩
  intro k hk a h
  rw [folded,h]
  apply assemble
  exact hN (k*k) (le_trans (by omega : N ≤ k) (Nat.le_mul_of_pos_left _ (by omega)))

end NumberCube.Half.Growth

namespace NumberCube.Half.Growth

theorem positiveStart (a : ℤ) (ha : 0 < a) :
    ∃ K : ℕ, ∀ k : ℕ, K ≤ k → IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  obtain ⟨K,hK⟩ := eventual a ha
  refine ⟨K,fun k hk => hK k hk a ?_⟩
  unfold endStart
  apply max_eq_left
  have nonneg := sq_nonneg (((k*2:ℕ):ℤ))
  omega

end NumberCube.Half.Growth
