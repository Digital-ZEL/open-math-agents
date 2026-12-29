import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace SixteenLeaf1x0
def chunk0 := ([129947539297265905825580616281004141271000544064639571913385722390527024300843256919818798206114106752128151703646346728935485823869660147037331589063231388999542122905301842745820235, 866757581348484112928554610516333327669515574679775864113413550065829456695441068161652149587108286503114101910251699107345211867726848980414341052683444646425973800184725314997862620928530486234277629973451109597122925084314728165124826877404168680724454556665925751621698820132766795] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [293064992556107, 151115727744893639394379]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 293064992556107 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 293064992556107) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 293064992556107 _ moves eq (by rw [linked]; exact walked))
end SixteenLeaf1x0
