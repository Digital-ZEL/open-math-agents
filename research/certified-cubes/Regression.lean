import Shifts

/- Small examples that exercise sign, projection and boundary conditions. -/
namespace NumberCube.Tests
open Geometry Geometry.TileCheck OddLabels Joining Finset

example : ¬(supports 1).Nonempty := by rw [admissible 1 (by decide)]; decide
example : IsLeast (supports 3) 14 := minimum 3 (by decide)
example : 13 ∉ supports 3 := by
  intro h
  exact (by decide : ¬14 ≤ 13) ((minimum 3 (by decide)).2 h)
example : IsLeast (supports 47) 3313 := minimum 47 (by decide)
example : IsLeast (supports 301) 135901 := minimum 301 (by decide)

-- A negative translation must change every sum by exactly the same amount.
example : ∀ l : Line 2, Free.line (translate (asInt tiny) (-5)) l =
    (line tiny l : ℤ)-5 := by
  intro l
  rw [translate_line,asInt_line]; omega
example : ∃ x y z : Fin 396 → PairIx 3 5,
      (∀ i, Cross (x i) (y i) ∧ Cross (x i) (z i) ∧ Cross (y i) (z i)) ∧
      Function.Injective (fun i => (x i,y i)) ∧
      Function.Injective (fun i => (x i,z i)) ∧
      Function.Injective (fun i => (y i,z i)) := by
  exact crossing 3 5 (by decide) (by decide) (supply 3 5 (by decide) (by decide))
example : ¬ Cross (r := 3) (k := 5) (.inr 1) (.inr 4) := fun h => h rfl
example : Cross (r := 3) (k := 5) (.inr 1) (.inr 5) := by unfold Cross; decide

example : [21,36,40,44,48].map (cycleStep 1) = [0,22,37,41,45] := by decide
example : 5 ∈ spectrum [1,2,4] ∧
    5 ∉ ([1,2,4] ++ List.zipWith (· + ·) [1,2,4] [2,4] : List ℕ) := by decide
example : (family 10).rows.map List.length ≠ [22,15] ++ List.replicate 30 4 := by decide
example : (∑ _ ∈ ({0,0} : Finset ℕ), (5:ℕ)) ≠ 5+5 := by simp

/- Six vertices of the small box. The first check accepts its certificate,
   then a single changed coordinate, erased pointers and too little scan
   coverage must each be rejected. -/
private def testBox : Data where
  x := field 1 0x38
  y := field 1 0xe
  z := field 1 0x23
  single := field 2 0x492
  edge := field 2 0x249
  first := field 3 0x708ac22ac
  second := field 3 0x750b0a2c4

private def test (D : Data) (d : ℕ) := check (n := 2) D (nextHex 1) (fun _ => true) d
example : test testBox 3 = true := by decide +kernel
example : test {testBox with x := field 1 0x39} 3 = false := by decide +kernel
example : test {testBox with second := fun _ => 0} 3 = false := by decide +kernel
example : test testBox 2 = false := by decide +kernel

end NumberCube.Tests
