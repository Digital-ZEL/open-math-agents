import Eligible64
open Eligible64

def test (args : List Nat) : Bool :=
  match args with
  | v::_::_::t::s::ex::f::l::xs =>
    let k := (xs.take l).map (fun a => (⟨a%256,Nat.mod_lt _ (by decide)⟩ : Codec64.Byte))
    check (Codec64.parse k).rows ⟨v,BitVec.ofNat 128 t,BitVec.ofNat 128 s,ex,f⟩
  | _ => false

def main : IO Unit := do
  let input ← IO.getStdin
  let mut count := 0
  repeat
    let line ← input.getLine
    if line.isEmpty then break
    let ns := (line.trimAscii.toString.splitOn " ").map (fun x => x.toNat!)
    unless test ns do throw (IO.userError s!"bad record {count}")
    count := count + 1
  IO.println s!"checked {count}"
