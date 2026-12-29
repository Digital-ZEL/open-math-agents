import All175
import Fifth
namespace NumberCube.Half.Growth.Direct.Third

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

private lemma nine {q v : ℕ} (base : Covers q (3*(v:ℤ))) (hq : 6 ≤ q)
    (i : ℕ) (hi : i ≤ 5) :
    Covers (9*q+2*v+i-3) (3*(v:ℤ)) := by
  let s := 8*q+2*v+i-3
  have right : Covers s (3*(v:ℤ)+12*q) := by
    have si : s+3 = 8*q+2*v+i := by unfold s; omega
    interval_cases i
    · rw [show 3*(v:ℤ)+12*q = (3*(s:ℤ)+1)/2+(4) by omega]
      exact Nine0.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (3*(s:ℤ)+0)/2+(3) by omega]
      exact Nine1.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (3*(s:ℤ)+1)/2+(1) by omega]
      exact Nine2.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (3*(s:ℤ)+0)/2+(0) by omega]
      exact Nine3.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (3*(s:ℤ)+1)/2+(-2) by omega]
      exact Nine4.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (3*(s:ℤ)+0)/2+(-3) by omega]
      exact Nine5.labels s (by omega) (by omega)
  have h := Chains.joinCovers _ _ _ base right
  rwa [show q+s = 9*q+2*v+i-3 by unfold s; omega] at h

/-- Use nine first for digits 0 through 38. Reverse the order for 39 through 44. -/
theorem fortyFive {q v : ℕ} (base : Covers q (3*(v:ℤ))) (hq : 6 ≤ q)
    (d : ℕ) (hd : d < 45) :
    Covers (45*q+11*v+d-15) (3*(v:ℤ)) := by
  by_cases first : d ≤ 38
  · let i := min 5 (d/5)
    have a := nine base hq i (by unfold i; omega)
    have b := strongFive a (m := v) (by omega) (by omega) (by omega) (d-5*i)
      (by unfold i; omega)
    rwa [show 5*(9*q+2*v+i-3)+v+(d-5*i) = 45*q+11*v+d-15 by unfold i; omega] at b
  · have a := strongFive base (m := v) hq (by omega) (by omega) 3 (by decide)
    have b := nine a (by omega) (d-39) (by omega)
    rwa [show 9*(5*q+v+3)+2*v+(d-39)-3 = 45*q+11*v+d-15 by omega] at b

theorem fourthWindow (v : ℕ) (ht : 54 ≤ 3*v)
    (p : ℕ) (hp : Triple p) (h q : ℕ)
    (lo : (15*v+11)*(45^h*p) ≤ 12*q+3*v+14)
    (hi : 12*q+3*v < (15*v+148)*(45^h*p)+8) :
    6 ≤ q ∧ Covers q (3*(v:ℤ)) := by
  induction h generalizing q with
  | zero =>
    simp only [pow_zero,one_mul] at lo hi
    obtain ⟨j,r,f,rfl⟩ := hp
    exact anyWindow v (3*v) ht (by omega) (by omega) r f j q (by rw [show 5*(3*v)=15*v by ring]; exact lo) (by rw [show 5*(3*v)=15*v by ring]; exact hi)
  | succ h ih =>
    rw [show (15*v+11)*(45^(h+1)*p) = 45*((15*v+11)*(45^h*p)) by ring] at lo
    rw [show (15*v+148)*(45^(h+1)*p) = 45*((15*v+148)*(45^h*p)) by ring] at hi
    have pos : 0 < 45^h*p := Nat.mul_pos (Nat.pow_pos (by decide)) hp.pos
    have enough := Nat.le_mul_of_pos_right (15*v+11) pos
    let x := q+15-11*v
    obtain ⟨size,base⟩ := ih (x/45) (by unfold x; omega) (by unfold x; omega)
    have r := fortyFive base size (x%45) (by omega)
    rw [show 45*(x/45)+11*v+x%45-15=q by unfold x; omega] at r
    exact ⟨by unfold x at size; omega,r⟩

def Reach (v : ℕ) (x : ℤ) : Prop :=
  ∃ q : ℕ, 6 ≤ q ∧ x = q ∧ Covers q (3*(v:ℤ))

variable {v : ℕ} {x : ℤ}

lemma Reach.five (r : Reach v x) (d : ℤ) (l : 0 ≤ d) (u : d ≤ 13) :
    Reach v (5*x+1*(v:ℤ)+d) := by
  obtain ⟨q,hq,e,c⟩ := r
  have b := strongFive c (m := v) hq (by omega) (by omega) d.toNat (by omega)
  exact ⟨_,by omega,by omega,b⟩

private lemma lowStep (r : Reach v x) (d : ℤ) (l : -8 ≤ d) (u : d ≤ -1) :
    Reach v (25*x+6*(v:ℤ)+d) := by
  obtain ⟨q,hq,e,c⟩ := r
  let s := (24*x+6*(v:ℤ)+d).toNat
  have se : (s:ℤ) = 24*x+6*(v:ℤ)+d := by unfold s; omega
  have next : Covers s (3*(v:ℤ)+12*q) := by
    by_cases h1 : d = -1
    · rw [show 3*(v:ℤ)+12*q = (1*(s:ℤ)+1)/2+(0) by omega]
      exact Low9.labels s (by omega) (by omega)
    by_cases h2 : d = -2
    · rw [show 3*(v:ℤ)+12*q = (1*(s:ℤ)+0)/2+(1) by omega]
      exact Low10.labels s (by omega) (by omega)
    by_cases h3 : d = -3
    · rw [show 3*(v:ℤ)+12*q = (1*(s:ℤ)+1)/2+(1) by omega]
      exact Low11.labels s (by omega) (by omega)
    by_cases h4 : d = -4
    · rw [show 3*(v:ℤ)+12*q = (1*(s:ℤ)+0)/2+(2) by omega]
      exact Low12.labels s (by omega) (by omega)
    by_cases h5 : d = -5
    · rw [show 3*(v:ℤ)+12*q = (1*(s:ℤ)+1)/2+(2) by omega]
      exact Low13.labels s (by omega) (by omega)
    by_cases h6 : d = -6
    · rw [show 3*(v:ℤ)+12*q = (1*(s:ℤ)+0)/2+(3) by omega]
      exact Low14.labels s (by omega) (by omega)
    by_cases h7 : d = -7
    · rw [show 3*(v:ℤ)+12*q = (1*(s:ℤ)+1)/2+(3) by omega]
      exact Low15.labels s (by omega) (by omega)
    by_cases h8 : d = -8
    · rw [show 3*(v:ℤ)+12*q = (1*(s:ℤ)+0)/2+(4) by omega]
      exact Low16.labels s (by omega) (by omega)
    omega
  exact ⟨q+s,by omega,by omega,Chains.joinCovers _ _ _ c next⟩

private lemma ratioStep (r : Reach v x) (z : ℤ)
    (h : 29*x+6*(v:ℤ)-5*z = (-8) ∨ 29*x+6*(v:ℤ)-5*z = (-7) ∨ 29*x+6*(v:ℤ)-5*z = (-6) ∨ 29*x+6*(v:ℤ)-5*z = (-5) ∨ 29*x+6*(v:ℤ)-5*z = (-4) ∨ 29*x+6*(v:ℤ)-5*z = (-1) ∨ 29*x+6*(v:ℤ)-5*z = (0) ∨ 29*x+6*(v:ℤ)-5*z = (1) ∨ 29*x+6*(v:ℤ)-5*z = (2) ∨ 29*x+6*(v:ℤ)-5*z = (3)) :
    Reach v z := by
  obtain ⟨q,hq,e,c⟩ := r
  let s := (z-x).toNat
  have se : (s:ℤ) = z-x := by unfold s; omega
  have next : Covers s (3*(v:ℤ)+12*q) := by
    rcases h with h0 | h1 | h2 | h3 | h4 | h7 | h8 | h9 | h10 | h11
    · rw [show 3*(v:ℤ)+12*q = (5*(s:ℤ)+0)/2+(-4) by omega]
      exact Ratio0.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (5*(s:ℤ)+1)/2+(-4) by omega]
      exact Ratio1.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (5*(s:ℤ)+0)/2+(-3) by omega]
      exact Ratio2.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (5*(s:ℤ)+1)/2+(-3) by omega]
      exact Ratio3.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (5*(s:ℤ)+0)/2+(-2) by omega]
      exact Ratio4.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (5*(s:ℤ)+1)/2+(-1) by omega]
      exact Ratio7.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (5*(s:ℤ)+0)/2+(0) by omega]
      exact Ratio8.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (5*(s:ℤ)+1)/2+(0) by omega]
      exact Ratio9.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (5*(s:ℤ)+0)/2+(1) by omega]
      exact Ratio10.labels s (by omega) (by omega)
    · rw [show 3*(v:ℤ)+12*q = (5*(s:ℤ)+1)/2+(1) by omega]
      exact Ratio11.labels s (by omega) (by omega)
  exact ⟨q+s,by omega,by omega,Chains.joinCovers _ _ _ c next⟩

lemma Reach.twentyFive (r : Reach v x) (d : ℤ) (l : -8 ≤ d) (u : d ≤ 78) :
    Reach v (25*x+6*(v:ℤ)+d) := by
  by_cases neg : d < 0
  · exact lowStep r d l (by omega)
  let i := min 13 (d/5)
  have a := r.five i (by unfold i; omega) (by unfold i; omega)
  have b := a.five (d-5*i) (by unfold i; omega) (by unfold i; omega)
  rwa [show 5*(5*x+1*(v:ℤ)+i)+1*(v:ℤ)+(d-5*i) = 25*x+6*(v:ℤ)+d by omega] at b

lemma Reach.oneTwentyFive (r : Reach v x) (d : ℤ) (l : -40 ≤ d) (u : d ≤ 403) :
    Reach v (125*x+31*(v:ℤ)+d) := by
  let i := min 78 (d/5)
  have a := r.twentyFive i (by unfold i; omega) (by unfold i; omega)
  have b := a.five (d-5*i) (by unfold i; omega) (by unfold i; omega)
  rwa [show 5*(25*x+6*(v:ℤ)+i)+1*(v:ℤ)+(d-5*i) = 125*x+31*(v:ℤ)+d by omega] at b

lemma Reach.sixTwentyFive (r : Reach v x) (d : ℤ) (l : -208 ≤ d) (u : d ≤ 2028) :
    Reach v (625*x+156*(v:ℤ)+d) := by
  let i := min 78 ((d+8)/25)
  have a := r.twentyFive i (by unfold i; omega) (by unfold i; omega)
  have b := a.twentyFive (d-25*i) (by unfold i; omega) (by unfold i; omega)
  rwa [show 25*(25*x+6*(v:ℤ)+i)+6*(v:ℤ)+(d-25*i) = 625*x+156*(v:ℤ)+d by omega] at b

private lemma piece0 (r : Reach v x) (d : ℤ) (l : -208 ≤ d) (u : d ≤ 2028) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.five 0 (by decide) (by decide)
  have m := ratioStep p (29*x+7*(v:ℤ)+0) (by omega)
  have t := m.sixTwentyFive (d-0) (by omega) (by omega)
  rwa [show 625*(29*x+7*(v:ℤ)+0)+156*(v:ℤ)+(d-0) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece1 (r : Reach v x) (d : ℤ) (l : 417 ≤ d) (u : d ≤ 2653) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.five 0 (by decide) (by decide)
  have m := ratioStep p (29*x+7*(v:ℤ)+1) (by omega)
  have t := m.sixTwentyFive (d-625) (by omega) (by omega)
  rwa [show 625*(29*x+7*(v:ℤ)+1)+156*(v:ℤ)+(d-625) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece2 (r : Reach v x) (d : ℤ) (l : 2335 ≤ d) (u : d ≤ 2778) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.twentyFive 3 (by decide) (by decide)
  have m := ratioStep p (145*x+36*(v:ℤ)+19) (by omega)
  have t := m.oneTwentyFive (d-2375) (by omega) (by omega)
  rwa [show 125*(145*x+36*(v:ℤ)+19)+31*(v:ℤ)+(d-2375) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece3 (r : Reach v x) (d : ℤ) (l : 2767 ≤ d) (u : d ≤ 2853) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.oneTwentyFive 19 (by decide) (by decide)
  have m := ratioStep p (725*x+181*(v:ℤ)+111) (by omega)
  have t := m.twentyFive (d-2775) (by omega) (by omega)
  rwa [show 25*(725*x+181*(v:ℤ)+111)+6*(v:ℤ)+(d-2775) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece4 (r : Reach v x) (d : ℤ) (l : 2835 ≤ d) (u : d ≤ 3278) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.twentyFive 4 (by decide) (by decide)
  have m := ratioStep p (145*x+36*(v:ℤ)+23) (by omega)
  have t := m.oneTwentyFive (d-2875) (by omega) (by omega)
  rwa [show 125*(145*x+36*(v:ℤ)+23)+31*(v:ℤ)+(d-2875) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece5 (r : Reach v x) (d : ℤ) (l : 2960 ≤ d) (u : d ≤ 3403) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.twentyFive 4 (by decide) (by decide)
  have m := ratioStep p (145*x+36*(v:ℤ)+24) (by omega)
  have t := m.oneTwentyFive (d-3000) (by omega) (by omega)
  rwa [show 125*(145*x+36*(v:ℤ)+24)+31*(v:ℤ)+(d-3000) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece6 (r : Reach v x) (d : ℤ) (l : 3367 ≤ d) (u : d ≤ 3453) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.oneTwentyFive 23 (by decide) (by decide)
  have m := ratioStep p (725*x+181*(v:ℤ)+135) (by omega)
  have t := m.twentyFive (d-3375) (by omega) (by omega)
  rwa [show 25*(725*x+181*(v:ℤ)+135)+6*(v:ℤ)+(d-3375) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece7 (r : Reach v x) (d : ℤ) (l : 3450 ≤ d) (u : d ≤ 3463) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.sixTwentyFive 119 (by decide) (by decide)
  have m := ratioStep p (3625*x+906*(v:ℤ)+690) (by omega)
  have t := m.five (d-3450) (by omega) (by omega)
  rwa [show 5*(3625*x+906*(v:ℤ)+690)+1*(v:ℤ)+(d-3450) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece8 (r : Reach v x) (d : ℤ) (l : 3455 ≤ d) (u : d ≤ 3468) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.sixTwentyFive 119 (by decide) (by decide)
  have m := ratioStep p (3625*x+906*(v:ℤ)+691) (by omega)
  have t := m.five (d-3455) (by omega) (by omega)
  rwa [show 5*(3625*x+906*(v:ℤ)+691)+1*(v:ℤ)+(d-3455) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece9 (r : Reach v x) (d : ℤ) (l : 3467 ≤ d) (u : d ≤ 3553) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.oneTwentyFive 24 (by decide) (by decide)
  have m := ratioStep p (725*x+181*(v:ℤ)+139) (by omega)
  have t := m.twentyFive (d-3475) (by omega) (by omega)
  rwa [show 25*(725*x+181*(v:ℤ)+139)+6*(v:ℤ)+(d-3475) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece10 (r : Reach v x) (d : ℤ) (l : 3542 ≤ d) (u : d ≤ 5778) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.five 1 (by decide) (by decide)
  have m := ratioStep p (29*x+7*(v:ℤ)+6) (by omega)
  have t := m.sixTwentyFive (d-3750) (by omega) (by omega)
  rwa [show 625*(29*x+7*(v:ℤ)+6)+156*(v:ℤ)+(d-3750) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece11 (r : Reach v x) (d : ℤ) (l : 4167 ≤ d) (u : d ≤ 6403) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.five 1 (by decide) (by decide)
  have m := ratioStep p (29*x+7*(v:ℤ)+7) (by omega)
  have t := m.sixTwentyFive (d-4375) (by omega) (by omega)
  rwa [show 625*(29*x+7*(v:ℤ)+7)+156*(v:ℤ)+(d-4375) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece12 (r : Reach v x) (d : ℤ) (l : 6392 ≤ d) (u : d ≤ 6478) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.oneTwentyFive 44 (by decide) (by decide)
  have m := ratioStep p (725*x+181*(v:ℤ)+256) (by omega)
  have t := m.twentyFive (d-6400) (by omega) (by omega)
  rwa [show 25*(725*x+181*(v:ℤ)+256)+6*(v:ℤ)+(d-6400) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece13 (r : Reach v x) (d : ℤ) (l : 6460 ≤ d) (u : d ≤ 6903) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.twentyFive 9 (by decide) (by decide)
  have m := ratioStep p (145*x+36*(v:ℤ)+52) (by omega)
  have t := m.oneTwentyFive (d-6500) (by omega) (by omega)
  rwa [show 125*(145*x+36*(v:ℤ)+52)+31*(v:ℤ)+(d-6500) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece14 (r : Reach v x) (d : ℤ) (l : 6667 ≤ d) (u : d ≤ 8903) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.five 2 (by decide) (by decide)
  have m := ratioStep p (29*x+7*(v:ℤ)+11) (by omega)
  have t := m.sixTwentyFive (d-6875) (by omega) (by omega)
  rwa [show 625*(29*x+7*(v:ℤ)+11)+156*(v:ℤ)+(d-6875) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece15 (r : Reach v x) (d : ℤ) (l : 7917 ≤ d) (u : d ≤ 10153) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.five 2 (by decide) (by decide)
  have m := ratioStep p (29*x+7*(v:ℤ)+13) (by omega)
  have t := m.sixTwentyFive (d-8125) (by omega) (by omega)
  rwa [show 625*(29*x+7*(v:ℤ)+13)+156*(v:ℤ)+(d-8125) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece16 (r : Reach v x) (d : ℤ) (l : 10085 ≤ d) (u : d ≤ 10528) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.twentyFive 14 (by decide) (by decide)
  have m := ratioStep p (145*x+36*(v:ℤ)+81) (by omega)
  have t := m.oneTwentyFive (d-10125) (by omega) (by omega)
  rwa [show 125*(145*x+36*(v:ℤ)+81)+31*(v:ℤ)+(d-10125) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece17 (r : Reach v x) (d : ℤ) (l : 10417 ≤ d) (u : d ≤ 12653) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.five 3 (by decide) (by decide)
  have m := ratioStep p (29*x+7*(v:ℤ)+17) (by omega)
  have t := m.sixTwentyFive (d-10625) (by omega) (by omega)
  rwa [show 625*(29*x+7*(v:ℤ)+17)+156*(v:ℤ)+(d-10625) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece18 (r : Reach v x) (d : ℤ) (l : 11667 ≤ d) (u : d ≤ 13903) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.five 3 (by decide) (by decide)
  have m := ratioStep p (29*x+7*(v:ℤ)+19) (by omega)
  have t := m.sixTwentyFive (d-11875) (by omega) (by omega)
  rwa [show 625*(29*x+7*(v:ℤ)+19)+156*(v:ℤ)+(d-11875) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece19 (r : Reach v x) (d : ℤ) (l : 13835 ≤ d) (u : d ≤ 14278) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.twentyFive 19 (by decide) (by decide)
  have m := ratioStep p (145*x+36*(v:ℤ)+111) (by omega)
  have t := m.oneTwentyFive (d-13875) (by omega) (by omega)
  rwa [show 125*(145*x+36*(v:ℤ)+111)+31*(v:ℤ)+(d-13875) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece20 (r : Reach v x) (d : ℤ) (l : 14167 ≤ d) (u : d ≤ 16403) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.five 4 (by decide) (by decide)
  have m := ratioStep p (29*x+7*(v:ℤ)+23) (by omega)
  have t := m.sixTwentyFive (d-14375) (by omega) (by omega)
  rwa [show 625*(29*x+7*(v:ℤ)+23)+156*(v:ℤ)+(d-14375) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece21 (r : Reach v x) (d : ℤ) (l : 14792 ≤ d) (u : d ≤ 17028) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.five 4 (by decide) (by decide)
  have m := ratioStep p (29*x+7*(v:ℤ)+24) (by omega)
  have t := m.sixTwentyFive (d-15000) (by omega) (by omega)
  rwa [show 625*(29*x+7*(v:ℤ)+24)+156*(v:ℤ)+(d-15000) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece22 (r : Reach v x) (d : ℤ) (l : 16835 ≤ d) (u : d ≤ 17278) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.twentyFive 23 (by decide) (by decide)
  have m := ratioStep p (145*x+36*(v:ℤ)+135) (by omega)
  have t := m.oneTwentyFive (d-16875) (by omega) (by omega)
  rwa [show 125*(145*x+36*(v:ℤ)+135)+31*(v:ℤ)+(d-16875) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece23 (r : Reach v x) (d : ℤ) (l : 17267 ≤ d) (u : d ≤ 17353) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.oneTwentyFive 119 (by decide) (by decide)
  have m := ratioStep p (725*x+181*(v:ℤ)+691) (by omega)
  have t := m.twentyFive (d-17275) (by omega) (by omega)
  rwa [show 25*(725*x+181*(v:ℤ)+691)+6*(v:ℤ)+(d-17275) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece24 (r : Reach v x) (d : ℤ) (l : 17335 ≤ d) (u : d ≤ 17778) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.twentyFive 24 (by decide) (by decide)
  have m := ratioStep p (145*x+36*(v:ℤ)+139) (by omega)
  have t := m.oneTwentyFive (d-17375) (by omega) (by omega)
  rwa [show 125*(145*x+36*(v:ℤ)+139)+31*(v:ℤ)+(d-17375) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece25 (r : Reach v x) (d : ℤ) (l : 17460 ≤ d) (u : d ≤ 17903) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.twentyFive 24 (by decide) (by decide)
  have m := ratioStep p (145*x+36*(v:ℤ)+140) (by omega)
  have t := m.oneTwentyFive (d-17500) (by omega) (by omega)
  rwa [show 125*(145*x+36*(v:ℤ)+140)+31*(v:ℤ)+(d-17500) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece26 (r : Reach v x) (d : ℤ) (l : 17867 ≤ d) (u : d ≤ 17953) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.oneTwentyFive 123 (by decide) (by decide)
  have m := ratioStep p (725*x+181*(v:ℤ)+715) (by omega)
  have t := m.twentyFive (d-17875) (by omega) (by omega)
  rwa [show 25*(725*x+181*(v:ℤ)+715)+6*(v:ℤ)+(d-17875) = 18125*x+4531*(v:ℤ)+d by omega] at t

private lemma piece27 (r : Reach v x) (d : ℤ) (l : 17917 ≤ d) (u : d ≤ 20153) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  have p := r.five 5 (by decide) (by decide)
  have m := ratioStep p (29*x+7*(v:ℤ)+29) (by omega)
  have t := m.sixTwentyFive (d-18125) (by omega) (by omega)
  rwa [show 625*(29*x+7*(v:ℤ)+29)+156*(v:ℤ)+(d-18125) = 18125*x+4531*(v:ℤ)+d by omega] at t

theorem allDigits (r : Reach v x) (d : ℤ) (l : 0 ≤ d) (u : d < 18125) :
    Reach v (18125*x+4531*(v:ℤ)+d) := by
  by_cases e0 : d ≤ 2028
  · exact piece0 r d (by omega) e0
  by_cases e1 : d ≤ 2653
  · exact piece1 r d (by omega) e1
  by_cases e2 : d ≤ 2778
  · exact piece2 r d (by omega) e2
  by_cases e3 : d ≤ 2853
  · exact piece3 r d (by omega) e3
  by_cases e4 : d ≤ 3278
  · exact piece4 r d (by omega) e4
  by_cases e5 : d ≤ 3403
  · exact piece5 r d (by omega) e5
  by_cases e6 : d ≤ 3453
  · exact piece6 r d (by omega) e6
  by_cases e7 : d ≤ 3463
  · exact piece7 r d (by omega) e7
  by_cases e8 : d ≤ 3468
  · exact piece8 r d (by omega) e8
  by_cases e9 : d ≤ 3553
  · exact piece9 r d (by omega) e9
  by_cases e10 : d ≤ 5778
  · exact piece10 r d (by omega) e10
  by_cases e11 : d ≤ 6403
  · exact piece11 r d (by omega) e11
  by_cases e12 : d ≤ 6478
  · exact piece12 r d (by omega) e12
  by_cases e13 : d ≤ 6903
  · exact piece13 r d (by omega) e13
  by_cases e14 : d ≤ 8903
  · exact piece14 r d (by omega) e14
  by_cases e15 : d ≤ 10153
  · exact piece15 r d (by omega) e15
  by_cases e16 : d ≤ 10528
  · exact piece16 r d (by omega) e16
  by_cases e17 : d ≤ 12653
  · exact piece17 r d (by omega) e17
  by_cases e18 : d ≤ 13903
  · exact piece18 r d (by omega) e18
  by_cases e19 : d ≤ 14278
  · exact piece19 r d (by omega) e19
  by_cases e20 : d ≤ 16403
  · exact piece20 r d (by omega) e20
  by_cases e21 : d ≤ 17028
  · exact piece21 r d (by omega) e21
  by_cases e22 : d ≤ 17278
  · exact piece22 r d (by omega) e22
  by_cases e23 : d ≤ 17353
  · exact piece23 r d (by omega) e23
  by_cases e24 : d ≤ 17778
  · exact piece24 r d (by omega) e24
  by_cases e25 : d ≤ 17903
  · exact piece25 r d (by omega) e25
  by_cases e26 : d ≤ 17953
  · exact piece26 r d (by omega) e26
  by_cases e27 : d ≤ 20153
  · exact piece27 r d (by omega) e27
  omega

theorem fifthWindow (v : ℕ) (ht : 54 ≤ 3*v)
    (p : ℕ) (hp : Quad p) (h q : ℕ)
    (lo : (15*v+11)*(18125^h*p) ≤ 12*q+3*v+14)
    (hi : 12*q+3*v < (15*v+148)*(18125^h*p)+8) :
    6 ≤ q ∧ Covers q (3*(v:ℤ)) := by
  induction h generalizing q with
  | zero =>
    simp only [pow_zero,one_mul] at lo hi
    obtain ⟨j,r,f,rfl⟩ := hp
    exact fourthWindow v ht r f j q lo hi
  | succ h ih =>
    rw [show (15*v+11)*(18125^(h+1)*p) = 18125*((15*v+11)*(18125^h*p)) by ring] at lo
    rw [show (15*v+148)*(18125^(h+1)*p) = 18125*((15*v+148)*(18125^h*p)) by ring] at hi
    have pos : 0 < 18125^h*p := Nat.mul_pos (Nat.pow_pos (by decide)) hp.pos
    have enough := Nat.le_mul_of_pos_right (15*v+11) pos
    let y := q-4531*v
    obtain ⟨size,base⟩ := ih (y/18125) (by unfold y; omega) (by unfold y; omega)
    have start : Reach v ((y/18125:ℕ):ℤ) := ⟨_,size,rfl,base⟩
    obtain ⟨z,hz,e,b⟩ := allDigits start ((y%18125:ℕ):ℤ) (by omega) (by omega)
    have eq : z = q := by unfold y at e; omega
    exact eq ▸ (show 6 ≤ z ∧ Covers z (3*(v:ℤ)) from ⟨hz,b⟩)
theorem quintBlock (k P : ℕ) (fp : Quint P) (hk : 6*P ≤ k)
    (a : ℤ) (v : ℕ) (ht : endStart (k*2) a = 3*(v:ℤ))
    (l : tip (k*k) P ≤ 3*v+26) (u : 3*v ≤ tip (k*k) P) :
    IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  have pos := fp.pos
  have size := room pos hk
  have sq := Nat.mul_le_mul hk hk
  have pp := Nat.mul_le_mul_left P (show 1 ≤ P by omega)
  obtain ⟨low,high⟩ := division pos (show 11*P ≤ 12*(k*k) by nlinarith)
  have d : 5*P-1+1 = 5*P := by omega
  have e := congrArg (fun x => x*(3*v)) d
  have left := Nat.mul_le_mul_left (5*P-1) u
  have right := Nat.mul_le_mul_left (5*P-1) (show tip (k*k) P+1 ≤ 3*v+27 by omega)
  have lo : (15*v+11)*P ≤ 12*(k*k)+3*v+14 := by nlinarith
  have hi : 12*(k*k)+3*v < (15*v+148)*P+8 := by nlinarith
  rw [folded,ht]
  apply assemble
  obtain ⟨h,p,hp,rfl⟩ := fp
  exact (fifthWindow v (by omega) p hp h (k*k) lo hi).2


private lemma triple (h i j : ℕ) : Triple (175^h*(13^i*5^j)) := by
  refine ⟨h,_,?_,rfl⟩
  have f (n : ℕ) : Factor (13^n) := by
    induction n with
    | zero => exact .one
    | succ n ih => rw [Nat.pow_succ,Nat.mul_comm]; exact .big ih
  have g (n : ℕ) : Factor (5^n) := by
    induction n with
    | zero => exact .one
    | succ n ih => rw [Nat.pow_succ,Nat.mul_comm]; exact .five ih
  exact (f _).times (g _)


private lemma quad (m h i j : ℕ) : Quad (45^m*(175^h*(13^i*5^j))) :=
  ⟨m,_,triple h i j,rfl⟩

private def third (k p : ℕ) (d : Fin 9) : ℕ := tip (k*k) p / 3 - d.val

lemma fifthCount {α : Type} (k : ℕ) (P : α → ℕ) (injP : Function.Injective P)
    (fp : ∀ i, Quint (P i)) (sz : ∀ i, 6*P i ≤ k) :
    ∃ t : α × Fin 9 → ℤ, Function.Injective t ∧
      ∀ x, 54 ≤ t x ∧ ∀ a, endStart (k*2) a = t x →
        IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  have size (i : α) : 80 ≤ tip (k*k) (P i) := by
    have ps := (fp i).pos
    have w := room ps (sz i)
    omega
  refine ⟨fun x => 3*(third k (P x.1) x.2 : ℤ), ?_, ?_⟩
  · rintro ⟨i,d⟩ ⟨j,e⟩ eq
    change 3*(third k (P i) d : ℤ) = 3*(third k (P j) e : ℤ) at eq
    unfold third at eq
    have hi := size i
    have hj := size j
    rcases lt_trichotomy (P i) (P j) with h|h|h
    · have gap := separated (fp i).pos h (sz j)
      omega
    · have ij := injP h
      subst j
      have de : d = e := Fin.ext (by omega)
      subst e
      rfl
    · have gap := separated (fp j).pos h (sz i)
      omega
  · rintro ⟨i,d⟩
    have hi := size i
    change 54 ≤ 3*(third k (P i) d : ℤ) ∧ _
    constructor
    · unfold third; omega
    intro a h
    exact quintBlock k _ (fp i) (sz i) a (third k (P i) d) h
      (by unfold third; omega) (by unfold third; omega)


theorem quintuples (k W M H I J : ℕ) (hk : 6*(18125^W*(45^M*(175^H*(13^I*5^J)))) ≤ k) :
    ∃ t : (Fin (W+1) × Fin (M+1) × Fin (H+1) × Fin (I+1) × Fin (J+1)) × Fin 9 → ℤ,
      Function.Injective t ∧ ∀ x, 54 ≤ t x ∧ ∀ a, endStart (k*2) a = t x →
        IsLeast (fixedSupport (k*2) a) (6*k^2) := by
  apply fifthCount k (fun x => 18125^x.1.val*(45^x.2.1.val*(175^x.2.2.1.val*
    (13^x.2.2.2.1.val*5^x.2.2.2.2.val))))
  · rintro ⟨w,m,h,i,j⟩ ⟨y,n,g,a,b⟩ eq
    obtain ⟨t,z,u,v,w⟩ := quintUnique eq
    exact Prod.ext (Fin.ext t) (Prod.ext (Fin.ext z)
      (Prod.ext (Fin.ext u) (Prod.ext (Fin.ext v) (Fin.ext w))))
  · exact fun x => ⟨_,_,quad _ _ _ _,rfl⟩
  · intro x
    exact le_trans (Nat.mul_le_mul_left 6 (Nat.mul_le_mul
      (Nat.pow_le_pow_right (by decide) (by omega)) (Nat.mul_le_mul
      (Nat.pow_le_pow_right (by decide) (by omega)) (Nat.mul_le_mul
      (Nat.pow_le_pow_right (by decide) (by omega)) (Nat.mul_le_mul
      (Nat.pow_le_pow_right (by decide) (by omega))
      (Nat.pow_le_pow_right (by decide) (by omega))))))) hk

theorem signedQuintuples (k W M H I J : ℕ) (hk : 6*(18125^W*(45^M*(175^H*(13^I*5^J)))) ≤ k) :
    ∃ a : ((Fin (W+1) × Fin (M+1) × Fin (H+1) × Fin (I+1) × Fin (J+1)) × Fin 9) × Bool → ℤ, Function.Injective a ∧
      ∀ x, IsLeast (fixedSupport (k*2) (a x)) (6*k^2) := by
  obtain ⟨t,inj,good⟩ := quintuples k W M H I J hk
  let c : ℤ := 1-3*((↑(k*2):ℤ)^2)
  have hc : c ≤ 1 := by unfold c; nlinarith [sq_nonneg (↑(k*2):ℤ)]
  refine ⟨fun x => if x.2 then t x.1 else c-t x.1, ?_, ?_⟩
  · rintro ⟨i,b⟩ ⟨j,d⟩ eq
    have hi := (good i).1
    have hj := (good j).1
    cases b <;> cases d <;> simp only [Bool.false_eq_true, if_false, if_true] at eq
    · exact Prod.ext (inj (sub_right_inj.mp eq)) rfl
    · omega
    · omega
    · exact Prod.ext (inj eq) rfl
  · rintro ⟨i,b⟩
    apply (good i).2
    have hi := (good i).1
    unfold endStart
    change max (if b then t i else c-t i) (c-(if b then t i else c-t i)) = t i
    cases b <;> simp only [Bool.false_eq_true, if_false, if_true] <;> omega


end NumberCube.Half.Growth.Direct.Third
