namespace Bridge
def p := [2,7]
def d := [2,6,7]
def f := [3,4,6,7]
def g := [3,4,5,6,7]
def y := [p,[3,6],[4,5],[4,9,14],[5,8,10,13],[6,7,11,12],[6,8,9,10,12],[7,8,10,11]]
def shift (s : Nat) (v : List Nat) : Nat :=
  v.foldl (fun z i => z ||| (s <<< i)) 0
def hits (s : Nat) : Bool := [4,8,16,32,64,128,256].any fun i => s.testBit i
def many (n : Nat) : Bool :=
  (List.range (n+1)).all fun k =>
    let r := n/5 - k
    let w := List.replicate k f ++ List.replicate r d ++ List.replicate (n-k-r) p
    let s := w.foldl shift 1
    y.all fun v => hits (shift s v)
def paired := [[6,7,8,10,11,12],[5,6,7,8,10,11,12,13],[6,7,8,9,10,11,12],[4,5,6,8,9,11,12,14]]
def shortH (n : Nat) : Bool :=
  (List.range n).all fun i =>
    let w := g :: (List.replicate i f ++ List.replicate (n-1-i) p)
    y.all fun v => hits (shift (w.foldl shift 1) v)
def one : Bool :=
  paired.all fun j => y.all fun v =>
    let s := shift (shift 1 j) v
    ((List.range 13).all fun i => hits ((List.replicate i p).foldl shift s)) &&
    [d,f].all fun u =>
      let t := shift s u
      hits t && [p,f].all fun a =>
        let z := shift t a
        (List.range 26).any fun i =>
          let m := i+5
          ((z >>> m) &&& ((1 <<< m)-1)) == ((1 <<< m)-1)
set_option maxRecDepth 8192
set_option maxHeartbeats 16000000
theorem certificate :
    ((List.range 11).all fun i => many (i+9)) = true ∧
    ((List.range 8).all fun i => shortH (i+1)) = true ∧
    one = true := by
  decide +kernel
end Bridge
#print axioms Bridge.certificate
