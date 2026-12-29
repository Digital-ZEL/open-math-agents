import DeepBlock000
/-! The second row needs a genuine improving permutation on this branch. -/
namespace DeepControls
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
def trial (t : DeepRows.Table) :=
  DeepRows.check 0 7 36 56 t 3 11 [] (DirectJoint.unpack 27028220620704651)
example : trial DeepBlock000.t0 = true := by decide +kernel
example : trial [] = false := by decide +kernel
example : trial [([2048,1024],[])] = false := by decide +kernel
example : trial [([1024,2048],[(0,8),(1,5),(2,6),(3,10),(4,9),(7,11)])] = false := by decide +kernel
end DeepControls
