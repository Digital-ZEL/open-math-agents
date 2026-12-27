import SubLatin
open NumberCube.Frame
#check sub_latin
#print axioms sub_latin

-- At order three the first two rows would repeat the missing symbol in column two.
example : ¬∃ L : Fin 3 → Fin 3 → Fin 3, (∀ i j, i.val < 2 → j.val < 2 → (L i j).val < 2) ∧
      (∀ i, Function.Bijective (L i)) ∧ (∀ j, Function.Bijective (fun i => L i j)) := by
  rintro ⟨L,hs,hr,hc⟩
  have h (i : Fin 3) (hi : i.val < 2) : L i 2 = 2 := by
    obtain ⟨j,hj⟩ := (hr i).2 2
    by_cases he : j.val < 2
    · have := hs i j hi he
      rw [hj] at this
      contradiction
    have : j = 2 := by omega
    exact this ▸ hj
  exact (by decide : (0 : Fin 3) ≠ 1)
    ((hc 2).1 ((h 0 (by decide)).trans (h 1 (by decide)).symm))
