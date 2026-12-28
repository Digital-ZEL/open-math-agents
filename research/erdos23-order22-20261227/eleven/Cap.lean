import Native
/-! Branching maximum independent set calculation, using only the available
earlier vertices as candidates. All masks remain natural numbers. -/
open Direct

def independence (g : Graph) (s : Nat) : Nat → Nat
  | 0 => 0
  | i+1 =>
    if s == 0 then 0 else if !s.testBit i then independence g s i else
    let rest := s - (1 <<< i)
    let take := 1 + independence g (rest ^^^ (rest &&& g[i]!)) i
    if rest &&& g[i]! == 0 then take else max take (independence g rest i)

def allowed (n k m : Nat) : Bool := Id.run do
  let g := graph k m
  let d := weight k g[0]!
  let mut active := 0
  let mut v := 0
  for j in [:k] do
    let r := weight k g[j]!
    v := v+r
    if r ≥ d then continue
    let mut blocked := false
    for i in [j+1:k] do
      if g[i]! &&& ((1 <<< (j+1))-1) == 0 then
        blocked := true
        break
    if !blocked then active := active ||| (1 <<< j)
  if v ≥ 36 then return true
  let t := n-k
  let u := t * independence g active k
  return decide (36 ≤ v+u+t*d ∧ 72 ≤ 2*v+4*u+t^2)

def main (args : List String) : IO Unit := do
  let [a,input] := args | throw (IO.userError "usage: cap n file")
  let n := a.toNat!
  let f ← IO.FS.Handle.mk input .read
  repeat
    let line ← f.getLine
    if line.isEmpty then break
    let m := line.trimAscii.toString.toNat!
    if allowed n 11 (m % (1 <<< 55)) && allowed n 12 m then IO.println m
