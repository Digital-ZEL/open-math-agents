import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasLeaf2x0
def chunk0 := ([12380606363499862636650008651811490754654582416580812509007484552331190423789592987122375588264920451977244756986481660984912727637636955317020809167947, 350416821589948951672854720542685601268521136144566541744830931793386420725825745352884602249576513488676409670415705598077957111861500967638000086783265544340919310384760095132139210280791910941882898964740200346437559026307870313700184438078077315457805877445707] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [874663123551307, 151115728326491770389579]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 874663123551307 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 874663123551307) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 874663123551307 _ moves eq (by rw [linked]; exact walked))
end AtlasLeaf2x0
