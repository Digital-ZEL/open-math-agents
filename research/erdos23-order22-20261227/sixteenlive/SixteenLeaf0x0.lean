import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace SixteenLeaf0x0
def chunk0 := ([6819497068492535624925800435758784411542120189374377637049402417422353922214122648976625677576125675598655255681198023639083076337144467813867385735396528872686667, 3736085460609332456446828410248487020739069791197472990886771063895457434493760182663276834975728311437363846090657229539268562632432103899263608115839120695346901975989603128287857193658481463484818369106392165640145052582435953624076831845576910106869296080800418197545473448163820253282574327546955] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [4814213319427147, 151115732266041966265419]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 4814213319427147 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4814213319427147) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 4814213319427147 _ moves eq (by rw [linked]; exact walked))
end SixteenLeaf0x0
