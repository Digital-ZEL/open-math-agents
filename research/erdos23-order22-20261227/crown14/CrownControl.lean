import Crown
import Direct
/-! The numerical test alone would discard a prefix with disjoint
maximum neighborhoods. The intersection guard keeps it. -/
namespace CrownControl
set_option maxHeartbeats 40000000
set_option maxRecDepth 120000
def E := DirectJoint.unpack 18014399052579915
def d := Strong.bound 0 7 11 E

theorem boundary :
    PrefixTree.volume E = 26 ∧ OpenSetBound.alpha E 11 d = 1 ∧
    Crown.meet E 11 d = false ∧ Crown.reject 0 7 36 11 E = false := by
  decide +kernel
end CrownControl
