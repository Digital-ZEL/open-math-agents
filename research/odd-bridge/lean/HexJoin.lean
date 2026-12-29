import UniformStarts

namespace NumberCube.OddBridge

/-- The first and last symbols of consecutive rows are joined by four exchanges.
The second identity gives the three missing edge labels after reflection. -/
theorem hexIdentities (A B C D E F m x : ℤ)
    (hf : F = C + 1) (hb : A + B = D + E + 1) :
    (let a := A+1
     let d := D+1
     let e := E+1
     let f := F-2
     [d+e, f+a, A+B, C+D] = [B+a, A+C, e+D, d+f]) ∧
    ((3*m-3 ≤ x ∧ x < 9*m ∧ (x < 4*m-3 ∨ 4*m ≤ x)) ↔
      (let y := 12*m-2-x
       3*m-1 ≤ y ∧ y < 9*m+2 ∧ (y < 8*m-1 ∨ 8*m+2 ≤ y))) := by
  constructor
  · simp only [List.cons.injEq]
    exact ⟨by omega,by omega,by omega,by omega,trivial⟩
  · dsimp only
    omega

end NumberCube.OddBridge
