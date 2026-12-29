import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasLeaf6x0
def chunk0 := ([127872528184662171763741044220747311489423977911319237721566531233036764088538476931584429454976669025066907662591000099477848734635743021477106021770189426892652693441121376222512203, 685144331320314068362888688825759117766967796175839556033580999037198549525817696284297184369926442767980472405331413175971154599591379205991060294369424230535180927905895042457477815541124557144691080012339522311533939510159953017807474519732944529799971915] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [9309021131965515, 151115736760849778803787]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 9309021131965515 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9309021131965515) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 9309021131965515 _ moves eq (by rw [linked]; exact walked))
end AtlasLeaf6x0
