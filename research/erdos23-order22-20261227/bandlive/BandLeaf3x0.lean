import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace BandLeaf3x0
def packed : List Nat := [493404224125856721223909414435443395206051453188955366144400369490828462321683576851844981460316191313585190643613595534150120481519549775453416196491370300222112647293044568131539184672724698954791675386555381998343599667101130012594088576639950543557327125205914010867047320167165154754649191467379969403136443467]
def rows := packed.map Compact64.unpack
theorem checked : rows.all Aligned.valid = true := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 27446151544505419 (rows.map Prod.fst) moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27446151544505419) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 27446151544505419 _ moves eq walked)
end BandLeaf3x0
