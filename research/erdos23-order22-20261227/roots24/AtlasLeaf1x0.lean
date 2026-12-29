import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasLeaf1x0
def chunk0 := ([301355509000455433622717380045113388301958206358461820905645143431077496145330885569063643337294973231443229886163618655033616868880340144738999233689017435692980829558570743284301874836612377185528775755, 108286212856817444923524465784442478201856099587223140527176177868096352266273579237821001291966929793951979355026816363257500453797572353155884217211453741650212830973514260330638973796750551495575371794307252065785345021812476451552363590232845756401686330924512403989958744510028514379] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [1708101544641611, 151115729159930191479883]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 1708101544641611 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 1708101544641611) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 1708101544641611 _ moves eq (by rw [linked]; exact walked))
end AtlasLeaf1x0
