namespace TwinPaths

-- One bit at 8*i for every length i. Multiplication counts pairs
-- in base 256. At each tested index at most 65 pairs contribute.
def unitAt (i : Nat) : Nat := 1 <<< (8*i)
def mask := 255 * (unitAt 4 + unitAt 8 + unitAt 16 + unitAt 32 + unitAt 64)
def ok (x y : Nat) : Bool := ((x*y) &&& mask) == 0

structure State where
  L : Nat
  R : Nat
  a : Nat
  b : Nat
  l : Bool
  r : Bool
  deriving BEq

def series (opts : List Nat) (i j : Nat) (x y : State) : List State :=
  if !ok x.R y.L then [] else
  let bs := if x.r || y.l then [0] else opts
  bs.filterMap fun z =>
    if ok x.R z && ok z y.L then
      let p := x.L ||| (z * unitAt i)
      let q := y.R ||| (z * unitAt j)
      some ⟨p ||| (y.L * unitAt i), q ||| (x.R * unitAt j),
            p ||| (y.a * unitAt i), q ||| (x.b * unitAt j), x.l, y.r⟩
    else none

def par (n : Nat) (x y : State) : Option State :=
  if ok x.L y.a && ok x.a y.L && ok x.R y.b && ok x.b y.R then
    let a := x.a ||| y.a
    let b := x.b ||| y.b
    some ⟨x.L ||| y.L ||| (b * unitAt n), x.R ||| y.R ||| (a * unitAt n),
      a,b,true,true⟩
  else none

def extend (opts : List Nat) (rows : List (List State)) : List (List State) :=
  let n := rows.length
  let s := ((List.range (n-1)).flatMap fun k =>
    let i := k+1
    let j := n-i
    rows[i]?.getD [] |>.flatMap fun x =>
      rows[j]?.getD [] |>.flatMap fun y => series opts i j x y).eraseDups
  let p := if n &&& (n-1) == 0 then [] else
    s.flatMap fun x => s.filterMap fun y => par n x y
  rows ++ [(s ++ p).eraseDups]

def counts (opts : List Nat) (last : Nat) : List Nat :=
  let start : List (List State) := [[],[⟨0,0,0,0,false,false⟩]]
  ((List.range (last-1)).foldl (fun rows _ => extend opts rows) start).map List.length

set_option maxRecDepth 10000
set_option maxHeartbeats 10000000

def small := [unitAt 1,unitAt 2]
def medium := small ++ [unitAt 4,unitAt 3 + unitAt 5]
theorem certificate :
    counts small 10 = [0,1,2,3,3,2,0,0,0,0,0] ∧
    counts medium 22 = [0,1,4,16,25,29,22,17,13,10,4,1,0,0,0,0,0,0,0,0,0,0,0] := by
  decide +kernel
end TwinPaths
#print axioms TwinPaths.certificate
