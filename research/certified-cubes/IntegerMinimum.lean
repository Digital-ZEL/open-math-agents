import AllOrders
import Mathlib.Data.Int.Interval

namespace NumberCube
open Finset

variable {n : ℕ}

def asInt (C : Box n) : Free.Array3 ℤ n := fun x y z => (C x y z : ℤ)

lemma asInt_line (C : Box n) (l : Line n) :
    Free.line (asInt C) l = (line C l : ℤ) := by
  unfold Free.line line
  split_ifs <;> simp only [asInt,Nat.cast_sum]

lemma asInt_support (C : Box n) : Free.support (asInt C) = support C := by
  simp [Free.support,support,asInt,Free.live,live]

lemma asInt_range (C : Box n) (he : Exact C) :
    univ.image (Free.line (asInt C)) = Icc (0 : ℤ) (3*(n : ℤ)^2-1) := by
  obtain ⟨e,he⟩ := he
  have hint : (↑(3*n^2 : ℕ) : ℤ) = 3*(n : ℤ)^2 := by simp
  ext z
  rw [mem_image,mem_Icc]
  constructor
  · rintro ⟨l,_,rfl⟩
    obtain ⟨i,rfl⟩ := e.surjective l
    rw [asInt_line,he]
    have hi := i.isLt
    omega
  · rintro ⟨hz,hz'⟩
    let i : Fin (3*n^2) := ⟨z.toNat,by omega⟩
    refine ⟨e i,mem_univ _,?_⟩
    rw [asInt_line,he]
    exact Int.toNat_of_nonneg hz

/-- A nonnegative optimum in the integer formulation. The lower bound allows
any distinct sums, even with gaps and with cancellation along lines. -/
theorem integer_optimum (n : ℕ) (hn : 2 ≤ n) :
    (∃ C : Fin n → Fin n → Fin n → ℤ,
      (∀ i j k, 0 ≤ C i j k) ∧ Function.Injective (Free.line C) ∧
      univ.image (Free.line C) = Icc (0 : ℤ) (3*(n : ℤ)^2-1) ∧
      Free.support C = (if n = 3 then 14 else 3*n^2/2)) ∧
    (∀ C : Fin n → Fin n → Fin n → ℤ, Function.Injective (Free.line C) →
      (if n = 3 then 14 else 3*n^2/2) ≤ Free.support C) := by
  obtain ⟨⟨C,hc,hs⟩,hl⟩ := sharp_all n hn
  refine ⟨⟨asInt C,fun i j k => Int.natCast_nonneg _,?_,asInt_range C hc,
    (asInt_support C).trans hs⟩,hl⟩
  intro i j h
  rw [asInt_line,asInt_line] at h
  exact distinct hc (Int.natCast_inj.mp h)

/-- Supports achievable when the starting integer is free. -/
def supports (n : ℕ) : Set ℕ :=
  {s | ∃ C : Free.Array3 ℤ n, Free.Distinct C ∧
    (∃ a : ℤ, univ.image (Free.line C) = Icc a (a+3*(n : ℤ)^2-1)) ∧
    Free.support C = s}

theorem minimum (n : ℕ) (hn : 2 ≤ n) :
    IsLeast (supports n) (if n=3 then 14 else 3*n^2/2) := by
  obtain ⟨⟨C,_,hi,he,hs⟩,hl⟩ := integer_optimum n hn
  refine ⟨⟨C,hi,⟨0,by simpa only [zero_add] using he⟩,hs⟩,?_⟩
  rintro _ ⟨D,hd,_,rfl⟩
  exact hl D hd

theorem admissible (n : ℕ) (hn : 1 ≤ n) :
    (supports n).Nonempty ↔ 2 ≤ n := by
  refine ⟨?_,fun h => ⟨_,(minimum n h).1⟩⟩
  rintro ⟨_,C,hc,_⟩
  by_contra! he
  obtain rfl : n = 1 := by omega
  have same : Free.line C (0,0,0) = Free.line C (1,0,0) := by
    simp [Free.line]
  have := hc same
  simp at this

end NumberCube
