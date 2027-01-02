import Edge64
open Edge64 Link64 Stored64

def numbers (s : String) : Option (List Nat) :=
  if s.isEmpty then some [] else (s.splitOn " ").mapM String.toNat?

def toKey (s : String) : Option Key := do
  let ns ← numbers s
  ns.mapM fun n => if h : n < 256 then some ⟨n,h⟩ else none

def toPath (r : Read64.Rows) (ns : List Nat) : Option (Audit64.Path r) := do
  let a::xs ← ns.mapM fun i => if h : i < r.length then some (⟨i,h⟩ : Idx r) else none | none
  let b ← xs.getLast?
  return ⟨a,b,xs⟩

def audit (next : List Key) (line : String) : Option Nat := do
  let key::parts := line.splitOn "|" | none
  let k ← toKey key
  let r := (Codec64.parse k).rows
  let cmds := parts.takeWhile (!·.isEmpty)
  let ""::ps := parts.drop cmds.length | none
  let records ← cmds.mapM fun s => do
    let p::b::sk::f::dest::tail ← numbers s | none
    guard (p ≤ r.length && b < 2^(Byte64.front r).length && sk ≤ (Byte64.front r).length && f ≤ 3)
    let m := Byte64.decode r p (BitVec.ofNat 8 b) sk f
    let n := r.length + m.extra + m.fresh
    return (m, (⟨dest,tail.take n,tail.drop n⟩ : Ticket))
  let paths ← ps.mapM numbers
  let evidence ← (paths.flatMap fun xs => [xs,xs.reverse]).mapM (toPath r)
  let (ms,ts) := records.unzip
  guard (check next k ms ts && Quick64.row r ms evidence)
  return ms.length

def main : IO Unit := do
  let stdin ← IO.getStdin
  let mut layer := 0
  repeat
    let line ← stdin.getLine
    if line.isEmpty then break
    let some [n,m] := numbers line.trimAscii.toString | throw (IO.userError "bad counts")
    let mut keys := #[]
    for _ in [:m] do
      let some key := toKey (← stdin.getLine).trimAscii.toString | throw (IO.userError "bad key")
      keys := keys.push key
    let next := keys.toList
    let mut total := 0
    for i in [:n] do
      let some c := audit next (← stdin.getLine).trimAscii.toString | throw (IO.userError s!"failed {layer} {i}")
      total := total+c
    IO.println s!"{layer} {n} {total} {m}"
    layer := layer+1
