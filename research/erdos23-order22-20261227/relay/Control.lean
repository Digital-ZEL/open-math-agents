import NarrowRows
/-! Negative control: dropping the required permutation hints leaves this branch unresolved. -/
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
theorem noEmptyWitness :
    NarrowRows.check (n:=13) 0 8 36 54 [] 2 11 [] (Joint.unpack 1136897179060299) = false := by
  decide +kernel
