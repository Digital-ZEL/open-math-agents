import LastRow
import Batch000
/-! Exact lookup and row checks reject a wrong slot, missing key and altered bits. -/
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
open RowMask
example : matchesRow 5 (5+2^66) {0} = true := by decide +kernel
example : matchesRow 5 (6+2^66) {0} = false := by decide +kernel
example : matchesRow 5 (5+2^67) {0} = false := by decide +kernel
example : (Batch000.rows[192]?).map Prod.fst = none := by decide +kernel
example : (Batch000.rows[0]?).map Prod.fst ≠ (Batch000.rows[1]?).map Prod.fst := by decide +kernel
example : check 14103439438971979 [14103439438971979,151115741555268085810251] [] = true := by decide +kernel
example : check 14103439438971979 [14103439438971979] [] = false := by decide +kernel
example : check 14103439438971979 [14103439438971979,2361773805626565002315] [] = false := by decide +kernel
