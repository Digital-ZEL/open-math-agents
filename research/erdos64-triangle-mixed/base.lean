namespace Triangle
def turns := [[[2,7],[2,9]], [[2,7],[3,8]], [[3,6],[2,9]],
              [[4,5],[5,6]], [[2,7],[2,9]], [[3,6],[4,7],[2,5,6,9]]]
def closing := [[2,7],[3,6],[4,5],[2,9],[3,8],[4,7],[5,6]]
def need := [3,5,7,7,3,4]
def shift (s : Nat) (v : List Nat) : Nat :=
  v.foldl (fun z i => z ||| (s <<< i)) 0
def hits (s : Nat) : Bool := [4,8,16,32,64,128,256].any fun i => s.testBit i
structure State where
  bits : Nat
  phase : Nat
  mode : Nat
deriving BEq, DecidableEq
def valid (n : Nat) (next : List State) (s : State) (m : Nat) : Bool :=
  if m != 0 then
    let width := m + need[s.phase]!
    let mask := (2^(width+1) - 1)
    m >= 3 && width >= 6 && ((s.bits >>> m) &&& mask) == mask
  else next.contains s && (n <= (if s.mode == 0 then 5 else if s.mode == 1 then 1 else 0) ||
    (if s.mode == 2 then hits s.bits || (n == 1 && [35403840,20872320,142407744,17723520,70807680].contains s.bits) || (n == 2 && [2078208000,1943957504].contains s.bits) || (n == 3 && s.bits == 2323574034432) else closing.all fun t => hits (shift s.bits t) || (n == 2 && s.bits == 313744 && t == [3,6])))
def layer (n : Nat) (before : List State) (rows : List (List Nat)) (after : List State) : Bool :=
  before.length == rows.length && (before.zip rows).all fun (s,row) =>
    let kids := if s.bits == 1 then turns[s.phase]!.take 2 else turns[s.phase]!
    kids.length == row.length && (kids.zip row).all fun (v,m) =>
      valid n after ⟨shift s.bits v,(s.phase+1)%6,if s.mode == 0 && v.length == 4 then 1 else s.mode⟩ m
