import OddPatterns
import OddStrip
import SignedRing
import OddLayout

namespace NumberCube.SignedCore
open Geometry Geometry.Middle

/-- Strip negative intervals until the remaining count has an affine pattern. -/
theorem allLabels (j q m : ℕ) (hj : j ≤ 5) (space : m < 12*q+12) :
    Labeled j q m := by
  induction m using Nat.strong_induction_on generalizing q with
  | h m ih =>
    by_cases base : residual m
    · exact smallCases j m hj base q
    unfold residual at base
    obtain ⟨p,hs⟩ := positiveStrip m (by omega)
    have hp := hs.1
    have lower := hs.2.1
    have label := ih (m-12*p) (by omega) (q-p) (by omega)
    have step := stripRange j (q-p) m p hs label
    rwa [show q-p+p = q by omega] at step

/-- On odd sides from 47 every interval containing zero attains the counting bound. -/
theorem oddMiddle (n : ℕ) (a : ℤ) (hn : 47 ≤ n) (odd : n%2 = 1)
    (lo : 1-3*(n:ℤ)^2 ≤ a) (hi : a ≤ 0) :
    IsLeast (fixedSupport n a) (3*n^2/2) := by
  rw [folded]
  obtain ⟨r,b,Q,hr,hl,hu,he,hworks,hq,hsize,_,_⟩ := odd_parameters n hn odd
  change Q = b*(b+3)+42*r+boxes r b at hq
  obtain ⟨v,hv,hzero⟩ := place r b hr hl hu hworks
  have ha : Fintype.card (Alphabet r (b+2)) = n := (card_alphabet r b).trans he.symm
  have hi' : Fintype.card (Marks r b (boxes r b)) = 3*n^2/2 := by
    rw [card_marks, ← hq,hsize]
    omega
  have parity : n^2%2 = 1 := by rw [Nat.pow_mod,odd]
  have length : 3*n^2 = 75+24*b+12*Q := by omega
  let j := b%6
  let q := Q+2*(b-j)
  have eq : 37+12*j+6*q = 37+12*b+6*Q := by
    have := Nat.mod_le b 6
    unfold q j
    omega
  have big : 47^2 ≤ n^2 := Nat.pow_le_pow_left hn 2
  have count : 3*(n:ℤ)^2 = 75+24*j+12*q := by
    have u : 3*n^2 = 75+24*j+12*q := by omega
    exact_mod_cast u
  let m := (-(endStart n a)).toNat
  have e : endStart n a = -(m:ℤ) := by unfold m endStart; omega
  have space : m < 12*q+12 := by
    have hj : j < 6 := Nat.mod_lt _ (by decide)
    unfold endStart at e
    omega
  obtain ⟨w,hw⟩ := allLabels j q m (by unfold j; omega) space
  refine signedRing ha hi' v _ (distinctNext _ _ _) hv hzero (fun i => w (rank i)) _ ?_
  intro x lower upper nz
  obtain ⟨i,hi,h⟩ := hw x (by omega) (by omega) nz
  obtain ⟨p,rfl⟩ := rank_cover hq i (by omega)
  exact ⟨p,by rw [newRank]; exact h⟩

end NumberCube.SignedCore
