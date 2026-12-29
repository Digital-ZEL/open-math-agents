import SixNine

namespace NumberCube.SixNine

/-- Merge the last six-cycle and the nine-cycle. The first and last
    triples consist of the six labels at i = m - 1. -/
def firstJoin (gap : Bool) (m : ℤ) : List ℤ :=
  let i := m-1
  if gap then
    [i,4*m+1-2*i,5*m+9+i,m,4*m+4,4*m+6,4*m+3,5*m+8,4*m+5,
     5*m+7,2*m+2,2*m+1,4*m+7+i,m+1+i,4*m+2-2*i]
  else
    [i,4*m+4-2*i,5*m+8+i,m,2*m+4,6*m+8,2*m+3,5*m+7,2*m+2,
     5*m+6,2*m+5,2*m+1,4*m+6+i,m+1+i,4*m+5-2*i]

/-- Testing with a point indicator gives its multiplicity. -/
def mass (f : ℤ → ℤ) (L : List ℤ) : ℤ := (L.map f).sum

/-- The four edge sums removed and the four inserted in each further
    join. Upper-case letters belong to row j, lower-case to j+1. -/
def swapEdges (gap : Bool) (m j : ℤ) : List ℤ × List ℤ :=
  let A := j
  let B := 5*m+(if gap then 9 else 8)+j
  let C := 4*m+(if gap then 1 else 4)-2*j
  let D := 4*m+(if gap then 7 else 6)+j
  let E := m+1+j
  let F := C+1
  let a := A+1
  let d := D+1
  let e := E+1
  let f := F-2
  ([d+e,f+a,A+B,C+D], [d+f,e+D,A+C,B+a])

set_option maxHeartbeats 2000000 in
/-- The initial join and each subsequent join preserve edge multiplicities
    for either labeling, for all affine parameters. -/
theorem join_identities (gap : Bool) (m j : ℤ) (f : ℤ → ℤ) :
    mass f (firstJoin gap m) = mass f (nine gap m) + mass f (six gap m (m-1)) ∧
    mass f (edges (firstJoin gap m)) =
      mass f (edges (nine gap m)) + mass f (edges (six gap m (m-1))) ∧
    mass f (swapEdges gap m j).1 = mass f (swapEdges gap m j).2 := by
  cases gap <;> simp [mass, edges, firstJoin, six, nine, swapEdges, List.zipWith] <;>
    refine ⟨?_, ?_, ?_⟩ <;> ring_nf

end NumberCube.SixNine
