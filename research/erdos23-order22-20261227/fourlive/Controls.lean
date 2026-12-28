import LeafLive0x0
open LeafLive0x0
set_option maxHeartbeats 900000000
example : LiveBranch.check 12 14103439438971979 (rows.tail.map Prod.fst) moves = false := by decide +kernel
example : Aligned.valid (Compact64.unpack 0) = false := by decide +kernel
