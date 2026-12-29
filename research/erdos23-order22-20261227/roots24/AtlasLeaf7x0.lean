import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasLeaf7x0
def chunk0 := ([3641726860665774369264660973702960197131671808097027160580676459188295148471574458040032262898140138922275934717825644139835857718443475702408212640350082313565302621259, 1052856941656306121849465094422188870265646168728589487131679025445769079097762317201145788729257953156060732182452446806209827124891985330499197481808643092051445382112291004778580901079317634068546272137768493734142657429449758634094758306113533178697693843886543705738246816767552561413409656983144941887095883] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [9870867295568971, 151115737322695942407243]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 9870867295568971 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 9870867295568971) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 9870867295568971 _ moves eq (by rw [linked]; exact walked))
end AtlasLeaf7x0
