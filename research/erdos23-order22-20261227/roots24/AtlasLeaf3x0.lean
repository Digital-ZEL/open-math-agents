import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasLeaf3x0
def chunk0 := ([789654640370174171243370197664616152824856847288474397975017131501955373597882851534396257440502721286440422750654094873115515470251549910930626007967237866571, 51783106708805716023665720880005343079855494794564067756531793007068108652146063754286991716885719973252804266031079047305915571451363071716601328282462525117022295789000478094691032352696742938009332526898357555531285360889922243937118390665696529401000438343206736321026815034967496644822091] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [27727633023173707, 151115755179461670011979]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 27727633023173707 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 27727633023173707) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 27727633023173707 _ moves eq (by rw [linked]; exact walked))
end AtlasLeaf3x0
