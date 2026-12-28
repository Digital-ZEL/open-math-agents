import MixedRows
import Direct
/-! A missing or identity permutation must not discharge the only live row.
A reachable terminal must defeat the mixed rule. -/
open PivotRows
set_option maxHeartbeats 32000000
set_option maxRecDepth 32000
example : PivotRows.check 0 11 8 36 (Joint.unpack 18029796009785419) [(1024, [(0, 5), (4, 9), (8, 10)])] = true := by decide +kernel
example : PivotRows.check 0 11 8 36 (Joint.unpack 18029796009785419) [] = false := by decide +kernel
example : PivotRows.check 0 11 8 36 (Joint.unpack 18029796009785419) [(1024, [])] = false := by decide +kernel
example : MixedRows.check 0 11 8 36 (Joint.unpack 3890152523) [] = false := by decide +kernel
example : PivotRows.check 0 11 7 36 (DirectJoint.unpack 13541593864866699) [(1024, [(0, 7), (1, 5), (2, 9), (3, 10), (4, 8)])] = true := by decide +kernel
example : PivotRows.check 0 11 7 36 (DirectJoint.unpack 13541593864866699) [] = false := by decide +kernel
example : PivotRows.check 0 11 7 36 (DirectJoint.unpack 13541593864866699) [(1024, [])] = false := by decide +kernel
example : MixedRows.check 0 11 7 36 (DirectJoint.unpack 3890152523) [] = false := by decide +kernel
