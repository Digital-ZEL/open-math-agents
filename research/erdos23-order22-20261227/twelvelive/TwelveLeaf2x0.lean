import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace TwelveLeaf2x0
def chunk0 := ([37384715381972468260038588236011665799217650198785908016829870442828825183994808919804394282381377675737900317636391333872163330745670792296622169194274132783194834880254188555256251134565568152536139, 46868882886332146314208534862437497223469098577034248844295268981695537646186408715777284248954673796825291329853718236319606987537674535356779862464617930931301116501975052194754208888665152095092532958910232539468288881111529225453798562139549212239967533297763403] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [5922525872063563, 151115733374354518901835]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 5922525872063563 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 5922525872063563) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 5922525872063563 _ moves eq (by rw [linked]; exact walked))
end TwelveLeaf2x0
