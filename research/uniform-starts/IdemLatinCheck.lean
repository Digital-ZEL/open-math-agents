import IdemLatin
open NumberCube.Frame
#check idem_latin
#print axioms idem_latin

-- At order two the diagonal forces the off-diagonal entry to
-- coincide with one of its two neighbors.
example : ¬ ∃ L : Fin 2 → Fin 2 → Fin 2, (∀ x, L x x = x) ∧
      (∀ x, Function.Bijective (L x)) ∧ (∀ y, Function.Bijective (fun x => L x y)) := by
  rintro ⟨L,h,r,c⟩
  by_cases he : L 0 1 = 0
  · exact (by decide : (1 : Fin 2) ≠ 0) ((r 0).1 (he.trans (h 0).symm))
  have h1 : L 0 1 = 1 := by omega
  exact (by decide : (0 : Fin 2) ≠ 1) ((c 1).1 (h1.trans (h 1).symm))
