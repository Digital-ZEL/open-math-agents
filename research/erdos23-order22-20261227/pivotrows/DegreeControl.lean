import TightRows
import Single
/-! Regression for a child whose independent neighborhood can be larger
than the permitted degree. Here the newly added row has just vertex six. -/
namespace DegreeControl
def child := Eligible.add (Joint.unpack 2252910146750859) 11 {6}
set_option maxHeartbeats 8000000
set_option maxRecDepth 32000
example : Strong.bound 0 8 12 child = 3 := by decide +kernel
example : OpenSetBound.alpha child 12 3 = 5 := by decide +kernel
example : PrefixTree.volume child = 28 := by decide +kernel
example : MixedRows.viable 0 8 36 12 child = true := by decide +kernel
example : TightRows.viable 0 8 36 54 12 child = false := by decide +kernel
end DegreeControl
