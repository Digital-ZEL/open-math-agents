import AllRows
/-! Emit the certified input masks for an independent comparison. -/
def main : IO Unit := do
  for m in AllRows.left do IO.println s!"13 {m}"
  for m in AllRows.right do IO.println s!"14 {m}"
