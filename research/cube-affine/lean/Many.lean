import CommonBands
import MidBands
import Boundary22

namespace NumberCube.Half

private def Good (k : ℕ) (t : ℤ) : Prop :=
  1-6*((k*k:ℕ):ℤ) ≤ t ∧ ∀ a : ℤ, endStart (k*2) a = t →
    IsLeast (fixedSupport (k*2) a) (6*k^2)

private def Chain (k n : ℕ) (limit : ℤ) : Prop :=
  ∃ g : ℕ → ℤ, (∀ i, i < n → Good k (g i) ∧ g i < limit) ∧
    ∀ i j, i < j → j < n → g i < g j

private theorem extendChain {k n : ℕ} {limit : ℤ} (h : Chain k n limit)
    (lo : ℤ) (len : ℕ) (gap : limit ≤ lo)
    (ok : ∀ t : ℤ, lo ≤ t → t < lo + len → Good k t) :
    Chain k (n+len) (lo+len) := by
  obtain ⟨g,hg,mono⟩ := h
  refine ⟨fun i => if i < n then g i else lo + (i:ℤ) - n, ?_, ?_⟩
  · intro i hi
    dsimp only
    split
    · rename_i hin
      obtain ⟨a,b⟩ := hg i hin
      exact ⟨a,by omega⟩
    · exact ⟨ok _ (by omega) (by omega),by omega⟩
  · intro i j hij hj
    dsimp only
    by_cases hn : j < n
    · rw [if_pos (show i < n by omega),if_pos hn]
      exact mono i j hij hn
    rw [if_neg hn]
    split
    · rename_i hin
      have := (hg i hin).2
      omega
    · omega

set_option maxHeartbeats 5000000

private theorem longChain (k : ℕ) (hk : 7 ≤ k) :
    Chain k 189 (3*((k*k:ℕ):ℤ)+1) := by
  let q : ℤ := ↑(k*k)
  have hq : 49 ≤ q := by unfold q; exact_mod_cast (show 49 ≤ k*k from Nat.mul_le_mul hk hk)
  have hp : ((↑((k*k)%2)):ℤ) = q%2 := by unfold q; simp
  have h0 : Chain k 0 (1-6*q) := ⟨fun _ => 0, by intros; omega, by intros; omega⟩
  have h1 : Chain k 12 (((-6*q)+(1))+(12:ℕ)) := by
    apply extendChain h0 ((-6*q)+(1)) 12 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply bands k a (-6) (t-((-6*q))) (by omega)
    · unfold inBands; omega
    · rw [ha,pow_two,← Nat.cast_mul]
      change t = (-6*q)+(t-((-6*q)))
      omega
  clear h0
  have h2 : Chain k 17 (((-11*q+q%2)/2+(-2))+(5:ℕ)) := by
    apply extendChain h1 ((-11*q+q%2)/2+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply midpoint k a (-11) (t-((-11*q+q%2)/2)) (by omega)
    · unfold inMid; omega
    · rw [ha,pow_two,← Nat.cast_mul,hp]
      change t = (-11*q+q%2)/2+(t-((-11*q+q%2)/2))
      omega
  clear h1
  have h3 : Chain k 35 (((-5*q)+(-8))+(18:ℕ)) := by
    apply extendChain h2 ((-5*q)+(-8)) 18 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply bands k a (-5) (t-((-5*q))) (by omega)
    · unfold inBands; omega
    · rw [ha,pow_two,← Nat.cast_mul]
      change t = (-5*q)+(t-((-5*q)))
      omega
  clear h2
  have h4 : Chain k 40 (((-9*q+q%2)/2+(-2))+(5:ℕ)) := by
    apply extendChain h3 ((-9*q+q%2)/2+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply midpoint k a (-9) (t-((-9*q+q%2)/2)) (by omega)
    · unfold inMid; omega
    · rw [ha,pow_two,← Nat.cast_mul,hp]
      change t = (-9*q+q%2)/2+(t-((-9*q+q%2)/2))
      omega
  clear h3
  have h5 : Chain k 61 (((-4*q)+(-10))+(21:ℕ)) := by
    apply extendChain h4 ((-4*q)+(-10)) 21 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply bands k a (-4) (t-((-4*q))) (by omega)
    · unfold inBands; omega
    · rw [ha,pow_two,← Nat.cast_mul]
      change t = (-4*q)+(t-((-4*q)))
      omega
  clear h4
  have h6 : Chain k 66 (((-7*q+q%2)/2+(-2))+(5:ℕ)) := by
    apply extendChain h5 ((-7*q+q%2)/2+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply midpoint k a (-7) (t-((-7*q+q%2)/2)) (by omega)
    · unfold inMid; omega
    · rw [ha,pow_two,← Nat.cast_mul,hp]
      change t = (-7*q+q%2)/2+(t-((-7*q+q%2)/2))
      omega
  clear h5
  have h7 : Chain k 84 (((-3*q)+(-11))+(18:ℕ)) := by
    apply extendChain h6 ((-3*q)+(-11)) 18 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply bands k a (-3) (t-((-3*q))) (by omega)
    · unfold inBands; omega
    · rw [ha,pow_two,← Nat.cast_mul]
      change t = (-3*q)+(t-((-3*q)))
      omega
  clear h6
  have h8 : Chain k 89 (((-5*q+q%2)/2+(-2))+(5:ℕ)) := by
    apply extendChain h7 ((-5*q+q%2)/2+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply midpoint k a (-5) (t-((-5*q+q%2)/2)) (by omega)
    · unfold inMid; omega
    · rw [ha,pow_two,← Nat.cast_mul,hp]
      change t = (-5*q+q%2)/2+(t-((-5*q+q%2)/2))
      omega
  clear h7
  have h9 : Chain k 108 (((-2*q)+(-11))+(19:ℕ)) := by
    apply extendChain h8 ((-2*q)+(-11)) 19 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply bands k a (-2) (t-((-2*q))) (by omega)
    · unfold inBands; omega
    · rw [ha,pow_two,← Nat.cast_mul]
      change t = (-2*q)+(t-((-2*q)))
      omega
  clear h8
  have h10 : Chain k 113 (((-3*q+q%2)/2+(-2))+(5:ℕ)) := by
    apply extendChain h9 ((-3*q+q%2)/2+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply midpoint k a (-3) (t-((-3*q+q%2)/2)) (by omega)
    · unfold inMid; omega
    · rw [ha,pow_two,← Nat.cast_mul,hp]
      change t = (-3*q+q%2)/2+(t-((-3*q+q%2)/2))
      omega
  clear h9
  have h11 : Chain k 118 (((-1*q)+(-3))+(5:ℕ)) := by
    apply extendChain h10 ((-1*q)+(-3)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply bands k a (-1) (t-((-1*q))) (by omega)
    · unfold inBands; omega
    · rw [ha,pow_two,← Nat.cast_mul]
      change t = (-1*q)+(t-((-1*q)))
      omega
  clear h10
  have h12 : Chain k 130 (((0*q)+(-12))+(12:ℕ)) := by
    apply extendChain h11 ((0*q)+(-12)) 12 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply bands k a (0) (t-((0*q))) (by omega)
    · unfold inBands; omega
    · rw [ha,pow_two,← Nat.cast_mul]
      change t = (0*q)+(t-((0*q)))
      omega
  clear h11
  have h13 : Chain k 137 (((0*q)+(1))+(7:ℕ)) := by
    apply extendChain h12 ((0*q)+(1)) 7 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply bands k a (0) (t-((0*q))) (by omega)
    · unfold inBands; omega
    · rw [ha,pow_two,← Nat.cast_mul]
      change t = (0*q)+(t-((0*q)))
      omega
  clear h12
  have h14 : Chain k 140 (((1*q+q%2)/2+(0))+(3:ℕ)) := by
    apply extendChain h13 ((1*q+q%2)/2+(0)) 3 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply midpoint k a (1) (t-((1*q+q%2)/2)) (by omega)
    · unfold inMid; omega
    · rw [ha,pow_two,← Nat.cast_mul,hp]
      change t = (1*q+q%2)/2+(t-((1*q+q%2)/2))
      omega
  clear h13
  have h15 : Chain k 152 (((1*q)+(-3))+(12:ℕ)) := by
    apply extendChain h14 ((1*q)+(-3)) 12 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply bands k a (1) (t-((1*q))) (by omega)
    · unfold inBands; omega
    · rw [ha,pow_two,← Nat.cast_mul]
      change t = (1*q)+(t-((1*q)))
      omega
  clear h14
  have h16 : Chain k 157 (((3*q+q%2)/2+(-2))+(5:ℕ)) := by
    apply extendChain h15 ((3*q+q%2)/2+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply midpoint k a (3) (t-((3*q+q%2)/2)) (by omega)
    · unfold inMid; omega
    · rw [ha,pow_two,← Nat.cast_mul,hp]
      change t = (3*q+q%2)/2+(t-((3*q+q%2)/2))
      omega
  clear h15
  have h17 : Chain k 162 (((2*q)+(-2))+(5:ℕ)) := by
    apply extendChain h16 ((2*q)+(-2)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply bands k a (2) (t-((2*q))) (by omega)
    · unfold inBands; omega
    · rw [ha,pow_two,← Nat.cast_mul]
      change t = (2*q)+(t-((2*q)))
      omega
  clear h16
  have h18 : Chain k 167 (((5*q+q%2)/2+(-3))+(5:ℕ)) := by
    apply extendChain h17 ((5*q+q%2)/2+(-3)) 5 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply midpoint k a (5) (t-((5*q+q%2)/2)) (by omega)
    · unfold inMid; omega
    · rw [ha,pow_two,← Nat.cast_mul,hp]
      change t = (5*q+q%2)/2+(t-((5*q+q%2)/2))
      omega
  clear h17
  have h19 : Chain k 189 (((3*q)+(-21))+(22:ℕ)) := by
    apply extendChain h18 ((3*q)+(-21)) 22 (by omega)
    intro t ht hu
    refine ⟨show 1-6*q ≤ t by omega, ?_⟩
    intro a ha
    apply boundary22 k a (by omega)
    · rw [ha,pow_two,← Nat.cast_mul]; change 3*q-21 ≤ t; omega
    · rw [ha,pow_two,← Nat.cast_mul]; change t ≤ 3*q; omega
  clear h18
  convert h19 using 1
  change 3*q+1 = _
  omega

/-- Distinct prescribed starts, counting both signs. -/
theorem many (k : ℕ) (hk : 7 ≤ k) :
    ∃ a : Fin 378 → ℤ, Function.Injective a ∧
      ∀ i, IsLeast (fixedSupport (k*2) (a i)) (6*k^2) := by
  obtain ⟨g,hg,mono⟩ := longChain k hk
  let q : ℤ := ↑(k*k)
  let j := fun i : Fin 378 => if i.val < 189 then i.val else i.val-189
  have hj (i : Fin 378) : j i < 189 := by unfold j; split <;> omega
  let a := fun i : Fin 378 => if i.val < 189 then g (j i) else 1-12*q-g (j i)
  have fold (i : Fin 378) : endStart (k*2) (a i) = g (j i) := by
    have lower : 1-6*q ≤ g (j i) := (hg _ (hj i)).1.1
    unfold endStart
    have e : 3*((↑(k*2:ℕ)):ℤ)^2 = 12*q := by unfold q; push_cast; ring
    rw [e]
    unfold a
    split <;> omega
  refine ⟨a,?_,fun i => (hg _ (hj i)).1.2 _ (fold i)⟩
  intro i l eq
  have same : g (j i) = g (j l) := by rw [← fold, ← fold, eq]
  have ji : j i = j l := by
    rcases lt_trichotomy (j i) (j l) with h|h|h
    · exact False.elim ((mono _ _ h (hj l)).ne same)
    · exact h
    · exact False.elim ((mono _ _ h (hj i)).ne same.symm)
  apply Fin.ext
  have lower : 1-6*q ≤ g (j l) := (hg _ (hj l)).1.1
  unfold a at eq
  rw [ji] at eq
  unfold j at ji
  split_ifs at eq ji <;> omega

end NumberCube.Half
