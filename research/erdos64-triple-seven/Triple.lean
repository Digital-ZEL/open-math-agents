namespace Triple
def p := [2,7]
def q := [3,6]
def r := [4,5]
def rims := [p,q,r]
def w := [p,q,p]
def phases := [w,[q,p,p],[p,p,q]]
def y := [p,q,r,[4,9,14],[5,8,10,13],[6,7,11,12],[6,8,9,10,12],[7,8,10,11]]
def special := [[6,7,8,10,11,12],[5,6,7,8,10,11,12,13],[6,7,8,9,10,11,12],[4,5,6,8,9,11,12,14],[3,4,5,6,7]]
def shift (s : Nat) (v : List Nat) : Nat :=
  v.foldl (fun z i => z ||| (s <<< i)) 0
def hits (s : Nat) : Bool := [4,8,16,32,64,128].any fun i => s.testBit i
def run (v : List (List Nat)) (n : Nat) := (v ++ v ++ v ++ v ++ v).take n
def test (v : List (List Nat)) : Bool :=
  (List.range 14).all fun i =>
    let a := (run v i).foldl shift 1
    (List.range 14).all fun j =>
      let b := (run w j).foldl shift a
      special.all fun t =>
        let c := shift b t
        (if v == w then y else rims).all fun z => hits (shift c z)
def long : Bool :=
  phases.all fun v =>
    (List.range 5).all fun i =>
      let s := (run v (9+i)).foldl shift 1
      (if v == w then y else rims).all fun z => hits (shift s z)
def block := (run w 12).foldl shift 1
set_option maxRecDepth 16000
set_option maxHeartbeats 80000000
theorem certificate :
    block &&& (2^73 - 2^36) = (2^73 - 2^36) ∧ long = true ∧ phases.all test = true := by
  decide +kernel
end Triple
#print axioms Triple.certificate
