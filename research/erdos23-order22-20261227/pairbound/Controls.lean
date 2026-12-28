import Direct
/-! Controls for one live branch in both orders and one excluded branch.
A rejected bound alone would not establish the existence of a completion. -/
open DirectJoint
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
example : Joint.fails 3890152523 = false := by decide +kernel
example : check13 3890152523 = false := by decide +kernel
example : check14 3890152523 = false := by decide +kernel
example : Joint.fails 27021735769441355 = true := by decide +kernel
