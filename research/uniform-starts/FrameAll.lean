import FrameMap
import Holes

namespace NumberCube.Frame
open Finset
variable {m : ℕ} [NeZero m]

/-- Ordinary blocks have area c. Each diagonal contributes an additional d.
The first diagonal also accounts for the shared hole, of area e. -/
def weight (m : ℕ) [NeZero m] (c d e : ℕ) (p : Fin m × Fin m) : ℕ :=
  c + (if p.1 = p.2 then d else 0) + if p = (0,0) then e else 0

lemma total_weight (m : ℕ) [NeZero m] (c d e : ℕ) :
    ∑ p, weight m c d e p = m*(m*c)+m*d+e := by
  unfold weight
  rw [sum_add_distrib, sum_ite_eq' _ (0,0),if_pos (mem_univ _),Fintype.sum_prod_type]
  simp [sum_add_distrib,mul_add]

lemma construction (m : ℕ) (hm : 3 ≤ m) (r u : ℕ)
    (hfull : Complete (3+r) (15+10*r+u)) (hhole : Tile (3+r) r (15+10*r)) :
    Complete (3*m+r) (m*(m*15)+m*(10*r)+u) := by
  let : NeZero m := ⟨by omega⟩
  obtain ⟨L,hd,hr,hc⟩ := idem_latin m hm
  let W := weight m 9 (6*r) (r*r)
  let S := weight m 15 (10*r) u
  have build (p : Fin m × Fin m) : Piece (region r L p) (W p) (S p) := by
    rcases p with ⟨i,j⟩
    by_cases h : i = j
    · subst j
      by_cases hz : i = 0
      · subst i
        have step := diagonal L hd (0 : Fin m) (tile_full hfull) (Or.inl (Fin.val_zero _))
        simp only [W,S,weight,ite_true]
        rw [show 9+6*r+r*r = (3+r)*(3+r)-0*0 by simp; ring]
        exact step
      simp only [W,S,weight,Prod.mk.injEq,hz,false_and,ite_true,ite_false,add_zero]
      have eq : (3+r)*(3+r)-r*r = 9+6*r := by
        rw [show (3+r)*(3+r) = 9+6*r+r*r by ring,Nat.add_sub_cancel]
      rw [← eq]
      exact diagonal L hd i hhole (Or.inr rfl)
    have hz : (i,j) ≠ ((0:Fin m),0) := by
      intro he
      have h₀ := Prod.mk.inj he
      exact h (h₀.1.trans h₀.2.symm)
    simp only [W,S,weight,h,hz,ite_false,add_zero]
    exact ordinary L i j
  have H := family univ (region r L) W S build (disjoint_regions L hr hc)
  unfold W S at H
  rw [total_weight,total_weight,show m*(m*9)+m*(6*r)+r*r = (3*m+r)*(3*m+r) by ring] at H
  exact complete_of_piece H

/-- A signed interval always admits a cube with at most ceil(5n²/3)
occupied cells. The construction preserves nonnegativity for a ≥ 0. -/
theorem all (n : ℕ) (hn : 2 ≤ n) : Complete n ((5*n^2+2)/3) := by
  let k := n/3
  have hk : n = 3*k + n%3 := (Nat.div_add_mod n 3).symm
  rcases (show n%3 = 0 ∨ n%3 = 1 ∨ n%3 = 2 by omega) with h|h|h
  · have he : n = 3*k := by omega
    have hp : 1 ≤ k := by omega
    rw [he,show (5*(3*k)^2+2)/3 = 15*k^2 by
      rw [show 5*(3*k)^2 = 3*(15*k^2) by ring]; omega]
    exact latin_thirds k hp
  · have he : n = 3*k+1 := by omega
    by_cases hs : k < 3
    · rcases (show n = 4 ∨ n = 7 by omega) with rfl|rfl
      · exact latin_four
      exact fill_two (by decide) hole7
    rw [he,show (5*(3*k+1)^2+2)/3 = k*(k*15)+k*(10*1)+2 by
      rw [show 5*(3*k+1)^2+2 = 3*(k*(k*15)+k*(10*1)+2)+1 by ring]; omega]
    exact construction k (by omega) 1 2 latin_four hole4
  have he : n = 3*k+2 := by omega
  by_cases hs : k < 3
  · rcases (show n = 2 ∨ n = 5 ∨ n = 8 by omega) with rfl|rfl|rfl
    · exact full_two
    · exact latin_five
    exact fill_two (by decide) hole8
  rw [he,show (5*(3*k+2)^2+2)/3 = k*(k*15)+k*(10*2)+7 by
    rw [show 5*(3*k+2)^2+2 = 3*(k*(k*15)+k*(10*2)+7)+1 by ring]; omega]
  exact construction k (by omega) 2 7 latin_five hole5

end NumberCube.Frame
