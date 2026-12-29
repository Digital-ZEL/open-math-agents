import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace TwelveLeaf2x18
def chunk0 := ([1088980441382990938470427159083950082434543397386570892752183767645590131872832682387677039834252869174254658057699825708860167838378438220458258654767276449598317977185260752678764492995263145563354762993688052811, 366163147549469893079754178612792947058290106516036693319597532534714365722848210498935578472500932068634402273775896559437278663756869787330312992871983261503927600442708720745160369033758572351467492398868271376917541696756539130060412311187176541507371477173323] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [55346154747000718411, 151171073606575647556683]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := [(512, [(0, 9), (1, 3), (2, 5), (3, 7), (4, 11), (5, 12), (6, 10), (7, 9), (8, 9), (9, 12), (10, 11)]), (1024, [(9, 10)]), (1536, [(0, 9), (1, 3), (2, 5), (3, 7), (4, 11), (5, 12), (6, 10), (7, 9), (8, 9), (9, 12), (10, 11)])]
theorem walked : BandStep.check 12 55346154747000718411 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 55346154747000718411) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 55346154747000718411 _ moves eq (by rw [linked]; exact walked))
end TwelveLeaf2x18
