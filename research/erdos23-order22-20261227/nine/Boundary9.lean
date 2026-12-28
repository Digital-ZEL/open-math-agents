import TailBound
/-! A balanced four-vertex tail can supply exactly four further edges. -/
open PrefixTree
def initial : Edges 12 :=
  Finset.univ.filter fun t => 4 ≤ t.1.val ∧ t.1.val < 8 ∧ t.2.val < 4 ∧
    ¬ (t.1.val = 7 ∧ 2 ≤ t.2.val)
#eval (volume initial, TailBound.enough 36 9 initial, TailBound.enough 38 9 initial)
