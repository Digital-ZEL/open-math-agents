import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace BandLeaf1x0
def packed : List Nat := [825086618860406979505657897069647623821093554567876330810480246560218526814844652952306100378833562574233011335628381091854979809758190203695524107813963,
799047812282511633616323071488519288758412925235600380475724966558992016870142587304466984019625946427428208824178722792449235150375893635423940790103188196535772327837803386478484554827]
def rows := packed.map Compact64.unpack
theorem checked : rows.all Aligned.valid = true := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 3379778077885515 (rows.map Prod.fst) moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 3379778077885515) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 3379778077885515 _ moves eq walked)
end BandLeaf1x0
