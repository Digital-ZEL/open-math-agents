namespace Seven
def p := [2,7]
def d := [2,6,7]
def f := [3,4,6,7]
def g := [3,4,5,6,7]
def y := [p,[3,6],[4,5],d,f,[4,5,6],[3,5,6],[4,5,6,7]]
def shift (s : Nat) (v : List Nat) : Nat :=
  v.foldl (fun z i => z ||| (s <<< i)) 0
def hits (s : Nat) : Bool := [4,8,16,32,64,128,256].any fun i => s.testBit i
def many (n : Nat) : Bool :=
  (List.range (n+1)).all fun k =>
    let r := n/5 - k
    let w := List.replicate k f ++ List.replicate r d ++ List.replicate (n-k-r) p
    let s := w.foldl shift 1
    y.all fun v => hits (shift s v)
def small (n : Nat) : Bool :=
  (List.range (n+1)).all fun i =>
    (List.range (n+1-i)).all fun j =>
      (List.range (n+1-i-j)).all fun k =>
        let w := List.replicate i p ++ List.replicate j d ++ List.replicate k f ++
          List.replicate (n-i-j-k) g
        let s := w.foldl shift 1
        n-i < n/5 || (if i+j+k < n then y else [[4,5,6,7]]).all fun v => hits (shift s v)
set_option maxRecDepth 8192
set_option maxHeartbeats 8000000
theorem ranges :
    ((List.range 11).all fun i => many (i+9)) = true ∧
    ((List.range 8).all fun i => small (i+1)) = true := by
  decide +kernel
end Seven
#print axioms Seven.ranges
