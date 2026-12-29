import Cubic
import CoverDoubleEven
import CoverDoubleOdd
import CoverDoubleOddHigh
import CoverDoubleOddLow
import CoverDualP2AtN3Even
import CoverDualP2AtN4Even
import CoverDualP2AtP3Even
import CoverSevenPositive
import CoverSevenFour
namespace NumberCube.Half.Growth.Direct

private lemma strongFive {q m : ℕ} {t : ℤ} (base : Covers q t) (hq : 6 ≤ q)
    (l : 3*(m:ℤ)-2 ≤ t) (u : t ≤ 3*m) (i : ℕ) (hi : i ≤ 13) :
    Covers (5*q+m+i) t := by
  let v := 4*q+m+i
  have hv : 24 ≤ v := by unfold v; omega
  have right : Covers v (t+12*q) := by
    by_cases top : 3*(v:ℤ)-38 ≤ t+12*q
    · exact labels39 v _ (by omega) top (by unfold v; omega)
    by_cases e : 3*(v:ℤ)-39 = t+12*q
    · rw [← e]; exact Seed39.labels v (by omega)
    by_cases f : 3*(v:ℤ)-40 = t+12*q
    · rw [← f]; exact Seed40.labels v (by omega)
    rw [show t+12*(q:ℤ) = 3*(v:ℤ)-41 by unfold v at *; omega]
    exact Seed41.labels v (by omega)
  have h := Chains.joinCovers _ _ _ base right
  rwa [show q+v = 5*q+m+i by unfold v; omega] at h

def adjust (t : ℕ) : ℕ := if t%4=1 then (t+1)/2 else t/2

private lemma anySeven {q t : ℕ} (base : Covers q (t:ℤ)) (hq : 6 ≤ q)
    (i : ℕ) (hi : i ≤ 4) :
    Covers (7*q+adjust t+i-2) (t:ℤ) := by
  let s := 6*q+adjust t+i-2
  let b : ℤ := t+12*(q:ℤ)-2*s
  have size : 34 ≤ s := by unfold s; omega
  have eq : 2*(s:ℤ)+b = t+12*q := by unfold b; omega
  have range : (s%2=0 ∧ -4 ≤ b ∧ b ≤ 4) ∨ (s%2=1 ∧ -5 ≤ b ∧ b ≤ 5) := by
    unfold b s adjust
    split <;> omega
  have right : Covers s (t+12*(q:ℤ)) := by
    rw [← eq]
    by_cases c1 : s%2=0 ∧ -2 ≤ b ∧ b ≤ 2
    · exact CoverDoubleEven.labels s b (by omega) c1.1 c1.2.1 c1.2.2
    by_cases c2 : s%2=1 ∧ -1 ≤ b ∧ b ≤ 1
    · exact CoverDoubleOdd.labels s b (by omega) c2.1 c2.2.1 c2.2.2
    by_cases c3 : s%2=1 ∧ 2 ≤ b ∧ b ≤ 3
    · exact CoverDoubleOddHigh.labels s b (by omega) c3.1 c3.2.1 c3.2.2
    by_cases c4 : s%2=1 ∧ -5 ≤ b ∧ b ≤ -2
    · exact CoverDoubleOddLow.labels s b (by omega) c4.1 c4.2.1 c4.2.2
    by_cases c5 : s%2=0 ∧ -3 ≤ b ∧ b ≤ -3
    · exact CoverDualP2AtN3Even.labels s b (by omega) c5.1 c5.2.1 c5.2.2
    by_cases c6 : s%2=0 ∧ -4 ≤ b ∧ b ≤ -4
    · exact CoverDualP2AtN4Even.labels s b (by omega) c6.1 c6.2.1 c6.2.2
    by_cases c7 : s%2=0 ∧ 3 ≤ b ∧ b ≤ 4
    · exact CoverDualP2AtP3Even.labels s b (by omega) c7.1 c7.2.1 c7.2.2
    by_cases c8 : s%2=1 ∧ 5 ≤ b ∧ b ≤ 5
    · exact CoverSevenPositive.labels s b (by omega) c8.1 c8.2.1 c8.2.2
    by_cases c9 : s%2=1 ∧ 4 ≤ b ∧ b ≤ 4
    · exact CoverSevenFour.labels s b (by omega) c9.1 c9.2.1 c9.2.2
    omega
  have h := Chains.joinCovers _ _ _ base right
  rwa [show q+s = 7*q+adjust t+i-2 by unfold s; omega] at h

theorem anyPacket {q m t : ℕ} (base : Covers q (t:ℤ)) (hq : 6 ≤ q)
    (l : 3*m ≤ t+2) (u : t ≤ 3*m) (d : ℕ) (hd : d < 175) :
    Covers (175*q+25*adjust t+6*m+d-50) (t:ℤ) := by
  let i := min 4 (d/25)
  let j := min 13 ((d-25*i)/5)
  let z := d-25*i-5*j
  have h : 25*i+5*j+z=d ∧ z ≤ 13 := by unfold z j i; omega
  have next := anySeven base hq i (by unfold i; omega)
  have more := strongFive next (m := m) (by omega) (by omega) (by omega) j (by unfold j; omega)
  have last := strongFive more (m := m) (by omega) (by omega) (by omega) z h.2
  rwa [show 5*(5*(7*q+adjust t+i-2)+m+j)+m+z =
      175*q+25*adjust t+6*m+d-50 by omega] at last

theorem anyWindow (m t : ℕ) (ht : 54 ≤ t)
    (l : 3*m ≤ t+2) (u : t ≤ 3*m)
    (p : ℕ) (hp : Factor p) (h q : ℕ)
    (lo : (5*t+11)*(175^h*p) ≤ 12*q+t+14)
    (hi : 12*q+t < (5*t+148)*(175^h*p)+8) :
    6 ≤ q ∧ Covers q (t:ℤ) := by
  induction h generalizing q with
  | zero =>
    simp only [pow_zero,one_mul] at lo hi
    exact wideWindow m _ (by omega) (by omega) (by omega) p hp q
      (by simpa using lo) (by simpa using hi)
  | succ h ih =>
    rw [show (5*t+11)*(175^(h+1)*p) = 175*((5*t+11)*(175^h*p)) by ring] at lo
    rw [show (5*t+148)*(175^(h+1)*p) = 175*((5*t+148)*(175^h*p)) by ring] at hi
    have pos : 0 < 175^h*p := Nat.mul_pos (Nat.pow_pos (by decide)) hp.pos
    have enough := Nat.le_mul_of_pos_right (5*t+11) pos
    have near : t ≤ 2*adjust t + 1 ∧ 2*adjust t ≤ t+1 := by unfold adjust; split <;> omega
    let x := q+50-25*adjust t-6*m
    obtain ⟨size,base⟩ := ih (x/175) (by unfold x; omega) (by unfold x; omega)
    have r := anyPacket base size l u (x%175) (by omega)
    rw [show 175*(x/175)+25*adjust t+6*m+x%175-50=q by unfold x; omega] at r
    exact ⟨by unfold x at size; omega,r⟩

theorem fullBlock (k P : ℕ) (fp : Triple P) (hk : 6*P ≤ k)
    (a : ℤ) (v : ℕ) (ht : endStart (k*2) a = (v:ℤ))
    (l : tip (k*k) P ≤ v+26) (u : v ≤ tip (k*k) P) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  have pos := fp.pos
  have size := room pos hk
  have sq := Nat.mul_le_mul hk hk
  have pp := Nat.mul_le_mul_left P (show 1 ≤ P by omega)
  obtain ⟨low,high⟩ := division pos (show 11*P ≤ 12*(k*k) by nlinarith)
  have d : 5*P-1+1 = 5*P := by omega
  have e := congrArg (fun x => x*(v)) d
  have left := Nat.mul_le_mul_left (5*P-1) u
  have right := Nat.mul_le_mul_left (5*P-1) (show tip (k*k) P+1 ≤ v+27 by omega)
  have lo : (5*v+11)*P ≤ 12*(k*k)+v+14 := by nlinarith
  have hi : 12*(k*k)+v < (5*v+148)*P+8 := by nlinarith
  rw [folded,ht]
  apply assemble
  obtain ⟨h,p,hp,rfl⟩ := fp
  exact (anyWindow ((v+2)/3) v (by omega) (by omega) (by omega)
    p hp h (k*k) lo hi).2

end NumberCube.Half.Growth.Direct
