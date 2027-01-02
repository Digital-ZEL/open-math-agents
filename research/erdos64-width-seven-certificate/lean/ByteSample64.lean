import Byte64
open Raw64 Witness64

def checkSample (args : List Nat) : Bool :=
  match args with
  | v::b::sk::t::s::ex::f::l::xs =>
    let k := (xs.take l).map (fun a => (⟨a%256,Nat.mod_lt _ (by decide)⟩ : Codec64.Byte))
    let rows := (Codec64.parse k).rows
    let m := Byte64.decode rows v (BitVec.ofNat 8 b) sk f
    let c := build k m
    match xs.drop l with
    | n::rest =>
      if h : 0 < c.1 then
        let key := (rest.drop (2*n)).map (fun a => (⟨a%256,Nat.mod_lt _ (by decide)⟩ : Codec64.Byte))
        decide (c.1 = n) && decide (b < 2^(Byte64.front rows).length) &&
          decide (sk ≤ (Byte64.front rows).length) && decide (m.targets.toNat = t) &&
          decide (m.skip.toNat = s) && decide (m.extra = ex) && check c.2
          (fun i => ⟨rest.getD i.val 0 % c.1,Nat.mod_lt _ h⟩)
          (fun i => ⟨rest.getD (n+i.val) 0 % c.1,Nat.mod_lt _ h⟩) key
      else false
    | [] => false
  | _ => false

def main : IO Unit := do
  let input ← IO.getStdin
  let mut count := 0
  repeat
    let line ← input.getLine
    if line.isEmpty then break
    let ns := (line.trimAscii.toString.splitOn " ").map (fun t => t.toNat!)
    unless checkSample ns do throw (IO.userError s!"bad record {count}")
    count := count + 1
  IO.println s!"checked {count}"
