import BandStep
set_option maxHeartbeats 900000000
set_option maxRecDepth 120000
namespace TwelveLeaf0x0
def chunk0 := ([8163625195884109292158513819940255758660351387964113604269894814852411366562372671008480337820061025004989132574153804209868956167630803262673214265086114798967200122008352282163364577608779, 4417764571098854422479168151776872907866778764603456619164866784954471759833047815517119361784381032079298302517840947253780109368619548077379987697275920839808532836480739114211670735192315411683841889904810486450159884728520707304167642819214916612877821927128432997358769607652561959550889985810945842595375094052858406306891] : List Nat).map Compact64.unpack
theorem ok0 : chunk0.all Aligned.valid = true := by decide +kernel
def rows := chunk0
theorem checked : rows.all Aligned.valid = true := by
  simp only [rows,List.all_append,ok0,Bool.and_self]
def keys : List Nat := [23944350916871243, 151115751396179563709515]
theorem linked : rows.map Prod.fst = keys := by decide +kernel
def moves : PivotRows.Table := []
theorem walked : BandStep.check 12 23944350916871243 keys moves = true := by decide +kernel
theorem sound (H : BaseCut.Matrix 13) (peak : RangeTree.Peak H 8 36 54)
    (eq : PrefixTree.slice H 12 = LiveBranch.unpack 23944350916871243) : LiveBranch.Valid H := by
  exact LiveBranch.finish peak rows checked (BandStep.step peak 12 23944350916871243 _ moves eq (by rw [linked]; exact walked))
end TwelveLeaf0x0
