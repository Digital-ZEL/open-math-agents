import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasLeaf3x18
def chunk0 := ([336669263723155445881221848880176737358410341048851056122945606723509182624066074700988948037830921558361075636523137876511346977281990896559493390457625210728113303949482298790299616758892153199835732377512488161719416665723044939, 2677123870455544316896430451241005538626430540337864181225957845095996179149638557763558253871806078034375839952417101576212096083097887509775924049243646102072981304336505481632258733956325755868206245408788952408039711753410759760004865711083796080229884655544763467] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [36921215780442276939, 151152648667609089115211]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 36921215780442276939 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36921215780442276939) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 36921215780442276939 _ moves eq (by rw [linked]; exact walked))
end AtlasLeaf3x18
