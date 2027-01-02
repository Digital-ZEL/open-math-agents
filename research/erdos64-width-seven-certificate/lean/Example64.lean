import Raw64
namespace Example64
open Raw64 Witness64
set_option maxRecDepth 16384
set_option maxHeartbeats 12000000
def checkMove (k : Link64.Key) (m : Move) (p q : List Nat) (dest : Link64.Key) : Bool :=
  let c := build k m
  if h : 0 < c.1 then
    check c.2 (fun i => ⟨p.getD i.val 0 % c.1,Nat.mod_lt _ h⟩)
      (fun i => ⟨q.getD i.val 0 % c.1,Nat.mod_lt _ h⟩) dest
  else false
def root := checkMove [] ⟨0,0,0,1,3⟩ [1,2,3,0] [3,0,1,2] [1,1,1,0,4,5,6]
theorem start : root = true := by decide
def ok0 := checkMove [1,1,1,0,4,5,6] ⟨1,4,1,0,1⟩ [1, 0, 3, 2, 4] [1, 0, 3, 2, 4] [0, 1, 0, 4, 5, 1, 4, 6, 131, 1, 4]
theorem pass0 : ok0 = true := by decide
def bad := checkMove [1,1,1,0,4,5,6] ⟨1,4,0,0,1⟩ [1, 0, 3, 2, 4] [1, 0, 3, 2, 4] [0, 1, 0, 4, 5, 1, 4, 6, 131, 1, 4]
theorem control : bad = false := by decide
def ok1 := checkMove [1,1,1,0,4,5,6] ⟨0,2,0,0,1⟩ [0, 3, 2, 4, 1] [0, 4, 2, 1, 3] [0, 0, 4, 1, 5, 1, 4, 1, 4, 5]
theorem pass1 : ok1 = true := by decide
def ok2 := checkMove [1,1,1,0,4,5,6] ⟨0,4,0,0,1⟩ [0, 3, 1, 4, 2] [0, 2, 4, 1, 3] [0, 0, 4, 1, 5, 1, 4, 1, 4, 5]
theorem pass2 : ok2 = true := by decide
def ok3 := checkMove [1,1,1,0,4,5,6] ⟨2,0,7,0,2⟩ [4, 5, 2, 0, 1, 3] [3, 4, 2, 5, 0, 1] [1, 1, 0, 4, 5, 1, 1, 133, 0, 6, 7, 8]
theorem pass3 : ok3 = true := by decide
def ok4 := checkMove [1,1,1,0,4,5,6] ⟨1,0,7,0,2⟩ [4, 5, 1, 0, 2, 3] [3, 2, 4, 5, 0, 1] [1, 1, 0, 4, 5, 1, 1, 133, 0, 6, 7, 8]
theorem pass4 : ok4 = true := by decide
def ok5 := checkMove [1,1,1,0,4,5,6] ⟨0,0,7,0,2⟩ [4, 5, 0, 1, 2, 3] [2, 3, 4, 5, 0, 1] [1, 1, 0, 4, 5, 1, 1, 133, 0, 6, 7, 8]
theorem pass5 : ok5 = true := by decide
def ok6 := checkMove [1,1,1,0,4,5,6] ⟨4,4,7,1,2⟩ [2, 3, 5, 6, 0, 1, 4] [4, 5, 0, 1, 6, 2, 3] [1, 0, 4, 1, 1, 1, 5, 130, 1, 5, 130, 134, 0, 4, 6, 7]
theorem pass6 : ok6 = true := by decide
def ok7 := checkMove [1,1,1,0,4,5,6] ⟨4,2,7,1,2⟩ [1, 3, 5, 6, 0, 2, 4] [4, 0, 5, 1, 6, 2, 3] [1, 0, 4, 1, 1, 1, 5, 130, 1, 5, 130, 134, 0, 4, 6, 7]
theorem pass7 : ok7 = true := by decide
def ok8 := checkMove [1,1,1,0,4,5,6] ⟨4,1,7,1,2⟩ [0, 3, 5, 6, 1, 2, 4] [0, 4, 5, 1, 6, 2, 3] [1, 0, 4, 1, 1, 1, 5, 130, 1, 5, 130, 134, 0, 4, 6, 7]
theorem pass8 : ok8 = true := by decide
def ok9 := checkMove [1,1,1,0,4,5,6] ⟨4,0,7,1,3⟩ [3, 5, 6, 7, 0, 1, 2, 4] [4, 5, 6, 0, 7, 1, 2, 3] [0, 1, 1, 1, 1, 4, 1, 4, 134, 1, 4, 134, 135, 0, 5, 6, 7]
theorem pass9 : ok9 = true := by decide
theorem verified : root = true ∧ bad = false ∧ ok0 = true ∧ ok1 = true ∧ ok2 = true ∧ ok3 = true ∧ ok4 = true ∧ ok5 = true ∧ ok6 = true ∧ ok7 = true ∧ ok8 = true ∧ ok9 = true :=
  ⟨start,control,pass0,pass1,pass2,pass3,pass4,pass5,pass6,pass7,pass8,pass9⟩
end Example64
