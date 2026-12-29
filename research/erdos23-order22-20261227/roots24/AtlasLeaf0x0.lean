import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasLeaf0x0
def chunk0 := ([30199132587676350438369348699091228025236662099747733651747382879716441755297716600226664694089693569125719608558602291444470901941298734782054790378432376546031857392092235, 46868882886332147461017616617708819867044087353845321488039308581701480532646626740206941472338340401160974601248390408173216645453997155475694585282668814208188752914765078904299271929581413843177051591701389909611979355555427673891507969392996701569090762628858955] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [4796634555155531, 151115732248463201993803]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 4796634555155531 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 4796634555155531) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 4796634555155531 _ moves eq (by rw [linked]; exact walked))
end AtlasLeaf0x0
