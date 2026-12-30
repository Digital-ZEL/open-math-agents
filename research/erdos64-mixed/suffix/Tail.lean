namespace Nine
def add (a d : Nat) : Nat := (a <<< (1+d)) ||| (a <<< (10-d))
def lengths (h i : Nat) : Nat :=
  ((List.replicate h 1) ++ (List.replicate i 2) ++
    (List.replicate (h-i) 3)).foldl add 1
def works (a : Nat) : Bool :=
  [0,1,2,3,4].all fun b =>
    [1,2,3,4].all fun c =>
      let s := add (if b == 0 then a else add a b) c
      [16,32,64,128].any fun p => s.testBit p
def starts : List Nat := [78,70,69,68,67,66,65,64,63,67,73,79]
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
theorem tailCheck :
    ([5,6,7,8,9,10].all fun h =>
      (List.range (h+1)).all fun i => works (lengths h i)) = true ∧
    ((List.range 12).all fun i =>
      let m := starts[i]!
      let mask := 2^(m+6)-1
      (lengths 11 i >>> m) &&& mask == mask) = true := by
  decide +kernel
end Nine
#print axioms Nine.tailCheck
