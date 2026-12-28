import Native
def main (args : List String) : IO Unit := do
  let [a,b,input] := args | throw (IO.userError "usage: enumerate n depth file")
  let n := a.toNat!
  let k := b.toNat!
  if !(n == 13 || n == 14) || k < 9 || k ≥ n then throw (IO.userError "invalid order or depth")
  let f ← IO.FS.Handle.mk input .read
  repeat
    let line ← f.getLine
    if line.isEmpty then break
    let m := line.trimAscii.toString.toNat!
    if m ≥ 1 <<< (k*(k-1)/2) then throw (IO.userError "out of range")
    for x in Direct.extend n k m do IO.println x
