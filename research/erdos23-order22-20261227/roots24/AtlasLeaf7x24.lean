import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace AtlasLeaf7x24
def chunk0 := ([132932182824887470920986651679295229521549611954778791797837796895164704576820750409576046299999398555027938269138961975954192797918018134065573736490465627747409442864315729256742691826569032050911900005237835, 43969357475540199647902538822225024017413489736432171597508328773966637743571642626609229179048106939995136907093354718064218641906171316693360471960161839675448269356532185305803079602435135431521934756908431133533506841251192494343989161825144170986577790027] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [55350103088424223819, 151171077554917071062091]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := [(512, [(0, 9), (1, 3), (2, 4), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (9, 11), (10, 12), (11, 12)]), (1024, [(9, 10)]), (1536, [(0, 9), (1, 3), (2, 4), (3, 8), (4, 11), (5, 12), (6, 10), (7, 9), (9, 11), (10, 12), (11, 12)])]
theorem walked : BandStep.check 12 55350103088424223819 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55350103088424223819) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 55350103088424223819 _ moves eq (by rw [linked]; exact walked))
end AtlasLeaf7x24
