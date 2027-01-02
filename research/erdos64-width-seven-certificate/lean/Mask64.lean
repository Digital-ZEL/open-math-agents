import Std
namespace Mask64
abbrev M := BitVec 128
def next (m s : M) := (s - 1) &&& m
theorem low (a m : Nat) : (a &&& m) % 2 = (a % 2) &&& (m % 2) := by
  simp only [← Nat.and_one_is_mod]
  rw [Nat.and_assoc, Nat.and_assoc, ← Nat.and_assoc 1, Nat.and_comm 1 m, Nat.and_assoc]
  simp

theorem lower (m s t : Nat) (h : t &&& m = t) (g : s &&& m = s) (l : t < s) :
    t ≤ (s-1) &&& m := by
  have th := congrArg (fun n : Nat => n / 2) h
  have sh := congrArg (fun n : Nat => n / 2) g
  simp only [Nat.and_div_two] at th sh
  have tl : t % 2 ≤ m % 2 := by
    have p := Nat.and_le_right (n := t%2) (m := m%2)
    rwa [← low,h] at p
  have top := Nat.and_div_two (a := s-1) (b := m)
  by_cases odd : s % 2 = 1
  · rw [show (s-1)/2 = s/2 by omega,sh] at top
    omega
  · have ih := lower (m/2) (s/2) (t/2) th sh (by omega)
    rw [show (s-1)/2 = s/2-1 by omega] at top
    have bot := low (s-1) m
    rw [show (s-1)%2 = 1 by omega,Nat.and_comm 1,Nat.and_one_is_mod,Nat.mod_mod] at bot
    omega
termination_by s
decreasing_by omega

theorem descent (m s t : M) (h : t &&& m = t) (g : s &&& m = s) (l : t < s) :
    t ≤ next m s ∧ next m s < s := by
  have pos : (1 : M) ≤ s := show 1 ≤ s.toNat from Nat.zero_lt_of_lt l
  change t.toNat ≤ (next m s).toNat ∧ (next m s).toNat < s.toNat
  simp only [next,BitVec.toNat_and,BitVec.toNat_sub_of_le pos]
  change t.toNat ≤ (s.toNat-1 &&& m.toNat) ∧ (s.toNat-1 &&& m.toNat) < s.toNat
  have f := congrArg BitVec.toNat h
  have g' := congrArg BitVec.toNat g
  simp only [BitVec.toNat_and] at f g'
  exact ⟨lower _ _ _ f g' l, Nat.lt_of_le_of_lt Nat.and_le_left
    (Nat.sub_lt (show 0 < s.toNat from Nat.zero_lt_of_lt l) (by decide))⟩

inductive Visits (m t : M) : M → Prop
| here : Visits m t t
| more {s} : s ≠ 0 → Visits m t (next m s) → Visits m t s

theorem reach (m t : M) (h : t &&& m = t) (s : M) (g : s &&& m = s)
    (l : t ≤ s) : Visits m t s := by
  by_cases eq : t = s
  · subst s; exact .here
  have lt : t < s := Nat.lt_of_le_of_ne (show t.toNat ≤ s.toNat from l) (fun e => eq (BitVec.eq_of_toNat_eq e))
  obtain ⟨le,dec⟩ := descent m s t h g lt
  exact .more (by intro e; rw [e] at lt; exact (Nat.not_lt_zero t.toNat) lt) (reach m t h (next m s) (by simp [next,BitVec.and_assoc]) le)
termination_by s.toNat
decreasing_by omega

theorem verified (m t : M) : Visits m t m ↔ t &&& m = t := by
  constructor
  · intro visit
    have aux : ∀ s, Visits m t s → s &&& m = s → t &&& m = t := by
      intro s v
      induction v with
      | here => exact fun a => a
      | more _ _ ih => exact fun _ => ih (by simp [next,BitVec.and_assoc])
    exact aux m visit (by simp)
  · intro h
    apply reach m t h m (by simp)
    have f := congrArg BitVec.toNat h
    rw [BitVec.toNat_and] at f
    exact show t.toNat ≤ m.toNat from f ▸ Nat.and_le_right (n := t.toNat) (m := m.toNat)
end Mask64
