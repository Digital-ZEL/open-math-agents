import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasLeaf4x0
def chunk0 := ([563183124425437773896367012146393796195457970929459649873766396592810630124818664406296665006410776424746705534404978447418851446620170960448476767815536577777804847116993362047474821533133479019595, 250043830814626668119075654376948180984382568954978864028711174388034764284718676865784846140033837982326289230158004803633943071172876980269260914828619847212864081599660926842056091379285745182953111573760166501793596491] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [7618793643902027, 151115735070622290740299]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 7618793643902027 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 7618793643902027) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 7618793643902027 _ moves eq (by rw [linked]; exact walked))
end AtlasLeaf4x0
