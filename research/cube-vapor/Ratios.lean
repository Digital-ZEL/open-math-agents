import Depth

namespace NumberCube.FlatCovers

def letter (S : ℕ → ℤ → Prop) (x : ℤ × ℤ) : Prop :=
  ∃ r : ℕ, ∃ a : ℤ, S r a ∧ 0 < a ∧ x = (2*a-1,2*a-1+24*(r:ℤ))

private theorem oneRatio {S : ℕ → ℤ → Prop} {q : ℕ} {t : ℤ} (p : Piece S q t) (ht : 0 < t) :
    ∃ x : ℤ × ℤ, letter S x ∧ (2*t-1)*x.2 = (2*t-1+24*(q:ℤ))*x.1 := by
  cases p with
  | @mk r a h s =>
    have pos : 0 < a := by
      by_contra bad
      have := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ 2*(h:ℤ)+1 by omega) (not_lt.mp bad)
      omega
    refine ⟨_, ⟨r,a,s,pos,rfl⟩, ?_⟩
    dsimp
    ring

/-- Both the depth and the exact product identity, with dilation removed. -/
theorem ratios {S : ℕ → ℤ → Prop} {d q : ℕ} {t : ℤ}
    (C : Depth S d q t) (ht : 0 < t) :
    ∃ L : List (ℤ × ℤ), L.length = d ∧ (∀ x ∈ L, letter S x) ∧
      (2*t-1)*(L.map Prod.snd).prod = (2*t-1+24*(q:ℤ))*(L.map Prod.fst).prod := by
  induction C with
  | one p =>
    obtain ⟨x,h,e⟩ := oneRatio p ht
    exact ⟨[x],rfl,by simpa using h,by simpa using e⟩
  | @more d u v t pre last ih =>
    obtain ⟨L,n,H,E⟩ := ih ht
    obtain ⟨x,h,e⟩ := oneRatio last (by omega)
    refine ⟨x::L, by simp [n], ?_, ?_⟩
    · intro y hy
      rcases List.mem_cons.mp hy with rfl|hy
      · exact h
      exact H y hy
    · simp only [List.map_cons,List.prod_cons,Nat.cast_add]
      rw [show 2*(t+12*(u:ℤ))-1=2*t-1+24*(u:ℤ) by ring] at e
      calc
        _ = ((2*t-1)*(L.map Prod.snd).prod)*x.2 := by ring
        _ = ((2*t-1+24*(u:ℤ))*x.2)*(L.map Prod.fst).prod := by rw [E]; ring
        _ = _ := by rw [e]; ring

end NumberCube.FlatCovers
