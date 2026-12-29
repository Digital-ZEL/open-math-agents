import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace TwelveLeaf1x20
def chunk0 := ([157783132360082365891711441387050792963710346310261030195330671435339655669607451948873298746450042759942701572512926547128966718528038725780555, 26918261948749205538241862492656652404660914127856516241483362885328381238259885201416001173332176327341074704240383989936871800294814612792959975186949197274510586099388568593657211189130301727081547] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [55353205362645828683, 151171080657191292666955]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := [(512, [(0, 9), (1, 4), (2, 5), (3, 6), (4, 8), (5, 11), (6, 12), (7, 10), (8, 9), (10, 11), (11, 12)]), (1024, [(9, 10)]), (1536, [(0, 9), (1, 4), (2, 5), (3, 6), (4, 8), (5, 11), (6, 12), (7, 10), (8, 9), (10, 11), (11, 12)])]
theorem walked : BandStep.check 12 55353205362645828683 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55353205362645828683) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 55353205362645828683 _ moves eq (by rw [linked]; exact walked))
end TwelveLeaf1x20
