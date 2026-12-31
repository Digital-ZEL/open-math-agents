import Std

namespace NineHalves

/- Number pairs {i,j}, i<j, by j*(j-1)/2+i. The low 91 bits are
   the edges on labels 0 through 13. The relabeling is checked externally. -/
def firstHalfEdges (g : Nat) : Nat :=
  ((List.range 91).filter fun i => g.testBit i).length

theorem verify (graphs : List Nat)
    (ok : graphs.all (fun g => decide (firstHalfEdges g ≤ 15)) = true) :
    ∀ g ∈ graphs, firstHalfEdges g ≤ 15 := by
  intro g hg
  exact of_decide_eq_true (List.all_eq_true.mp ok g hg)

#print axioms verify
end NineHalves
