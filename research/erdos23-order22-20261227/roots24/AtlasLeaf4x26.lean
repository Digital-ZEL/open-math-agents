import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasLeaf4x26
def chunk0 := ([11545524010743688007172111350369067265597130051592908797041364333504767772488094364166948416209537338692727032921667226668427096315014741143977242578062083147, 15917133719684002885385100434297076479715932324012464894211258882574912316571817147169658474788284127298806742723457216326250379076869955344516133143051417388319370485239845531193246625618990671060681753928398157483124760006091112871190233209373044353448716467347095748337563391089484487616544446246428084470859] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [36901106941063005259, 151152628558769709843531]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 36901106941063005259 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 36901106941063005259) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 36901106941063005259 _ moves eq (by rw [linked]; exact walked))
end AtlasLeaf4x26
