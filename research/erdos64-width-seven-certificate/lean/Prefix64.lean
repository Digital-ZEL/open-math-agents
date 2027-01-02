import Witness64
namespace Prefix64
open Witness64
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000
-- Pivot 1, target 2, next-layer index 1
def g0 : Raw 5 := ⟨fun x => Nat.testBit 21 x.val,
  fun x y => Nat.testBit (([8, 28, 10, 7, 2] : List Nat).getD x.val 0) y.val,
  fun x y => Nat.testBit (([4, 0, 1, 0, 0] : List Nat).getD x.val 0) y.val⟩
def ok0 := check g0 (fun x => ([1, 0, 3, 2, 4] : List (Fin 5)).getD x.val 0)
  (fun x => ([1, 0, 3, 2, 4] : List (Fin 5)).getD x.val 0) [0, 1, 0, 4, 5, 1, 4, 6, 131, 1, 4]
theorem pass0 : ok0 = true := by decide
-- Pivot 0, target 1, next-layer index 0
def g1 : Raw 5 := ⟨fun x => Nat.testBit 22 x.val,
  fun x y => Nat.testBit (([26, 9, 8, 7, 1] : List Nat).getD x.val 0) y.val,
  fun x y => Nat.testBit (([0, 0, 0, 0, 0] : List Nat).getD x.val 0) y.val⟩
def ok1 := check g1 (fun x => ([0, 3, 2, 4, 1] : List (Fin 5)).getD x.val 0)
  (fun x => ([0, 4, 2, 1, 3] : List (Fin 5)).getD x.val 0) [0, 0, 4, 1, 5, 1, 4, 1, 4, 5]
theorem pass1 : ok1 = true := by decide
-- Pivot 0, target 2, next-layer index 0
def g2 : Raw 5 := ⟨fun x => Nat.testBit 22 x.val,
  fun x y => Nat.testBit (([28, 8, 9, 7, 1] : List Nat).getD x.val 0) y.val,
  fun x y => Nat.testBit (([0, 0, 0, 0, 0] : List Nat).getD x.val 0) y.val⟩
def ok2 := check g2 (fun x => ([0, 3, 1, 4, 2] : List (Fin 5)).getD x.val 0)
  (fun x => ([0, 2, 4, 1, 3] : List (Fin 5)).getD x.val 0) [0, 0, 4, 1, 5, 1, 4, 1, 4, 5]
theorem pass2 : ok2 = true := by decide
-- Pivot 2, target None, next-layer index 4
def g3 : Raw 6 := ⟨fun x => Nat.testBit 51 x.val,
  fun x y => Nat.testBit (([8, 8, 56, 7, 4, 4] : List Nat).getD x.val 0) y.val,
  fun x y => Nat.testBit (([2, 1, 0, 0, 0, 0] : List Nat).getD x.val 0) y.val⟩
def ok3 := check g3 (fun x => ([4, 5, 2, 0, 1, 3] : List (Fin 6)).getD x.val 0)
  (fun x => ([3, 4, 2, 5, 0, 1] : List (Fin 6)).getD x.val 0) [1, 1, 0, 4, 5, 1, 1, 133, 0, 6, 7, 8]
theorem pass3 : ok3 = true := by decide
-- Pivot 1, target None, next-layer index 4
def g4 : Raw 6 := ⟨fun x => Nat.testBit 53 x.val,
  fun x y => Nat.testBit (([8, 56, 8, 7, 2, 2] : List Nat).getD x.val 0) y.val,
  fun x y => Nat.testBit (([4, 0, 1, 0, 0, 0] : List Nat).getD x.val 0) y.val⟩
def ok4 := check g4 (fun x => ([4, 5, 1, 0, 2, 3] : List (Fin 6)).getD x.val 0)
  (fun x => ([3, 2, 4, 5, 0, 1] : List (Fin 6)).getD x.val 0) [1, 1, 0, 4, 5, 1, 1, 133, 0, 6, 7, 8]
theorem pass4 : ok4 = true := by decide
-- Pivot 0, target None, next-layer index 4
def g5 : Raw 6 := ⟨fun x => Nat.testBit 54 x.val,
  fun x y => Nat.testBit (([56, 8, 8, 7, 1, 1] : List Nat).getD x.val 0) y.val,
  fun x y => Nat.testBit (([0, 4, 2, 0, 0, 0] : List Nat).getD x.val 0) y.val⟩
def ok5 := check g5 (fun x => ([4, 5, 0, 1, 2, 3] : List (Fin 6)).getD x.val 0)
  (fun x => ([2, 3, 4, 5, 0, 1] : List (Fin 6)).getD x.val 0) [1, 1, 0, 4, 5, 1, 1, 133, 0, 6, 7, 8]
theorem pass5 : ok5 = true := by decide
-- Pivot 4, target 2, next-layer index 3
def g6 : Raw 7 := ⟨fun x => Nat.testBit 103 x.val,
  fun x y => Nat.testBit (([8, 8, 24, 7, 100, 16, 16] : List Nat).getD x.val 0) y.val,
  fun x y => Nat.testBit (([6, 5, 3, 0, 0, 0, 0] : List Nat).getD x.val 0) y.val⟩
def ok6 := check g6 (fun x => ([2, 3, 5, 6, 0, 1, 4] : List (Fin 7)).getD x.val 0)
  (fun x => ([4, 5, 0, 1, 6, 2, 3] : List (Fin 7)).getD x.val 0) [1, 0, 4, 1, 1, 1, 5, 130, 1, 5, 130, 134, 0, 4, 6, 7]
theorem pass6 : ok6 = true := by decide
-- Pivot 4, target 1, next-layer index 3
def g7 : Raw 7 := ⟨fun x => Nat.testBit 103 x.val,
  fun x y => Nat.testBit (([8, 24, 8, 7, 98, 16, 16] : List Nat).getD x.val 0) y.val,
  fun x y => Nat.testBit (([6, 5, 3, 0, 0, 0, 0] : List Nat).getD x.val 0) y.val⟩
def ok7 := check g7 (fun x => ([1, 3, 5, 6, 0, 2, 4] : List (Fin 7)).getD x.val 0)
  (fun x => ([4, 0, 5, 1, 6, 2, 3] : List (Fin 7)).getD x.val 0) [1, 0, 4, 1, 1, 1, 5, 130, 1, 5, 130, 134, 0, 4, 6, 7]
theorem pass7 : ok7 = true := by decide
-- Pivot 4, target 0, next-layer index 3
def g8 : Raw 7 := ⟨fun x => Nat.testBit 103 x.val,
  fun x y => Nat.testBit (([24, 8, 8, 7, 97, 16, 16] : List Nat).getD x.val 0) y.val,
  fun x y => Nat.testBit (([6, 5, 3, 0, 0, 0, 0] : List Nat).getD x.val 0) y.val⟩
def ok8 := check g8 (fun x => ([0, 3, 5, 6, 1, 2, 4] : List (Fin 7)).getD x.val 0)
  (fun x => ([0, 4, 5, 1, 6, 2, 3] : List (Fin 7)).getD x.val 0) [1, 0, 4, 1, 1, 1, 5, 130, 1, 5, 130, 134, 0, 4, 6, 7]
theorem pass8 : ok8 = true := by decide
-- Pivot 4, target None, next-layer index 2
def g9 : Raw 8 := ⟨fun x => Nat.testBit 231 x.val,
  fun x y => Nat.testBit (([8, 8, 8, 7, 224, 16, 16, 16] : List Nat).getD x.val 0) y.val,
  fun x y => Nat.testBit (([6, 5, 3, 0, 0, 0, 0, 0] : List Nat).getD x.val 0) y.val⟩
def ok9 := check g9 (fun x => ([3, 5, 6, 7, 0, 1, 2, 4] : List (Fin 8)).getD x.val 0)
  (fun x => ([4, 5, 6, 0, 7, 1, 2, 3] : List (Fin 8)).getD x.val 0) [0, 1, 1, 1, 1, 4, 1, 4, 134, 1, 4, 134, 135, 0, 5, 6, 7]
theorem pass9 : ok9 = true := by decide
theorem verified : ok0 = true ∧ ok1 = true ∧ ok2 = true ∧ ok3 = true ∧ ok4 = true ∧ ok5 = true ∧ ok6 = true ∧ ok7 = true ∧ ok8 = true ∧ ok9 = true :=
  ⟨pass0,pass1,pass2,pass3,pass4,pass5,pass6,pass7,pass8,pass9⟩
end Prefix64
