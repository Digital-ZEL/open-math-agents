import Trim
/-! Two isolated vertices follow a complete bipartite graph with 18 edges.
The row check must preserve equality at the minimum degree sum. -/
open PrefixTree
def boundary : Edges 11 :=
  Finset.univ.filter fun t => 3 ≤ t.1.val ∧ t.1.val < 9 ∧ t.2.val < 3
#eval (volume boundary, Trim.live 36 11 boundary, Trim.live 38 11 boundary)
