import Assembly
import Weights
import Mathlib.Tactic.Ring

namespace NumberCube.Geometry
open OddLabels

/-- Flatten in component order. The exceptional cycles come first, then
all the six-cycles from the center, the clusters and the joining boxes. -/
def rank {r b L : ℕ} : Marks r b L → ℕ
  | .inl i => i.val
  | .inr (.inl (a,j)) => 37+12*b+6*(b*(b+3))+252*a.val+j.val
  | .inr (.inr (a,j)) => 37+12*b+6*(b*(b+3))+252*r+6*a.val+j.val

variable {r b L Q : ℕ}

lemma rank_cover (hq : Q = b*(b+3)+42*r+L) (i : ℕ) (hi : i < 37+12*b+6*Q) :
    ∃ a : Marks r b L, rank a = i := by
  let m := 37+12*b+6*(b*(b+3))
  by_cases h : i < m
  · exact ⟨.inl ⟨i,h⟩,rfl⟩
  by_cases h' : i < m+252*r
  · let j := i-m
    refine ⟨.inr (.inl (⟨j/252,by omega⟩,⟨j%252,by omega⟩)),?_⟩
    change m+252*(j/252)+j%252 = i
    omega
  · let j := i-(m+252*r)
    refine ⟨.inr (.inr (⟨j/6,by omega⟩,⟨j%6,by omega⟩)),?_⟩
    change m+252*r+6*(j/6)+j%6 = i
    omega

lemma rank_next (i : Marks r b L) : rank (succMark r b L i) = cycleStep b (rank i) := by
  rcases i with i|⟨a,j⟩|⟨a,j⟩
  · rfl
  · change 37+12*b+6*(b*(b+3))+252*a.val+(j.val/6*6+(j.val+1)%6) =
      cycleStep b (37+12*b+6*(b*(b+3))+252*a.val+j.val)
    unfold cycleStep
    split_ifs <;> omega
  · change 37+12*b+6*(b*(b+3))+252*r+6*a.val+(j.val/6*6+(j.val+1)%6) =
      cycleStep b (37+12*b+6*(b*(b+3))+252*r+6*a.val+j.val)
    unfold cycleStep
    split_ifs <;> omega

lemma short_next (b i : ℕ) (hi : i < 37+12*b) : cycleStep b i < 37+12*b := by
  unfold cycleStep
  split_ifs <;> omega

lemma long_next (b t j : ℕ) (hj : j < 6) :
    cycleStep b (37+12*b+(6*t+j)) = 37+12*b+(6*t+(j+1)%6) := by
  unfold cycleStep
  split_ifs <;> omega

/-- Interpret each symbolic vertex or edge on its actual component. -/
theorem assign (r b L Q : ℕ) (hb : b ≤ 9) (hq : Q = b*(b+3)+42*r+L) :
    ∃ w : Marks r b L → ℕ, ∀ k, Attained (family b) Q k →
      ∃ i, w i = k ∨ w i + w (succMark r b L i) = k := by
  obtain ⟨s,hs⟩ := seed_weights b Q hb
  obtain ⟨u,hu⟩ := hex_weights b Q
  let g := fun i : ℕ => if i < 37+12*b then s i else u (i-(37+12*b))
  have back (i k : ℕ) (hi : i < 37+12*b+6*Q)
      (h : g i = k ∨ g i + g (cycleStep b i) = k) :
      ∃ a : Marks r b L, g (rank a) = k ∨
        g (rank a) + g (rank (succMark r b L a)) = k := by
    obtain ⟨a,ha⟩ := rank_cover hq i hi
    exact ⟨a,by rw [rank_next,ha]; exact h⟩
  refine ⟨fun i => g (rank i), ?_⟩
  rintro k (hk|⟨t,ht,hk⟩)
  · obtain ⟨i,hi,h⟩ := hs k hk
    apply back i k (by omega)
    simp only [g,if_pos hi,if_pos (short_next b i hi)]
    exact h
  · obtain ⟨j,hj,h⟩ := hu t ht k hk
    apply back (37+12*b+(6*t+j)) k (by omega)
    have hw (z : ℕ) : g (37+12*b+z) = u z := by
      unfold g
      rw [if_neg (by omega), Nat.add_sub_cancel_left]
    rw [long_next b t j hj,hw,hw]
    exact h

theorem card_marks (r b L : ℕ) :
    Fintype.card (Marks r b L) = 37+12*b+6*(b*(b+3)+42*r+L) := by
  simp only [Marks,Fintype.card_sum,Fintype.card_prod,Fintype.card_fin]
  ring

theorem card_alphabet (r b : ℕ) :
    Fintype.card (Alphabet r (b+2)) = 12*r+2*b+5 := by
  simp only [Alphabet,Joining.PairIx,Fintype.card_option,Fintype.card_prod,
    Fintype.card_sum,Fintype.card_fin]
  ring

end NumberCube.Geometry
