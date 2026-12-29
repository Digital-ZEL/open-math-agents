import Joined
import GrowQuarterLow
import GrowQuarterHigh
import GrowBandP3AtN19

namespace NumberCube.Half.Growth

variable {q m : ℕ} {t : ℤ}

theorem five (base : Covers q t) (hq : 4 ≤ q)
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m) (i : ℕ) (hi : i ≤ 4) :
    Covers (5*q+m+i) t := by
  have r := labelings15 (4*q+m+i) (t+12*q) (by omega) (by omega) (by omega)
  have j := Chains.joinCovers _ _ _ base r
  rwa [show q+(4*q+m+i) = 5*q+m+i by omega] at j

private theorem extra (base : Covers q t) (hq : 4 ≤ q)
    (r : t = 3*(m:ℤ)-1) : Covers (5*q+m+6) t := by
  have b := BandP3AtN19.labels (4*q+m+6) (-19) (by omega) (by omega) (by omega)
  rw [show 3*((4*q+m+6:ℕ):ℤ)+(-19) = t+12*q by omega] at b
  have j := Chains.joinCovers _ _ _ base b
  rwa [show q+(4*q+m+6) = 5*q+m+6 by omega] at j

private theorem thirteen (base : Covers q t) (hq : 4 ≤ q) (ht : 0 < t)
    (j : ℕ) (hj : j ≤ 11) : Covers (13*q+t.toNat+j-8) t := by
  let p := 12*q+t.toNat+j-8
  have right : Covers p (t+12*q) := by
    have e : t+12*(q:ℤ) = 1*(p:ℤ)+(8-j) := by unfold p; omega
    rw [e]
    by_cases h : j ≤ 5
    · exact QuarterHigh.labels p _ (by unfold p; omega) (by omega) (by omega)
    · exact QuarterLow.labels p _ (by unfold p; omega) (by omega) (by omega)
  have a := Chains.joinCovers _ _ _ base right
  rwa [show q+p = 13*q+t.toNat+j-8 by unfold p; omega] at a

/-- A full block of 65 successive lengths, from a single cover. -/
theorem sixtyFive (base : Covers q t) (hq : 4 ≤ q) (ht : 0 < t)
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m) (d : ℕ) (hd : d < 65) :
    Covers (65*q+5*t.toNat+m+d-40) t := by
  by_cases low : d < 60
  · have a := thirteen base hq ht (d/5) (by omega)
    have b := five a (by omega) l u (d%5) (by omega)
    convert b using 1
    omega
  by_cases special : t = 3*(m:ℤ)-1 ∧ d = 61
  · have a := thirteen base hq ht 11 (by omega)
    have b := extra a (by omega) special.1
    convert b using 1
    omega
  let x := d-32-4*(3*m-t.toNat)
  have hx : x/13 ≤ 4 ∧ x%13 ≤ 11 := by
    have cases : 3*(m:ℤ)-t = 0 ∨ 3*(m:ℤ)-t = 1 ∨ 3*(m:ℤ)-t = 2 := by omega
    unfold x
    rcases cases with h|h|h <;> omega
  have a := five base hq l u (x/13) hx.1
  have b := thirteen a (by omega) ht (x%13) hx.2
  convert b using 1
  unfold x
  omega

end NumberCube.Half.Growth
