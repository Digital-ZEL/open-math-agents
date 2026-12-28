import LiveBranch
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace LeafLive1x14
def packed : List Nat := [2881642361506432330263526117698423602120105741868336285252470161936627191878973709123493154945802238767710749721828873194656722323333166641880739226341739143112972744740112277960246810251730486844126332777962421413603000355492344020211614802365039621783398977259448779118765543183874074472259582522506317263737342800103601077907306571]
def rows := packed.map Compact64.unpack
theorem checked : rows.all Aligned.valid = true := by decide +kernel
def moves : PivotRows.Table := [(2048, [(0, 5), (1, 2), (4, 11), (7, 8), (9, 10)])]
theorem walked : LiveBranch.check 12 47276842238269929547 (rows.map Prod.fst) moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 47276842238269929547) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (LiveBranch.step peak 12 47276842238269929547 _ moves eq walked)
end LeafLive1x14
