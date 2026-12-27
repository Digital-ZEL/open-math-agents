import OMAStatements.S_mo_162476

-- Peter Dukes, MO 162476. This is the exact order-two catalog example.
-- The separate NumberCube.all_orders theorem covers every order at least two.
open OMA.S_mo_162476

theorem OMA.solution : type_of% @OMA.S_mo_162476.main := by
  constructor
  · intro a b
    have h : ∀ i j, lineSum i = lineSum j → i = j := by decide +kernel
    exact h a b
  · decide +kernel
